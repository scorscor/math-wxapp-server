package com.example.module.admin.controller;

import com.example.module.admin.dto.LoginDTO;
import com.example.module.admin.service.AdminLoginService;
import com.example.module.admin.vo.LoginVO;
import com.example.module.common.view.ViewResult;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;

/**
 * 登录控制器
 */
@RestController
@RequestMapping("/api/admin")
public class LoginController {

    @Autowired
    private AdminLoginService adminLoginService;

    /**
     * 管理员登录
     *
     * @param loginDTO 登录信息
     * @return 登录结果
     */
    @PostMapping("/login")
    public ViewResult login(@Valid @RequestBody LoginDTO loginDTO) {
        try {
            LoginVO loginVO = adminLoginService.login(loginDTO);
            return ViewResult.getDefaultSuccessResult(loginVO);
        } catch (RuntimeException e) {
            return ViewResult.getDefaultERRORResult(e.getMessage());
        }
    }

    /**
     * 管理员退出登录
     *
     * @param token 令牌
     * @return 退出结果
     */
    @PostMapping("/logout")
    public ViewResult logout(@RequestHeader(value = "Authorization", required = false) String token) {
        if (StringUtils.hasText(token) && token.startsWith("Bearer ")) {
            String actualToken = token.substring(7);
            adminLoginService.logout(actualToken);
        }
        return ViewResult.getDefaultSuccessResult(null);
    }
} 