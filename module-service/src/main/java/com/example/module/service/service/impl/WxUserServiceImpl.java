package com.example.module.service.service.impl;

import com.example.module.service.entity.WxUser;
import com.example.module.service.mapper.WxUserMapper;
import com.example.module.service.service.WxUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

/**
 * 微信用户服务实现类
 */
@Service
public class WxUserServiceImpl implements WxUserService {

    @Autowired
    private WxUserMapper wxUserMapper;

    @Override
    public WxUser getByOpenId(String openId) {
        return wxUserMapper.selectByOpenId(openId);
    }

    @Override
    public WxUser getById(Long id) {
        return wxUserMapper.selectById(id);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public WxUser saveWxUser(WxUser wxUser) {
        // 设置登录时间
        wxUser.setLastLoginTime(new Date());
        
        // 查询用户是否存在
        WxUser existUser = getByOpenId(wxUser.getOpenId());
        
        if (existUser == null) {
            // 新用户，执行插入
            wxUserMapper.insert(wxUser);
        } else {
            // 老用户，执行更新
            wxUser.setId(existUser.getId());
            wxUserMapper.update(wxUser);
        }
        
        return wxUser;
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateById(WxUser wxUser) {
        // 确保用户ID存在
        if (wxUser.getId() == null) {
            return false;
        }
        
        // 确保用户存在
        WxUser existUser = getById(wxUser.getId());
        if (existUser == null) {
            return false;
        }
        
        // 执行更新操作
        int rows = wxUserMapper.update(wxUser);
        return rows > 0;
    }
} 