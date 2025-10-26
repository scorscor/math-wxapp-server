package com.example.module.server.config;

import com.alibaba.druid.support.http.StatViewServlet;
import com.alibaba.druid.support.http.WebStatFilter;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Druid 监控配置
 */
@Configuration
public class DruidConfig {

    /**
     * 配置 Druid 监控界面
     */
    @Bean
    public ServletRegistrationBean<StatViewServlet> statViewServlet() {
        ServletRegistrationBean<StatViewServlet> bean = new ServletRegistrationBean<>(new StatViewServlet(), "/druid/*");
        // 设置控制台管理用户
        bean.addInitParameter("loginUsername", "admin");
        bean.addInitParameter("loginPassword", "admin");
        // 允许访问的IP，默认所有IP访问
        bean.addInitParameter("allow", "");
        // 禁止访问的IP
        // bean.addInitParameter("deny", "192.168.1.100");
        // 是否能够重置数据
        bean.addInitParameter("resetEnable", "false");
        return bean;
    }

    /**
     * 配置 Druid 监控过滤器
     */
    @Bean
    public FilterRegistrationBean<WebStatFilter> webStatFilter() {
        FilterRegistrationBean<WebStatFilter> bean = new FilterRegistrationBean<>();
        bean.setFilter(new WebStatFilter());
        // 添加过滤规则
        bean.addUrlPatterns("/*");
        // 忽略过滤格式
        bean.addInitParameter("exclusions", "*.js,*.gif,*.jpg,*.png,*.css,*.ico,/druid/*");
        // 配置监控统计中的 session 统计功能
        bean.addInitParameter("sessionStatEnable", "true");
        // 配置 sessionStatMaxCount
        bean.addInitParameter("sessionStatMaxCount", "1000");
        // 配置 principalSessionName
        bean.addInitParameter("principalSessionName", "user");
        // 配置 principalCookieName
        bean.addInitParameter("principalCookieName", "user");
        // 配置 profileEnable
        bean.addInitParameter("profileEnable", "true");
        return bean;
    }
} 