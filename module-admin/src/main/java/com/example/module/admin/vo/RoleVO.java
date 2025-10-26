package com.example.module.admin.vo;

import com.example.module.service.entity.SysMenu;
import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 角色展示VO
 */
@Data
public class RoleVO {

    /**
     * 角色ID
     */
    private Long id;

    /**
     * 角色名称
     */
    private String roleName;

    /**
     * 角色标识
     */
    private String roleCode;

    /**
     * 角色描述
     */
    private String description;

    /**
     * 状态 0：禁用，1：正常
     */
    private Integer status;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 更新时间
     */
    private Date updateTime;

    /**
     * 菜单列表
     */
    private List<SysMenu> menus;

    /**
     * 菜单名称列表
     */
    private List<String> menuNames;
} 