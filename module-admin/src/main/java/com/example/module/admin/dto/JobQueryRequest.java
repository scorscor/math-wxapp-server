package com.example.module.admin.dto;

import com.example.module.common.view.RequestPageBase;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 定时任务查询请求
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class JobQueryRequest extends RequestPageBase {
    
    /**
     * 任务名称
     */
    private String jobName;
    
    /**
     * 任务中文名称
     */
    private String jobNameCn;
    
    /**
     * 状态：0-禁用，1-启用
     */
    private Integer status;
} 