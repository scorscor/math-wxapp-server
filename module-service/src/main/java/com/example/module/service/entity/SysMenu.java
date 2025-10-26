package com.example.module.service.entity;

import lombok.Data;
import java.io.Serializable;
import java.util.Date;
import java.util.List;

/**
 * 菜单实体类
 */
@Data
public class SysMenu implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 菜单ID
     */
    private Long id;

    /**
     * 父菜单ID
     */
    private Long parentId;

    /**
     * 菜单名称（根据URL处理后的内容，如：/system/admin 处理为 system admin）
     */
    private String name;
    
    /**
     * 菜单标题（显示名称）
     */
    private String title;

    /**
     * 菜单URL
     */
    private String url;

    /**
     * 路径（URL的最后一部分）
     */
    private String path;

    /**
     * 权限标识
     */
    private String perms;

    /**
     * 类型 0：目录，1：菜单，2：按钮
     */
    private Integer type;

    /**
     * 菜单图标
     */
    private String icon;

    /**
     * 排序
     */
    private Integer orderNum;

    /**
     * 状态 0：禁用，1：正常
     */
    private Integer status;

    /**
     * 是否缓存（0：不缓存，1：缓存）
     */
    private Boolean noCache;

    /**
     * 是否固定在标签栏（0：不固定，1：固定）
     */
    private Boolean affix;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 更新时间
     */
    private Date updateTime;
    
    /**
     * 子菜单列表
     */
    private List<SysMenu> children;
} 