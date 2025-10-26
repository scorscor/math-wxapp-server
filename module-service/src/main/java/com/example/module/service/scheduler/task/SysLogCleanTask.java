package com.example.module.service.scheduler.task;

import com.example.module.service.scheduler.ScheduledTask;
import com.example.module.service.service.SysLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

/**
 * 系统日志清理定时任务
 */
@Slf4j
@Component("sysLogCleanTask")
public class SysLogCleanTask implements ScheduledTask {
    
    @Autowired
    private SysLogService sysLogService;
    
    @Override
    public void execute() throws Exception {
        log.info("开始清理系统日志，清理两个月之前的数据");
        
        try {
            // 清理两个月之前的日志
            LocalDateTime beforeTime = LocalDateTime.now().minusMonths(2);
            int deletedCount = sysLogService.cleanExpiredLogs(beforeTime);
            
            log.info("系统日志清理完成，共清理了{}条记录", deletedCount);
        } catch (Exception e) {
            log.error("清理系统日志失败", e);
            throw e;
        }
    }
    
    @Override
    public String getTaskDescription() {
        return "系统日志清理定时任务，每月清理两个月之前的sys_log数据";
    }
} 