package com.example.module.admin.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * 管理员密码生成器
 * 用于生成BCrypt加密的密码
 */
public class AdminPasswordGenerator {

    /**
     * 生成BCrypt加密的密码
     *
     * @param rawPassword 原始密码
     * @return 加密后的密码
     */
    public static String encodePassword(String rawPassword) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        return encoder.encode(rawPassword);
    }

    /**
     * 验证密码
     *
     * @param rawPassword 原始密码
     * @param encodedPassword 加密密码
     * @return 是否匹配
     */
    public static boolean matches(String rawPassword, String encodedPassword) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        return encoder.matches(rawPassword, encodedPassword);
    }

    /**
     * 主方法
     * 生成加密密码，可以直接运行这个类
     */
    public static void main(String[] args) {
        // 要加密的原始密码
        String rawPassword = "123456";
        
        // 生成加密密码
        String encodedPassword = encodePassword(rawPassword);
        
        // 打印结果
        System.out.println("========== 管理员密码生成器 ==========");
        System.out.println("原始密码: " + rawPassword);
        System.out.println("加密密码: " + encodedPassword);
        System.out.println("验证结果: " + matches(rawPassword, encodedPassword));
        System.out.println("====================================");
        System.out.println();
        System.out.println("如何使用:");
        System.out.println("1. 复制加密密码");
        System.out.println("2. 执行以下SQL更新admin用户密码:");
        System.out.println("   UPDATE sys_admin SET password='" + encodedPassword + "' WHERE username='admin';");
    }
} 