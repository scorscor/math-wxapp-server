package com.example.module.service.service;

import com.example.module.service.entity.SysLog;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 系统日志Service接口
 */
public interface SysLogService {
    
    /**
     * 根据ID查询
     */
    SysLog getById(Long id);
    
    /**
     * 条件查询日志列表
     */
    List<SysLog> listByCondition(String username, String operation, 
                                LocalDateTime startTime, LocalDateTime endTime);
    
    /**
     * 保存日志
     */
    boolean saveLog(SysLog sysLog);
    
    /**
     * 异步保存日志
     */
    void saveLogAsync(SysLog sysLog);
    
    /**
     * 删除日志
     */
    boolean deleteLog(Long id);
    
    /**
     * 清理过期日志（按天数）
     */
    boolean cleanExpiredLogs(int days);
    
    /**
     * 清理过期日志（按时间）
     */
    int cleanExpiredLogs(LocalDateTime beforeTime);
} 