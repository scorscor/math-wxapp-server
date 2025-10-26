package com.example.module.service.scheduler;

/**
 * 定时任务统一接口
 */
public interface ScheduledTask {
    
    /**
     * 执行任务
     */
    void execute() throws Exception;
    
    /**
     * 获取任务描述
     */
    default String getTaskDescription() {
        return "定时任务";
    }
} 