package com.example.module.admin.dto;

import com.example.module.common.view.RequestPageBase;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.time.LocalDateTime;

/**
 * 定时任务日志查询请求
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class JobLogQueryRequest extends RequestPageBase {
    
    /**
     * 任务ID
     */
    private Long jobId;
    
    /**
     * 任务名称
     */
    private String jobName;
    
    /**
     * 执行状态：0-失败，1-成功
     */
    private Integer status;
    
    /**
     * 开始时间
     */
    private LocalDateTime startTime;
    
    /**
     * 结束时间
     */
    private LocalDateTime endTime;
} 