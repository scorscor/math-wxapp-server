package com.example.module.admin.test;

import com.example.module.service.entity.SysAdmin;
import com.example.module.service.service.SysAdminService;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.test.context.junit4.SpringRunner;

import java.util.Date;

/**
 * 管理员密码重置测试类
 */
@RunWith(SpringRunner.class)
@SpringBootTest
public class PasswordResetTest {

    @Autowired
    private SysAdminService sysAdminService;

    /**
     * 重置admin用户密码为123456
     */
    @Test
    public void resetAdminPassword() {
        // 定义要重置的用户名
        String username = "admin";
        // 原始密码
        String rawPassword = "123456";
        
        // 查询admin用户
        SysAdmin admin = sysAdminService.getByUsername(username);
        if (admin == null) {
            System.out.println("用户 [" + username + "] 不存在！");
            return;
        }
        
        // 使用BCryptPasswordEncoder加密密码
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String encodedPassword = encoder.encode(rawPassword);
        
        // 打印加密前后的密码
        System.out.println("用户名: " + username);
        System.out.println("原始密码: " + rawPassword);
        System.out.println("加密密码: " + encodedPassword);
        
        // 更新用户密码
        admin.setPassword(encodedPassword);
        admin.setUpdateTime(new Date());
        
        // 保存到数据库
        boolean result = sysAdminService.update(admin);
        
        if (result) {
            System.out.println("密码重置成功！");
            
            // 验证新密码
            SysAdmin updatedAdmin = sysAdminService.getByUsername(username);
            boolean matches = encoder.matches(rawPassword, updatedAdmin.getPassword());
            System.out.println("密码验证结果: " + (matches ? "成功" : "失败"));
        } else {
            System.out.println("密码重置失败！");
        }
    }
} 