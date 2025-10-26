package com.example.module.server.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;

/**
 * 全局 Spring Security 配置
 * 优先级设置为100，高于默认配置，低于其他特定模块配置
 */
@Configuration
@EnableWebSecurity
@Order(100)
public class SecurityConfig extends WebSecurityConfigurerAdapter {

    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http.authorizeRequests()
                // 允许访问 Druid 监控页面
                .antMatchers("/druid/**").permitAll()
                // 允许微信相关接口
                .antMatchers("/api/wx/**").permitAll()
                // 允许管理后台登录接口
                .antMatchers("/api/admin/login").permitAll()
                // 允许静态资源
                .antMatchers("/static/**").permitAll()
                // 其他请求需要认证
                .anyRequest().authenticated()
                .and()
                // 禁用 CSRF 保护
                .csrf().disable()
                // 允许跨域
                .cors();
    }
} 