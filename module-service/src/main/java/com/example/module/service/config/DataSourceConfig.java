package com.example.module.service.config;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.transaction.annotation.EnableTransactionManagement;

/**
 * 数据源配置
 */
@Configuration
@EnableTransactionManagement
@MapperScan("com.example.module.service.mapper")
public class DataSourceConfig {
    
    // 数据源已通过 application.yml 进行配置
    // 这里启用事务管理和 MyBatis Mapper 扫描
    
} 