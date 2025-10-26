package com.example.module.admin.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * 密码编码器工具类
 * 独立工具类，只负责生成加密密码，不连接数据库
 */
public class PasswordEncoder {

    /**
     * 生成BCrypt加密的密码
     */
    public static String encode(String rawPassword) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        return encoder.encode(rawPassword);
    }

    /**
     * 验证密码
     */
    public static boolean matches(String rawPassword, String encodedPassword) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        return encoder.matches(rawPassword, encodedPassword);
    }

    /**
     * 主方法 - 生成加密密码
     */
    public static void main(String[] args) {
        // 定义要加密的密码
        String rawPassword = "123456";

        // 加密密码
        String encodedPassword = encode(rawPassword);

        // 打印结果
        System.out.println("==================================================");
        System.out.println("原始密码: " + rawPassword);
        System.out.println("加密密码: " + encodedPassword);
        System.out.println("验证结果: " + matches(rawPassword, encodedPassword));
        System.out.println("==================================================");
        System.out.println("");
        System.out.println("使用方法:");
        System.out.println("方法1: 直接在数据库中执行以下SQL更新密码");
        System.out.println("   UPDATE sys_admin SET password='" + encodedPassword + "' WHERE username='admin';");
        System.out.println("");
        System.out.println("方法2: 复制加密密码到你的应用程序中使用");
    }
} 