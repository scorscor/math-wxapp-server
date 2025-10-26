package com.example.module.service.mapper;

import com.example.module.service.entity.SysJobLog;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务日志Mapper接口
 */
@Mapper
public interface SysJobLogMapper {
    
    /**
     * 根据ID查询
     */
    SysJobLog selectById(Long id);
    
    /**
     * 条件查询日志列表
     */
    List<SysJobLog> selectByCondition(@Param("jobId") Long jobId,
                                      @Param("jobName") String jobName,
                                      @Param("status") Integer status,
                                      @Param("startTime") LocalDateTime startTime,
                                      @Param("endTime") LocalDateTime endTime);
    
    /**
     * 插入日志
     */
    int insert(SysJobLog sysJobLog);
    
    /**
     * 删除日志
     */
    int deleteById(Long id);
    
    /**
     * 根据任务ID删除日志
     */
    int deleteByJobId(Long jobId);
    
    /**
     * 批量删除过期日志
     */
    int deleteExpiredLogs(@Param("expireTime") LocalDateTime expireTime);
} 