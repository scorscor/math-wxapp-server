package com.example.module.common.constant;

/**
 * Redis键常量类
 */
public class RedisKeyConstant {
    
    /**
     * 微信小程序用户会话键前缀
     */
    public static final String WX_SESSION_KEY_PREFIX = "wx:session:";
    
    /**
     * 微信小程序用户会话有效期（单位：秒）7天
     */
    public static final long WX_SESSION_EXPIRE = 7 * 24 * 60 * 60;
    
    /**
     * 获取微信用户会话键
     *
     * @param openId 微信openId
     * @return Redis键
     */
    public static String getWxSessionKey(String openId) {
        return WX_SESSION_KEY_PREFIX + openId;
    }
    
    /**
     * 管理员Token键前缀
     */
    public static final String ADMIN_TOKEN_KEY_PREFIX = "admin:token:";
    
    /**
     * 管理员Token有效期（单位：秒）24小时
     */
    public static final long ADMIN_TOKEN_EXPIRE = 24 * 60 * 60;
    
    /**
     * 获取管理员Token键
     *
     * @param token 令牌
     * @return Redis键
     */
    public static String getAdminTokenKey(String token) {
        return ADMIN_TOKEN_KEY_PREFIX + token;
    }
} 