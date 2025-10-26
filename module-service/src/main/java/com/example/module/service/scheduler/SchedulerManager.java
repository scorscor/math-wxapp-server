package com.example.module.service.scheduler;

import com.example.module.service.entity.SysJob;
import com.example.module.service.entity.SysJobLog;
import com.example.module.service.service.SysJobLogService;
import com.example.module.service.service.SysJobService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.scheduling.TaskScheduler;
import org.springframework.scheduling.concurrent.ThreadPoolTaskScheduler;
import org.springframework.scheduling.support.CronTrigger;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import javax.annotation.PreDestroy;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.concurrent.*;

/**
 * 定时任务管理器
 */
@Slf4j
@Component
public class SchedulerManager {
    
    @Autowired
    private SysJobService sysJobService;
    
    @Autowired
    private SysJobLogService sysJobLogService;
    
    @Autowired
    private ApplicationContext applicationContext;
    
    private TaskScheduler taskScheduler;
    
    // 存储任务的Future对象，用于停止任务
    private final Map<Long, ScheduledFuture<?>> scheduledTasks = new ConcurrentHashMap<>();
    
    @PostConstruct
    public void init() {
        // 初始化任务调度器
        ThreadPoolTaskScheduler scheduler = new ThreadPoolTaskScheduler();
        scheduler.setPoolSize(10);
        scheduler.setThreadNamePrefix("scheduled-task-");
        scheduler.setWaitForTasksToCompleteOnShutdown(true);
        scheduler.setAwaitTerminationSeconds(60);
        scheduler.initialize();
        this.taskScheduler = scheduler;
        
        // 启动时加载所有启用的定时任务
        loadAndStartAllJobs();
    }
    
    @PreDestroy
    public void destroy() {
        // 停止所有任务
        stopAllJobs();
        if (taskScheduler instanceof ThreadPoolTaskScheduler) {
            ((ThreadPoolTaskScheduler) taskScheduler).shutdown();
        }
    }
    
    /**
     * 加载并启动所有启用的定时任务
     */
    public void loadAndStartAllJobs() {
        try {
            List<SysJob> enabledJobs = sysJobService.getEnabledJobs();
            log.info("开始加载定时任务，共{}个启用的任务", enabledJobs.size());
            
            for (SysJob job : enabledJobs) {
                startJob(job);
            }
            
            log.info("定时任务加载完成");
        } catch (Exception e) {
            log.error("加载定时任务失败", e);
        }
    }
    
    /**
     * 启动单个定时任务
     */
    public boolean startJob(SysJob job) {
        try {
            if (job == null || job.getStatus() != 1) {
                return false;
            }
            
            // 检查任务是否已经在运行
            if (scheduledTasks.containsKey(job.getId())) {
                log.warn("任务{}已在运行中", job.getJobName());
                return false;
            }
            
            // 获取对应的定时任务Bean
            Object taskBean = getTaskBean(job.getJobName());
            if (taskBean == null) {
                log.error("未找到任务Bean：{}", job.getJobName());
                return false;
            }
            
            // 创建任务执行器
            Runnable taskRunnable = () -> executeJob(job, taskBean);
            
            // 使用Cron表达式调度任务
            CronTrigger cronTrigger = new CronTrigger(job.getCronExpression());
            ScheduledFuture<?> future = taskScheduler.schedule(taskRunnable, cronTrigger);
            
            scheduledTasks.put(job.getId(), future);
            log.info("启动定时任务：{} [{}]", job.getJobNameCn(), job.getJobName());
            
            return true;
        } catch (Exception e) {
            log.error("启动定时任务失败：{}", job.getJobName(), e);
            return false;
        }
    }
    
    /**
     * 停止单个定时任务
     */
    public boolean stopJob(Long jobId) {
        try {
            ScheduledFuture<?> future = scheduledTasks.get(jobId);
            if (future != null) {
                future.cancel(false);
                scheduledTasks.remove(jobId);
                log.info("停止定时任务：{}", jobId);
                return true;
            }
            return false;
        } catch (Exception e) {
            log.error("停止定时任务失败：{}", jobId, e);
            return false;
        }
    }
    
    /**
     * 重启定时任务
     */
    public boolean restartJob(Long jobId) {
        SysJob job = sysJobService.getById(jobId);
        if (job == null) {
            return false;
        }
        
        stopJob(jobId);
        return startJob(job);
    }
    
    /**
     * 立即执行定时任务
     */
    public boolean executeJobNow(Long jobId) {
        try {
            SysJob job = sysJobService.getById(jobId);
            if (job == null) {
                return false;
            }
            
            Object taskBean = getTaskBean(job.getJobName());
            if (taskBean == null) {
                log.error("未找到任务Bean：{}", job.getJobName());
                return false;
            }
            
            // 异步执行任务
            taskScheduler.schedule(() -> executeJob(job, taskBean), java.time.Instant.now());
            return true;
        } catch (Exception e) {
            log.error("立即执行定时任务失败：{}", jobId, e);
            return false;
        }
    }
    
    /**
     * 停止所有定时任务
     */
    public void stopAllJobs() {
        scheduledTasks.forEach((jobId, future) -> {
            try {
                future.cancel(false);
                log.info("停止定时任务：{}", jobId);
            } catch (Exception e) {
                log.error("停止定时任务失败：{}", jobId, e);
            }
        });
        scheduledTasks.clear();
    }
    
    /**
     * 执行定时任务
     */
    private void executeJob(SysJob job, Object taskBean) {
        LocalDateTime startTime = LocalDateTime.now();
        SysJobLog jobLog = new SysJobLog()
                .setJobId(job.getId())
                .setJobName(job.getJobName())
                .setJobNameCn(job.getJobNameCn())
                .setStartTime(startTime)
                .setStatus(0); // 默认失败状态
        
        ExecutorService executorService = null;
        Future<?> taskFuture = null;
        
        try {
            // 检查任务是否被锁定
            SysJob currentJob = sysJobService.getById(job.getId());
            if (currentJob.getLocked() == 1) {
                log.warn("任务{}正在执行中，跳过本次执行", job.getJobName());
                return;
            }
            
            // 锁定任务
            sysJobService.updateLocked(job.getId(), 1);
            
            // 创建单独的线程池来执行任务，以便可以控制超时
            executorService = Executors.newSingleThreadExecutor(r -> {
                Thread thread = new Thread(r, "job-executor-" + job.getJobName());
                thread.setDaemon(true);
                return thread;
            });
            
            // 提交任务到线程池执行
            taskFuture = executorService.submit(() -> {
                try {
                    if (taskBean instanceof ScheduledTask) {
                        ((ScheduledTask) taskBean).execute();
                    } else {
                        // 通过反射调用execute方法
                        taskBean.getClass().getMethod("execute").invoke(taskBean);
                    }
                } catch (Exception e) {
                    throw new RuntimeException(e);
                }
            });
            
            // 获取超时时间，默认600秒
            int timeoutSeconds = currentJob.getJobTimeoutSec() != null ? currentJob.getJobTimeoutSec() : 600;
            
            // 等待任务完成或超时
            taskFuture.get(timeoutSeconds, TimeUnit.SECONDS);
            
            // 执行成功
            LocalDateTime endTime = LocalDateTime.now();
            long executeTime = java.time.Duration.between(startTime, endTime).toMillis();
            
            jobLog.setStatus(1)
                    .setEndTime(endTime)
                    .setExecuteTime((int) executeTime);
            
            // 更新任务的最后执行时间
            sysJobService.updateExecuteTime(job.getId(), startTime, null);
            
            log.info("定时任务执行成功：{} 耗时：{}ms", job.getJobName(), executeTime);
            
        } catch (TimeoutException e) {
            // 任务超时
            LocalDateTime endTime = LocalDateTime.now();
            long executeTime = java.time.Duration.between(startTime, endTime).toMillis();
            
            // 强制取消任务
            if (taskFuture != null) {
                taskFuture.cancel(true);
            }
            
            String errorMessage = String.format("任务执行超时，已强制停止。超时时间：%d秒", 
                    job.getJobTimeoutSec() != null ? job.getJobTimeoutSec() : 600);
            
            jobLog.setEndTime(endTime)
                    .setExecuteTime((int) executeTime)
                    .setErrorMessage(errorMessage);
            
            log.error("定时任务执行超时：{} 超时时间：{}秒 已强制停止", 
                    job.getJobName(), 
                    job.getJobTimeoutSec() != null ? job.getJobTimeoutSec() : 600);
            
        } catch (Exception e) {
            LocalDateTime endTime = LocalDateTime.now();
            long executeTime = java.time.Duration.between(startTime, endTime).toMillis();
            
            // 如果是ExecutionException，获取真实的异常信息
            String errorMessage = e.getMessage();
            if (e instanceof ExecutionException && e.getCause() != null) {
                errorMessage = e.getCause().getMessage();
            }
            
            jobLog.setEndTime(endTime)
                    .setExecuteTime((int) executeTime)
                    .setErrorMessage(errorMessage);
            
            log.error("定时任务执行失败：{}", job.getJobName(), e);
        } finally {
            // 清理资源
            if (taskFuture != null && !taskFuture.isDone()) {
                taskFuture.cancel(true);
            }
            if (executorService != null) {
                executorService.shutdownNow();
                try {
                    if (!executorService.awaitTermination(5, TimeUnit.SECONDS)) {
                        log.warn("任务执行器未能在5秒内完全关闭：{}", job.getJobName());
                    }
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
            
            // 解锁任务
            sysJobService.updateLocked(job.getId(), 0);
            
            // 保存执行日志
            sysJobLogService.saveLog(jobLog);
        }
    }
    
    /**
     * 根据任务名称获取任务Bean
     */
    private Object getTaskBean(String jobName) {
        try {
            return applicationContext.getBean(jobName);
        } catch (Exception e) {
            log.warn("未找到Bean：{}，尝试按类名查找", jobName);
            try {
                // 尝试查找所有实现了ScheduledTask接口的Bean
                Map<String, ScheduledTask> taskBeans = applicationContext.getBeansOfType(ScheduledTask.class);
                for (Map.Entry<String, ScheduledTask> entry : taskBeans.entrySet()) {
                    if (entry.getKey().equals(jobName) || 
                        entry.getValue().getClass().getSimpleName().equals(jobName)) {
                        return entry.getValue();
                    }
                }
            } catch (Exception ex) {
                log.error("查找任务Bean失败：{}", jobName, ex);
            }
            return null;
        }
    }
    
    /**
     * 获取正在运行的任务数量
     */
    public int getRunningJobCount() {
        return scheduledTasks.size();
    }
    
    /**
     * 检查任务是否正在运行
     */
    public boolean isJobRunning(Long jobId) {
        return scheduledTasks.containsKey(jobId);
    }
} 