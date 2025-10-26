package com.example.module.service.mapper;

import com.example.module.service.entity.WxUser;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 微信用户数据访问层
 */
@Mapper
public interface WxUserMapper {
    
    /**
     * 根据openId查询用户信息
     *
     * @param openId 微信openId
     * @return 用户信息
     */
    WxUser selectByOpenId(@Param("openId") String openId);
    
    /**
     * 根据ID查询用户信息
     *
     * @param id 用户ID
     * @return 用户信息
     */
    WxUser selectById(@Param("id") Long id);
    
    /**
     * 插入微信用户信息
     *
     * @param wxUser 用户信息
     * @return 影响行数
     */
    int insert(WxUser wxUser);
    
    /**
     * 更新微信用户信息
     *
     * @param wxUser 用户信息
     * @return 影响行数
     */
    int update(WxUser wxUser);
} 