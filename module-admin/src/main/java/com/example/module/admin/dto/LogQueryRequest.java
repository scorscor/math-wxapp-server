package com.example.module.admin.dto;

import com.example.module.common.view.RequestPageBase;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.time.LocalDateTime;

/**
 * 系统日志查询请求
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class LogQueryRequest extends RequestPageBase {
    
    /**
     * 用户名
     */
    private String username;
    
    /**
     * 操作
     */
    private String operation;
    
    /**
     * 开始时间
     */
    private LocalDateTime startTime;
    
    /**
     * 结束时间
     */
    private LocalDateTime endTime;
} 