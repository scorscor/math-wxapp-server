package com.example.module.service.entity;

import lombok.Data;
import java.io.Serializable;
import java.util.Date;

/**
 * 管理员与角色关系实体类
 */
@Data
public class SysAdminRole implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * ID
     */
    private Long id;

    /**
     * 管理员ID
     */
    private Long adminId;

    /**
     * 角色ID
     */
    private Long roleId;

    /**
     * 创建时间
     */
    private Date createTime;
} 