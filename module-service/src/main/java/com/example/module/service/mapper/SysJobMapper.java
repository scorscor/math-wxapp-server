package com.example.module.service.mapper;

import com.example.module.service.entity.SysJob;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务Mapper接口
 */
@Mapper
public interface SysJobMapper {
    
    /**
     * 根据ID查询
     */
    SysJob selectById(Long id);
    
    /**
     * 根据任务名称查询
     */
    SysJob selectByJobName(String jobName);
    
    /**
     * 查询所有启用的任务
     */
    List<SysJob> selectEnabledJobs();
    
    /**
     * 条件查询任务列表
     */
    List<SysJob> selectByCondition(@Param("jobName") String jobName,
                                   @Param("jobNameCn") String jobNameCn,
                                   @Param("status") Integer status);
    
    /**
     * 插入任务
     */
    int insert(SysJob sysJob);
    
    /**
     * 更新任务
     */
    int updateById(SysJob sysJob);
    
    /**
     * 删除任务
     */
    int deleteById(Long id);
    
    /**
     * 更新任务状态
     */
    int updateStatus(@Param("id") Long id, @Param("status") Integer status);
    
    /**
     * 更新任务锁定状态
     */
    int updateLocked(@Param("id") Long id, @Param("locked") Integer locked);
    
    /**
     * 更新任务执行时间
     */
    int updateExecuteTime(@Param("id") Long id, 
                          @Param("lastExecuteTime") LocalDateTime lastExecuteTime,
                          @Param("nextExecuteTime") LocalDateTime nextExecuteTime);
} 