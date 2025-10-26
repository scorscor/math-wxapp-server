package com.example.module.admin.vo;

import com.example.module.service.entity.SysRole;
import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 管理员展示VO
 */
@Data
public class AdminVO {

    /**
     * 管理员ID
     */
    private Long id;

    /**
     * 用户名
     */
    private String username;

    /**
     * 真实姓名
     */
    private String realName;

    /**
     * 头像
     */
    private String avatar;

    /**
     * 邮箱
     */
    private String email;

    /**
     * 手机号
     */
    private String mobile;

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
     * 角色列表
     */
    private List<SysRole> roles;

    /**
     * 角色名称列表
     */
    private List<String> roleNames;
} 