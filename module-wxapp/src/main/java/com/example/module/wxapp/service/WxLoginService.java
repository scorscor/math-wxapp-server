package com.example.module.wxapp.service;

import com.example.module.wxapp.dto.WxLoginResultDTO;
import com.example.module.wxapp.vo.WxLoginVO;

/**
 * 微信登录服务接口
 */
public interface WxLoginService {
    
    /**
     * 微信小程序登录
     *
     * @param loginVO 登录参数
     * @return 登录结果
     */
    WxLoginResultDTO login(WxLoginVO loginVO);
} 