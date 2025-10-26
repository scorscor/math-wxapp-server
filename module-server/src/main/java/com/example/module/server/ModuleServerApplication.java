package com.example.module.server;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.EnableAspectJAutoProxy;
import org.springframework.scheduling.annotation.EnableAsync;

@SpringBootApplication
@ComponentScan(basePackages = {"com.example.module"})
@MapperScan("com.example.module.service.mapper")
@EnableAsync
@EnableAspectJAutoProxy
public class ModuleServerApplication {

    public static void main(String[] args) {
        SpringApplication.run(ModuleServerApplication.class, args);
    }

}
