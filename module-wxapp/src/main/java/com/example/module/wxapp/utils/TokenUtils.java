package com.example.module.wxapp.utils;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.example.module.common.constant.RedisKeyConstant;
import com.example.module.common.util.RedisUtil;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

/**
 * Token工具类
 */
@Slf4j
@Component
public class TokenUtils {

    @Autowired
    private RedisUtil redisUtil;
    
    /**
     * 验证token是否有效
     *
     * @param token 令牌
     * @param openId 微信openId
     * @return 是否有效
     */
    public boolean verifyToken(String token, String openId) {
        if (StringUtils.isBlank(token) || StringUtils.isBlank(openId)) {
            return false;
        }
        
        try {
            // 获取Redis中存储的sessionKey
            String redisKey = RedisKeyConstant.getWxSessionKey(openId);
            Object sessionKey = redisUtil.get(redisKey);
            
            // 如果sessionKey不存在，说明登录已过期
            if (sessionKey == null) {
                return false;
            }
            
            // 刷新过期时间
            redisUtil.expire(redisKey, RedisKeyConstant.WX_SESSION_EXPIRE);
            return true;
        } catch (Exception e) {
            log.error("验证token异常", e);
            return false;
        }
    }
    
    /**
     * 从token中解析用户ID
     *
     * @param token 令牌
     * @return 用户ID
     */
    public Long getUserIdFromToken(String token) {
        if (StringUtils.isBlank(token)) {
            return null;
        }
        
        try {
            // 这里假设token的格式是：userId_openId_timestamp
            // 实际项目中可能需要更复杂的解析逻辑，如JWT
            String[] parts = token.split("_");
            if (parts.length >= 1) {
                return Long.parseLong(parts[0]);
            }
        } catch (Exception e) {
            log.error("解析token异常", e);
        }
        
        return null;
    }
    
    /**
     * 从token中解析openId
     *
     * @param token 令牌
     * @return openId
     */
    public String getOpenIdFromToken(String token) {
        if (StringUtils.isBlank(token)) {
            return null;
        }
        
        try {
            // 这里假设token的格式是：userId_openId_timestamp
            String[] parts = token.split("_");
            if (parts.length >= 2) {
                return parts[1];
            }
        } catch (Exception e) {
            log.error("解析token异常", e);
        }
        
        return null;
    }
} 