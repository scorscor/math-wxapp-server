package com.example.module.service.entity;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.experimental.Accessors;

import java.time.LocalDateTime;

/**
 * 定时任务实体类
 */
@Data
@EqualsAndHashCode(callSuper = false)
@Accessors(chain = true)
public class SysJob {
    
    /**
     * 主键ID
     */
    private Long id;
    
    /**
     * 任务名称
     */
    private String jobName;
    
    /**
     * 任务中文名称
     */
    private String jobNameCn;
    
    /**
     * 任务描述
     */
    private String jobDesc;
    
    /**
     * Cron表达式
     */
    private String cronExpression;
    
    /**
     * 任务超时时间（秒）
     */
    private Integer jobTimeoutSec;
    
    /**
     * 剩余时间（秒）
     */
    private Integer remainTimeSec;
    
    /**
     * 是否锁定：0-未锁定，1-锁定
     */
    private Integer locked;
    
    /**
     * 状态：0-禁用，1-启用
     */
    private Integer status;
    
    /**
     * 最后执行时间
     */
    private LocalDateTime lastExecuteTime;
    
    /**
     * 下次执行时间
     */
    private LocalDateTime nextExecuteTime;
    
    /**
     * 创建时间
     */
    private LocalDateTime createTime;
    
    /**
     * 更新时间
     */
    private LocalDateTime updateTime;
    
    /**
     * 创建人
     */
    private String createBy;
    
    /**
     * 更新人
     */
    private String updateBy;
} 