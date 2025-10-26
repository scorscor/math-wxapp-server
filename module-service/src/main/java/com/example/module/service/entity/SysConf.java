package com.example.module.service.entity;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.experimental.Accessors;

import java.time.LocalDateTime;

/**
 * 系统配置实体类
 */
@Data
@EqualsAndHashCode(callSuper = false)
@Accessors(chain = true)
public class SysConf {
    
    /**
     * 主键ID
     */
    private Integer id;
    
    /**
     * 配置项名称
     */
    private String name;
    
    /**
     * 配置内容
     */
    private String content;
    
    /**
     * 创建时间
     */
    private LocalDateTime createTime;
    
    /**
     * 配置类型：TEXT-文本，RICH_TEXT-富文本，MEDIA-多媒体
     */
    private String configType;
    
    /**
     * 配置项中文名称
     */
    private String cnName;
    
    /**
     * 配置项描述
     */
    private String describe;
} 