package com.example.module.service.mapper;

import com.example.module.service.entity.SysLog;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 系统日志Mapper
 */
@Mapper
public interface SysLogMapper {
    
    /**
     * 根据ID查询
     */
    SysLog selectById(@Param("id") Long id);
    
    /**
     * 插入日志
     */
    int insert(SysLog sysLog);
    
    /**
     * 根据ID删除
     */
    int deleteById(@Param("id") Long id);
    
    /**
     * 条件查询日志列表
     */
    List<SysLog> listByCondition(@Param("username") String username,
                                 @Param("operation") String operation,
                                 @Param("startTime") LocalDateTime startTime,
                                 @Param("endTime") LocalDateTime endTime);
    
    /**
     * 清理过期日志
     */
    int cleanExpiredLogs(@Param("beforeTime") LocalDateTime beforeTime);
} 