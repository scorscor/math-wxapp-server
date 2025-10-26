package com.example.module.wxapp.service.impl;

import com.alibaba.fastjson.JSONObject;
import com.example.module.common.constant.RedisKeyConstant;
import com.example.module.common.util.RedisUtil;
import com.example.module.service.entity.WxUser;
import com.example.module.service.service.WxUserService;
import com.example.module.wxapp.dto.WxLoginResultDTO;
import com.example.module.wxapp.service.WxLoginService;
import com.example.module.wxapp.utils.WxMiniAppUtils;
import com.example.module.wxapp.vo.WxLoginVO;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;

/**
 * 微信登录服务实现类
 */
@Slf4j
@Service
public class WxLoginServiceImpl implements WxLoginService {

    @Autowired
    private WxMiniAppUtils wxMiniAppUtils;
    
    @Autowired
    private WxUserService wxUserService;
    
    @Autowired
    private RedisUtil redisUtil;
    
    @Override
    public WxLoginResultDTO login(WxLoginVO loginVO) {
        // 参数校验
        if (loginVO == null || StringUtils.isBlank(loginVO.getCode())) {
            throw new IllegalArgumentException("登录参数不能为空");
        }
        
        // 通过code获取openId和sessionKey
        JSONObject sessionData = wxMiniAppUtils.code2Session(loginVO.getCode());
        if (sessionData == null) {
            throw new IllegalArgumentException("微信登录失败，请稍后重试");
        }
        
        String openId = sessionData.getString("openid");
        String sessionKey = sessionData.getString("session_key");
        String unionId = sessionData.getString("unionid");
        
        if (StringUtils.isBlank(openId) || StringUtils.isBlank(sessionKey)) {
            throw new IllegalArgumentException("获取微信登录态失败");
        }
        
        // 查询用户信息
        WxUser wxUser = wxUserService.getByOpenId(openId);
        boolean isNewUser = wxUser == null;
        
        // 处理用户信息
        if (wxUser == null) {
            wxUser = new WxUser();
            wxUser.setOpenId(openId);
        }
        
        // 更新sessionKey和登录时间
        wxUser.setSessionKey(sessionKey);
        wxUser.setLastLoginTime(new Date());
        
        // 设置unionId
        if (StringUtils.isNotBlank(unionId)) {
            wxUser.setUnionId(unionId);
        }
        
        // 设置用户信息
        if (loginVO.getUserInfo() != null) {
            WxLoginVO.UserInfo userInfo = loginVO.getUserInfo();
            wxUser.setNickName(userInfo.getNickName());
            wxUser.setAvatarUrl(userInfo.getAvatarUrl());
            wxUser.setGender(userInfo.getGender());
            wxUser.setCountry(userInfo.getCountry());
            wxUser.setProvince(userInfo.getProvince());
            wxUser.setCity(userInfo.getCity());
            wxUser.setLanguage(userInfo.getLanguage());
        }
        
        // 保存用户信息
        wxUser = wxUserService.saveWxUser(wxUser);
        
        // 生成登录令牌 (格式: userId_openId_timestamp)
        String token = wxUser.getId() + "_" + openId + "_" + System.currentTimeMillis();
        
        // 将sessionKey存入Redis
        String redisKey = RedisKeyConstant.getWxSessionKey(openId);
        redisUtil.set(redisKey, sessionKey, RedisKeyConstant.WX_SESSION_EXPIRE);
        
        // 组装返回结果
        WxLoginResultDTO resultDTO = new WxLoginResultDTO();
        resultDTO.setUserId(wxUser.getId());
        resultDTO.setToken(token);
        resultDTO.setNickName(wxUser.getNickName());
        resultDTO.setAvatarUrl(wxUser.getAvatarUrl());
        resultDTO.setPhone(wxUser.getPhone());
        resultDTO.setIsNewUser(isNewUser);
        
        return resultDTO;
    }
} 