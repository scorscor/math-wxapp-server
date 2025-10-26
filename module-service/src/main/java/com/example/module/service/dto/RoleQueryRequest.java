package com.example.module.service.dto;

import com.example.module.common.view.RequestPageBase;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 角色查询请求
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class RoleQueryRequest extends RequestPageBase {
    
    /**
     * 角色名称关键词（模糊匹配）
     */
    private String roleName;
    
    /**
     * 角色编码关键词（模糊匹配）
     */
    private String roleCode;
    
    /**
     * 角色状态 0：禁用，1：正常
     */
    private Integer status;
} 