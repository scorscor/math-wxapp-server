package com.example.module.admin.security;

import com.example.module.service.entity.SysAdmin;
import com.example.module.service.entity.SysRole;
import com.example.module.service.service.SysAdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 管理员用户详情服务类
 */
@Service
public class AdminUserDetailsService implements UserDetailsService {
    
    @Autowired
    private SysAdminService sysAdminService;
    
    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        // 根据用户名查询管理员
        SysAdmin admin = sysAdminService.getByUsername(username);
        if (admin == null) {
            throw new UsernameNotFoundException("用户名不存在");
        }
        
        // 获取角色列表
        List<SysRole> roles = sysAdminService.getRoles(admin.getId());
        
        // 返回UserDetails
        return new AdminUserDetails(admin, roles);
    }
} 