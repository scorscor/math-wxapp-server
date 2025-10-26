package com.example.module.admin.service;

import com.example.module.admin.dto.LoginDTO;
import com.example.module.admin.vo.LoginVO;

/**
 * 管理员登录服务接口
 */
public interface AdminLoginService {

    /**
     * 管理员登录
     *
     * @param loginDTO 登录信息
     * @return 登录结果
     */
    LoginVO login(LoginDTO loginDTO);

    /**
     * 管理员退出登录
     *
     * @param token 令牌
     * @return 是否成功
     */
    boolean logout(String token);
} 