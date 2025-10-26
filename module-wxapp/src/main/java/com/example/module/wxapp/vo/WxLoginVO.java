package com.example.module.wxapp.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 微信登录请求参数
 */
@Data
public class WxLoginVO implements Serializable {
    private static final long serialVersionUID = 1L;

    /**
     * 微信临时登录凭证
     */
    private String code;

    /**
     * 用户信息
     */
    private UserInfo userInfo;

    @Data
    public static class UserInfo implements Serializable {
        private static final long serialVersionUID = 1L;

        /**
         * 用户昵称
         */
        private String nickName;

        /**
         * 用户头像
         */
        private String avatarUrl;

        /**
         * 性别 0-未知 1-男 2-女
         */
        private Integer gender;

        /**
         * 国家
         */
        private String country;

        /**
         * 省份
         */
        private String province;

        /**
         * 城市
         */
        private String city;

        /**
         * 语言
         */
        private String language;
    }
} 