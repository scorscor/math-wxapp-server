package com.example.module.admin.dto;

import com.example.module.common.view.RequestPageBase;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 菜单查询参数
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class MenuQueryDTO extends RequestPageBase {
    
    /**
     * 菜单名称关键词（模糊匹配title字段）
     */
    private String title;
} 