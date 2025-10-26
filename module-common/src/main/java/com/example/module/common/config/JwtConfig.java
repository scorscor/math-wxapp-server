package com.example.module.common.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.PropertySource;
import org.springframework.context.support.PropertySourcesPlaceholderConfigurer;

/**
 * JWT配置类
 * 加载JWT相关属性
 */
@Configuration
@PropertySource("classpath:jwt.properties")
public class JwtConfig {
    
    @Value("${jwt.secret}")
    private String secret;
    
    @Value("${jwt.expiration}")
    private Long expiration;
    
    /**
     * 确保属性占位符能被解析
     */
    @Bean
    public static PropertySourcesPlaceholderConfigurer propertySourcesPlaceholderConfigurer() {
        return new PropertySourcesPlaceholderConfigurer();
    }
    
    /**
     * 获取JWT密钥
     */
    public String getSecret() {
        return secret;
    }
    
    /**
     * 获取JWT过期时间
     */
    public Long getExpiration() {
        return expiration;
    }
} 