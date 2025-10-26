package com.example.module.admin.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Date;

/**
 * 管理员密码重置工具
 * 独立工具类，不依赖Spring框架，直接通过JDBC操作数据库
 */
public class AdminPasswordReset {

    // 数据库连接配置
    private static final String JDBC_DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String DB_URL = "jdbc:mysql://123.207.16.160:3307/wxshop?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai";
    private static final String USER = "root";
    private static final String PASS = "1qaz#EDC";

    /**
     * 生成BCrypt加密的密码
     */
    public static String encodePassword(String rawPassword) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        return encoder.encode(rawPassword);
    }

    /**
     * 查询管理员信息
     */
    public static boolean adminExists(Connection conn, String username) throws Exception {
        String sql = "SELECT id FROM sys_admin WHERE username = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, username);
            try (ResultSet rs = pstmt.executeQuery()) {
                return rs.next();
            }
        }
    }

    /**
     * 更新管理员密码
     */
    public static boolean updatePassword(Connection conn, String username, String encodedPassword) throws Exception {
        String sql = "UPDATE sys_admin SET password = ?, update_time = ? WHERE username = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, encodedPassword);
            pstmt.setTimestamp(2, new java.sql.Timestamp(new Date().getTime()));
            pstmt.setString(3, username);
            int rows = pstmt.executeUpdate();
            return rows > 0;
        }
    }

    /**
     * 主方法 - 重置管理员密码
     */
    public static void main(String[] args) {
        // 定义要重置的用户名和密码
        String username = "admin";
        String rawPassword = "123456";

        Connection conn = null;
        try {
            // 注册JDBC驱动
            Class.forName(JDBC_DRIVER);

            // 打开连接
            System.out.println("连接数据库...");
            conn = DriverManager.getConnection(DB_URL, USER, PASS);

            // 检查用户是否存在
            if (!adminExists(conn, username)) {
                System.out.println("错误: 用户 [" + username + "] 不存在！");
                return;
            }

            // 加密密码
            String encodedPassword = encodePassword(rawPassword);
            System.out.println("原始密码: " + rawPassword);
            System.out.println("加密密码: " + encodedPassword);

            // 更新密码
            boolean success = updatePassword(conn, username, encodedPassword);
            if (success) {
                System.out.println("成功: 用户 [" + username + "] 密码已重置为 [" + rawPassword + "]");
            } else {
                System.out.println("错误: 密码重置失败！");
            }

        } catch (Exception e) {
            System.out.println("错误: " + e.getMessage());
            e.printStackTrace();
        } finally {
            // 关闭连接
            try {
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
} 