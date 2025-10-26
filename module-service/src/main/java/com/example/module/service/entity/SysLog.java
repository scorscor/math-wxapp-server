package com.example.module.service.entity;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 系统日志实体
 */
@Data
public class SysLog {
    
    /**
     * 日志ID
     */
    private Long id;
    
    /**
     * 用户名
     */
    private String username;
    
    /**
     * 操作
     */
    private String operation;
    
    /**
     * 方法名
     */
    private String method;
    
    /**
     * 参数
     */
    private String params;
    
    /**
     * 执行时长(毫秒)
     */
    private Long time;
    
    /**
     * IP地址
     */
    private String ip;
    
    /**
     * 创建时间
     */
    private LocalDateTime createTime;
} 