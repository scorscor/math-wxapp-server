package com.example.module.admin.dto;

import com.example.module.common.view.RequestPageBase;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 系统配置查询请求
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ConfQueryRequest extends RequestPageBase {
    
    /**
     * 配置项名称
     */
    private String name;
    
    /**
     * 配置项中文名称
     */
    private String cnName;
    
    /**
     * 配置类型：TEXT-文本，RICH_TEXT-富文本，MEDIA-多媒体
     */
    private String configType;
} 