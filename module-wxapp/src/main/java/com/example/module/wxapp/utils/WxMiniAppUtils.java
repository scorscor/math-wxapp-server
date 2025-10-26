package com.example.module.wxapp.utils;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.example.module.wxapp.config.WxMiniAppConfig;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * 微信小程序工具类
 */
@Slf4j
@Component
public class WxMiniAppUtils {

    @Autowired
    private WxMiniAppConfig wxMiniAppConfig;
    
    @Autowired
    private RestTemplate restTemplate;
    
    /**
     * 微信code2Session接口地址
     */
    private static final String CODE_2_SESSION_URL = "https://api.weixin.qq.com/sns/jscode2session?appid={appid}&secret={secret}&js_code={code}&grant_type=authorization_code";
    
    /**
     * 通过临时登录凭证获取openId和sessionKey
     *
     * @param code 临时登录凭证
     * @return 返回结果，包含openId和sessionKey
     */
    public JSONObject code2Session(String code) {
        if (StringUtils.isBlank(code)) {
            return null;
        }
        
        try {
            Map<String, String> params = new HashMap<>(3);
            params.put("appid", wxMiniAppConfig.getAppid());
            params.put("secret", wxMiniAppConfig.getSecret());
            params.put("code", code);
            
            String response = restTemplate.getForObject(CODE_2_SESSION_URL, String.class, params);
            log.info("微信code2Session结果: {}", response);
            
            if (StringUtils.isNotBlank(response)) {
                JSONObject jsonObject = JSON.parseObject(response);
                if (jsonObject.getInteger("errcode") == null || jsonObject.getInteger("errcode") == 0) {
                    return jsonObject;
                }
            }
        } catch (Exception e) {
            log.error("微信code2Session异常", e);
        }
        
        return null;
    }
    
    /**
     * 生成登录令牌
     *
     * @return 令牌字符串
     */
    public String generateToken() {
        return UUID.randomUUID().toString().replaceAll("-", "");
    }
} 