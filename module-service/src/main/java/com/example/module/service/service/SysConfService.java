package com.example.module.service.service;

import com.example.module.service.entity.SysConf;

import java.util.List;

/**
 * 系统配置Service接口
 */
public interface SysConfService {
    
    /**
     * 根据ID查询
     */
    SysConf getById(Integer id);
    
    /**
     * 根据配置名称查询
     */
    SysConf getByName(String name);
    
    /**
     * 查询所有配置
     */
    List<SysConf> getAll();
    
    /**
     * 条件查询配置列表
     */
    List<SysConf> listByCondition(String name, String cnName, String configType);
    
    /**
     * 保存配置
     */
    boolean saveConf(SysConf sysConf);
    
    /**
     * 更新配置
     */
    boolean updateConf(SysConf sysConf);
    
    /**
     * 删除配置
     */
    boolean deleteConf(Integer id);
} 