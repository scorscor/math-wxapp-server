package com.example.module.service.service;

import com.example.module.service.entity.SysJob;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务Service接口
 */
public interface SysJobService {
    
    /**
     * 根据ID查询
     */
    SysJob getById(Long id);
    
    /**
     * 根据任务名称查询
     */
    SysJob getByJobName(String jobName);
    
    /**
     * 查询所有启用的任务
     */
    List<SysJob> getEnabledJobs();
    
    /**
     * 条件查询任务列表
     */
    List<SysJob> listByCondition(String jobName, String jobNameCn, Integer status);
    
    /**
     * 保存任务
     */
    boolean saveJob(SysJob sysJob);
    
    /**
     * 更新任务
     */
    boolean updateJob(SysJob sysJob);
    
    /**
     * 删除任务
     */
    boolean deleteJob(Long id);
    
    /**
     * 更新任务状态
     */
    boolean updateStatus(Long id, Integer status);
    
    /**
     * 更新任务锁定状态
     */
    boolean updateLocked(Long id, Integer locked);
    
    /**
     * 更新任务执行时间
     */
    boolean updateExecuteTime(Long id, LocalDateTime lastExecuteTime, LocalDateTime nextExecuteTime);
    
    /**
     * 立即执行任务
     */
    boolean executeJobNow(Long id);
} 