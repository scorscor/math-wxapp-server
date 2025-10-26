package com.example.module.admin.service.impl;

import com.example.module.admin.dto.LoginDTO;
import com.example.module.admin.security.AdminUserDetails;
import com.example.module.admin.service.AdminLoginService;
import com.example.module.admin.util.JwtTokenUtil;
import com.example.module.admin.vo.LoginVO;
import com.example.module.common.constant.RedisKeyConstant;
import com.example.module.common.util.RedisUtil;
import com.example.module.service.entity.SysAdmin;
import com.example.module.service.entity.SysRole;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

/**
 * 管理员登录服务实现类
 */
@Service
public class AdminLoginServiceImpl implements AdminLoginService {

    @Autowired
    @Qualifier("adminAuthenticationManager")
    private AuthenticationManager authenticationManager;

    @Autowired
    private JwtTokenUtil jwtTokenUtil;

    @Autowired
    private RedisUtil redisUtil;

    @Override
    public LoginVO login(LoginDTO loginDTO) {
        try {
            // 创建认证令牌
            UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(
                    loginDTO.getUsername(), loginDTO.getPassword());

            // 认证
            Authentication authentication = authenticationManager.authenticate(authenticationToken);

            // 设置认证信息
            SecurityContextHolder.getContext().setAuthentication(authentication);

            // 获取用户详情
            AdminUserDetails userDetails = (AdminUserDetails) authentication.getPrincipal();
            SysAdmin admin = userDetails.getAdmin();
            List<SysRole> roles = userDetails.getRoles();

            // 生成JWT令牌
            String token = jwtTokenUtil.generateToken(userDetails);

            // 将令牌存入Redis
            redisUtil.set(RedisKeyConstant.getAdminTokenKey(token), token, RedisKeyConstant.ADMIN_TOKEN_EXPIRE);

            // 创建登录结果
            LoginVO loginVO = new LoginVO();
            loginVO.setUserId(admin.getId());
            loginVO.setUsername(admin.getUsername());
            loginVO.setRealName(admin.getRealName());
            loginVO.setAvatar(admin.getAvatar());
            loginVO.setRoles(roles.stream().map(SysRole::getRoleCode).collect(Collectors.toList()));
            loginVO.setToken(token);
            loginVO.setExpires(RedisKeyConstant.ADMIN_TOKEN_EXPIRE);

            return loginVO;
        } catch (AuthenticationException e) {
            throw new RuntimeException("用户名或密码错误");
        }
    }

    @Override
    public boolean logout(String token) {
        // 删除Redis中的令牌
        return redisUtil.del(RedisKeyConstant.getAdminTokenKey(token));
    }
} 