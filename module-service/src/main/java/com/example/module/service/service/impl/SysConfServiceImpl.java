package com.example.module.service.service.impl;

import com.example.module.service.entity.SysConf;
import com.example.module.service.mapper.SysConfMapper;
import com.example.module.service.service.SysConfService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 系统配置Service实现类
 */
@Slf4j
@Service
public class SysConfServiceImpl implements SysConfService {
    
    @Autowired
    private SysConfMapper sysConfMapper;
    
    @Override
    public SysConf getById(Integer id) {
        return sysConfMapper.selectById(id);
    }
    
    @Override
    public SysConf getByName(String name) {
        return sysConfMapper.selectByName(name);
    }
    
    @Override
    public List<SysConf> getAll() {
        return sysConfMapper.selectAll();
    }
    
    @Override
    public List<SysConf> listByCondition(String name, String cnName, String configType) {
        return sysConfMapper.selectByCondition(name, cnName, configType);
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveConf(SysConf sysConf) {
        try {
            // 设置默认值
            if (sysConf.getConfigType() == null || sysConf.getConfigType().isEmpty()) {
                sysConf.setConfigType("TEXT");
            }
            if (sysConf.getCreateTime() == null) {
                sysConf.setCreateTime(LocalDateTime.now());
            }
            
            return sysConfMapper.insert(sysConf) > 0;
        } catch (Exception e) {
            log.error("保存系统配置失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateConf(SysConf sysConf) {
        try {
            return sysConfMapper.updateById(sysConf) > 0;
        } catch (Exception e) {
            log.error("更新系统配置失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteConf(Integer id) {
        try {
            return sysConfMapper.deleteById(id) > 0;
        } catch (Exception e) {
            log.error("删除系统配置失败", e);
            throw e;
        }
    }
} 