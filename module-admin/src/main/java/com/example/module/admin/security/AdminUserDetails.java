package com.example.module.admin.security;

import com.example.module.service.entity.SysAdmin;
import com.example.module.service.entity.SysRole;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 管理员用户详情类
 */
public class AdminUserDetails implements UserDetails {
    
    private static final long serialVersionUID = 1L;
    
    private final SysAdmin admin;
    private final List<SysRole> roles;
    
    public AdminUserDetails(SysAdmin admin, List<SysRole> roles) {
        this.admin = admin;
        this.roles = roles;
    }
    
    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        // 将角色转换为GrantedAuthority
        return roles.stream()
                .map(role -> new SimpleGrantedAuthority(role.getRoleCode()))
                .collect(Collectors.toList());
    }
    
    @Override
    public String getPassword() {
        return admin.getPassword();
    }
    
    @Override
    public String getUsername() {
        return admin.getUsername();
    }
    
    @Override
    public boolean isAccountNonExpired() {
        return true;
    }
    
    @Override
    public boolean isAccountNonLocked() {
        return true;
    }
    
    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }
    
    @Override
    public boolean isEnabled() {
        return admin.getStatus() == 1;
    }
    
    /**
     * 获取管理员信息
     */
    public SysAdmin getAdmin() {
        return admin;
    }
    
    /**
     * 获取角色列表
     */
    public List<SysRole> getRoles() {
        return roles;
    }
} 