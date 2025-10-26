package com.example.module.wxapp.config;

import com.example.module.wxapp.interceptor.WxAuthInterceptor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * 微信模块WebMvc配置
 */
@Configuration
public class WxWebMvcConfig implements WebMvcConfigurer {

    @Autowired
    private WxAuthInterceptor wxAuthInterceptor;
    
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(wxAuthInterceptor)
                .addPathPatterns("/api/wx/**")  // 拦截所有微信相关接口
                .order(1);  // 设置拦截器优先级
    }
} 