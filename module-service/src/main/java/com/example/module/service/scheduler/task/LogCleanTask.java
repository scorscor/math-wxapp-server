package com.example.module.service.scheduler.task;

import com.example.module.service.scheduler.ScheduledTask;
import com.example.module.service.service.SysJobLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

/**
 * 日志清理定时任务
 */
@Slf4j
@Component("logCleanTask")
public class LogCleanTask implements ScheduledTask {
    
    @Autowired
    private SysJobLogService sysJobLogService;
    
    @Override
    public void execute() throws Exception {
        log.info("开始清理过期定时任务日志");
        
        // 清理30天前的日志
        boolean result = sysJobLogService.cleanExpiredLogs(30);
        
        if (result) {
            log.info("清理过期定时任务日志完成");
        } else {
            log.error("清理过期定时任务日志失败");
        }
    }
    
    @Override
    public String getTaskDescription() {
        return "清理过期定时任务日志";
    }
} 