package com.example.module.admin.annotation;

import java.lang.annotation.*;

/**
 * 系统日志操作注解
 */
@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface SysLogOperation {
    
    /**
     * 操作描述
     */
    String value() default "";
    
    /**
     * 是否记录参数
     */
    boolean logParams() default true;
    
    /**
     * 参数最大长度（防止参数过长影响性能）
     */
    int maxParamsLength() default 2000;
} 