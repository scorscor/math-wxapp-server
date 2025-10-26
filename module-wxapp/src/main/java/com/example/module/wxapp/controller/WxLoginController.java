package com.example.module.wxapp.controller;

import com.example.module.common.view.ViewResult;
import com.example.module.wxapp.dto.WxLoginResultDTO;
import com.example.module.wxapp.service.WxLoginService;
import com.example.module.wxapp.vo.WxLoginVO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 微信登录控制器
 */
@Slf4j
@RestController
@RequestMapping("/api/wx")
public class WxLoginController {

    @Autowired
    private WxLoginService wxLoginService;
    
    /**
     * 微信小程序登录接口
     *
     * @param loginVO 登录参数
     * @return 登录结果
     */
    @PostMapping("/login")
    public ViewResult login(@RequestBody WxLoginVO loginVO) {
        try {
            WxLoginResultDTO resultDTO = wxLoginService.login(loginVO);
            return ViewResult.getDefaultSuccessResult(resultDTO);
        } catch (IllegalArgumentException e) {
            log.error("微信登录参数错误", e);
            return ViewResult.getDefaultERRORResult(e.getMessage());
        } catch (Exception e) {
            log.error("微信登录异常", e);
            return ViewResult.getDefaultERRORResult("登录失败，请稍后重试");
        }
    }
} 