package com.example.module.service.mapper;

import com.example.module.service.entity.SysConf;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统配置Mapper接口
 */
@Mapper
public interface SysConfMapper {
    
    /**
     * 根据ID查询
     */
    SysConf selectById(Integer id);
    
    /**
     * 根据配置名称查询
     */
    SysConf selectByName(String name);
    
    /**
     * 条件查询配置列表
     */
    List<SysConf> selectByCondition(@Param("name") String name,
                                    @Param("cnName") String cnName,
                                    @Param("configType") String configType);
    
    /**
     * 查询所有配置
     */
    List<SysConf> selectAll();
    
    /**
     * 插入配置
     */
    int insert(SysConf sysConf);
    
    /**
     * 更新配置
     */
    int updateById(SysConf sysConf);
    
    /**
     * 删除配置
     */
    int deleteById(Integer id);
} 