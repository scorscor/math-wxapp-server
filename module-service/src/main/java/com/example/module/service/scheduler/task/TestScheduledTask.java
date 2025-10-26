package com.example.module.service.scheduler.task;

import com.example.module.service.scheduler.ScheduledTask;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

/**
 * 测试定时任务
 */
@Slf4j
@Component("testScheduledTask")
public class TestScheduledTask implements ScheduledTask {
    
    @Override
    public void execute() throws Exception {
        log.info("执行测试定时任务开始");
        
        // 模拟任务执行
        Thread.sleep(2000);
        
        log.info("执行测试定时任务完成");
    }
    
    @Override
    public String getTaskDescription() {
        return "测试定时任务";
    }
} 