package com.example.module.service.dto;

import com.example.module.common.view.RequestPageBase;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 管理员查询请求DTO
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class AdminQueryRequest extends RequestPageBase {

    /**
     * 用户名
     */
    private String username;

    /**
     * 真实姓名
     */
    private String realName;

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
} 