package com.example.module.admin.test;

import org.junit.Test;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * BCrypt密码生成器
 * 用于生成加密后的密码，不会执行实际数据库更新
 */
public class BCryptPasswordGenerator {

    /**
     * 生成BCrypt加密的密码
     */
    @Test
    public void generatePassword() {
        // 原始密码
        String rawPassword = "123456";
        
        // 使用BCryptPasswordEncoder加密密码
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String encodedPassword = encoder.encode(rawPassword);
        
        // 打印加密前后的密码
        System.out.println("原始密码: " + rawPassword);
        System.out.println("加密密码: " + encodedPassword);
        
        // 验证密码
        boolean matches = encoder.matches(rawPassword, encodedPassword);
        System.out.println("验证结果: " + (matches ? "成功" : "失败"));
        
        // 提示如何使用
        System.out.println("\n=== 如何使用 ===");
        System.out.println("将加密后的密码复制到数据库中对应admin用户的password字段即可");
        System.out.println("例如执行SQL: UPDATE sys_admin SET password='" + encodedPassword + "' WHERE username='admin'");
    }
} 