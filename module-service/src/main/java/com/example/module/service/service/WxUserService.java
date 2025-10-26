package com.example.module.service.service;

import com.example.module.service.entity.WxUser;

/**
 * 微信用户服务接口
 */
public interface WxUserService {
    
    /**
     * 根据openId查询用户信息
     *
     * @param openId 微信openId
     * @return 用户信息
     */
    WxUser getByOpenId(String openId);
    
    /**
     * 根据用户ID查询用户信息
     *
     * @param id 用户ID
     * @return 用户信息
     */
    WxUser getById(Long id);
    
    /**
     * 保存微信用户信息
     * 如果用户不存在则新增，否则更新
     *
     * @param wxUser 用户信息
     * @return 用户信息
     */
    WxUser saveWxUser(WxUser wxUser);
    
    /**
     * 根据ID更新微信用户信息
     *
     * @param wxUser 用户信息
     * @return 是否更新成功
     */
    boolean updateById(WxUser wxUser);
} 