package com.example.module.service.service;

import com.example.module.service.entity.SysJobLog;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务日志Service接口
 */
public interface SysJobLogService {
    
    /**
     * 根据ID查询
     */
    SysJobLog getById(Long id);
    
    /**
     * 条件查询日志列表
     */
    List<SysJobLog> listByCondition(Long jobId, String jobName, Integer status, 
                                    LocalDateTime startTime, LocalDateTime endTime);
    
    /**
     * 保存日志
     */
    boolean saveLog(SysJobLog sysJobLog);
    
    /**
     * 删除日志
     */
    boolean deleteLog(Long id);
    
    /**
     * 根据任务ID删除日志
     */
    boolean deleteByJobId(Long jobId);
    
    /**
     * 清理过期日志
     */
    boolean cleanExpiredLogs(int days);
} 