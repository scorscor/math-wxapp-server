package com.example.module.wxapp.dto;

import lombok.Data;

import java.io.Serializable;

/**
 * 微信登录结果DTO
 */
@Data
public class WxLoginResultDTO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 用户登录态token
     */
    private String token;

    /**
     * 用户昵称
     */
    private String nickName;

    /**
     * 用户头像
     */
    private String avatarUrl;

    /**
     * 手机号
     */
    private String phone;

    /**
     * 是否新用户
     */
    private Boolean isNewUser;
} 