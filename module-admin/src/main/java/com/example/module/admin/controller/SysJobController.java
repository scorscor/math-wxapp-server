package com.example.module.admin.controller;

import com.example.module.admin.dto.JobQueryRequest;
import com.example.module.common.view.ViewResult;
import com.example.module.common.view.ViewPageResult;
import com.example.module.service.entity.SysJob;
import com.example.module.service.scheduler.SchedulerManager;
import com.example.module.service.service.SysJobService;
import com.github.pagehelper.PageInfo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务管理Controller
 */
@Slf4j
@RestController
@RequestMapping("/api/admin/job")
public class SysJobController {
    
    @Autowired
    private SysJobService sysJobService;
    
    @Autowired
    private SchedulerManager schedulerManager;
    
    /**
     * 分页查询定时任务
     */
    @PostMapping("/list")
    public ViewResult list(@RequestBody JobQueryRequest request) {
        try {
            request.startPage();
            List<SysJob> list = sysJobService.listByCondition(
                    request.getJobName(), 
                    request.getJobNameCn(), 
                    request.getStatus()
            );
            return ViewPageResult.getSuccessList(list);
        } catch (Exception e) {
            log.error("查询定时任务列表失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 根据ID查询定时任务
     */
    @GetMapping("/{id}")
    public ViewResult getById(@PathVariable Long id) {
        try {
            SysJob job = sysJobService.getById(id);
            if (job != null) {
                return ViewResult.getDefaultSuccessResult(job);
            }
            return ViewResult.getDefaultERRORResult("定时任务不存在");
        } catch (Exception e) {
            log.error("查询定时任务失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 新增定时任务
     */
    @PostMapping("/save")
    public ViewResult save(@RequestBody SysJob sysJob) {
        try {
            // 检查任务名称是否重复
            SysJob existJob = sysJobService.getByJobName(sysJob.getJobName());
            if (existJob != null) {
                return ViewResult.getDefaultERRORResult("任务名称已存在");
            }
            
            sysJob.setCreateBy("admin"); // 实际项目中应该从当前登录用户获取
            sysJob.setCreateTime(LocalDateTime.now());
            sysJob.setUpdateTime(LocalDateTime.now());
            
            boolean result = sysJobService.saveJob(sysJob);
            if (result) {
                // 如果任务是启用状态，立即启动
                if (sysJob.getStatus() == 1) {
                    schedulerManager.startJob(sysJob);
                }
                return ViewResult.getDefaultSuccessResult("创建成功");
            }
            return ViewResult.getDefaultERRORResult("创建失败");
        } catch (Exception e) {
            log.error("创建定时任务失败", e);
            return ViewResult.getDefaultERRORResult("创建失败：" + e.getMessage());
        }
    }
    
    /**
     * 更新定时任务
     */
    @PostMapping("/update")
    public ViewResult update(@RequestBody SysJob sysJob) {
        try {
            SysJob existJob = sysJobService.getById(sysJob.getId());
            if (existJob == null) {
                return ViewResult.getDefaultERRORResult("定时任务不存在");
            }
            
            sysJob.setUpdateBy("admin"); // 实际项目中应该从当前登录用户获取
            sysJob.setUpdateTime(LocalDateTime.now());
            
            boolean result = sysJobService.updateJob(sysJob);
            if (result) {
                // 重启任务以应用新配置
                schedulerManager.restartJob(sysJob.getId());
                return ViewResult.getDefaultSuccessResult("更新成功");
            }
            return ViewResult.getDefaultERRORResult("更新失败");
        } catch (Exception e) {
            log.error("更新定时任务失败", e);
            return ViewResult.getDefaultERRORResult("更新失败：" + e.getMessage());
        }
    }
    
    /**
     * 删除定时任务
     */
    @PostMapping("/delete/{id}")
    public ViewResult delete(@PathVariable Long id) {
        try {
            SysJob job = sysJobService.getById(id);
            if (job == null) {
                return ViewResult.getDefaultERRORResult("定时任务不存在");
            }
            
            // 先停止任务
            schedulerManager.stopJob(id);
            
            boolean result = sysJobService.deleteJob(id);
            if (result) {
                return ViewResult.getDefaultSuccessResult("删除成功");
            }
            return ViewResult.getDefaultERRORResult("删除失败");
        } catch (Exception e) {
            log.error("删除定时任务失败", e);
            return ViewResult.getDefaultERRORResult("删除失败：" + e.getMessage());
        }
    }
    
    /**
     * 启用/禁用定时任务
     */
    @PostMapping("/status/{id}")
    public ViewResult changeStatus(@PathVariable Long id, @RequestParam Integer status) {
        try {
            boolean result = sysJobService.updateStatus(id, status);
            if (result) {
                if (status == 1) {
                    // 启用任务
                    SysJob job = sysJobService.getById(id);
                    schedulerManager.startJob(job);
                } else {
                    // 禁用任务
                    schedulerManager.stopJob(id);
                }
                return ViewResult.getDefaultSuccessResult(status == 1 ? "启用成功" : "禁用成功");
            }
            return ViewResult.getDefaultERRORResult("操作失败");
        } catch (Exception e) {
            log.error("修改定时任务状态失败", e);
            return ViewResult.getDefaultERRORResult("操作失败：" + e.getMessage());
        }
    }
    
    /**
     * 立即执行定时任务
     */
    @PostMapping("/execute/{id}")
    public ViewResult executeNow(@PathVariable Long id) {
        try {
            boolean result = schedulerManager.executeJobNow(id);
            if (result) {
                return ViewResult.getDefaultSuccessResult("任务已提交执行");
            }
            return ViewResult.getDefaultERRORResult("执行失败");
        } catch (Exception e) {
            log.error("立即执行定时任务失败", e);
            return ViewResult.getDefaultERRORResult("执行失败：" + e.getMessage());
        }
    }
    
    /**
     * 获取定时任务运行状态
     */
    @GetMapping("/status/{id}")
    public ViewResult getJobStatus(@PathVariable Long id) {
        try {
            boolean isRunning = schedulerManager.isJobRunning(id);
            return ViewResult.getDefaultSuccessResult(isRunning);
        } catch (Exception e) {
            log.error("获取定时任务状态失败", e);
            return ViewResult.getDefaultERRORResult("获取状态失败");
        }
    }
} 