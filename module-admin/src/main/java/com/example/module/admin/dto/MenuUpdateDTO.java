package com.example.module.admin.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

/**
 * 菜单更新DTO
 */
@Data
public class MenuUpdateDTO {

    /**
     * 父菜单ID
     */
    @NotNull(message = "父菜单ID不能为空")
    private Long parentId;

    /**
     * 菜单名称
     */
    @NotBlank(message = "菜单名称不能为空")
    @Size(max = 50, message = "菜单名称长度不能超过50个字符")
    private String name;

    /**
     * 菜单标题（显示名称）
     */
    @Size(max = 100, message = "菜单标题长度不能超过100个字符")
    private String title;

    /**
     * 菜单URL
     */
    @Size(max = 200, message = "菜单URL长度不能超过200个字符")
    private String url;

    /**
     * 路径（URL的最后一部分）
     */
    @Size(max = 100, message = "路径长度不能超过100个字符")
    private String path;

    /**
     * 权限标识
     */
    @Size(max = 500, message = "权限标识长度不能超过500个字符")
    private String perms;

    /**
     * 类型 0：目录，1：菜单，2：按钮
     */
    @NotNull(message = "菜单类型不能为空")
    private Integer type;

    /**
     * 菜单图标
     */
    @Size(max = 50, message = "菜单图标长度不能超过50个字符")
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
} 