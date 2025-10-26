package com.example.module.service.service.impl;

import com.example.module.service.entity.SysJob;
import com.example.module.service.mapper.SysJobMapper;
import com.example.module.service.service.SysJobService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务Service实现类
 */
@Slf4j
@Service
public class SysJobServiceImpl implements SysJobService {
    
    @Autowired
    private SysJobMapper sysJobMapper;
    
    @Override
    public SysJob getById(Long id) {
        return sysJobMapper.selectById(id);
    }
    
    @Override
    public SysJob getByJobName(String jobName) {
        return sysJobMapper.selectByJobName(jobName);
    }
    
    @Override
    public List<SysJob> getEnabledJobs() {
        return sysJobMapper.selectEnabledJobs();
    }
    
    @Override
    public List<SysJob> listByCondition(String jobName, String jobNameCn, Integer status) {
        return sysJobMapper.selectByCondition(jobName, jobNameCn, status);
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveJob(SysJob sysJob) {
        try {
            // 设置默认值
            if (sysJob.getJobTimeoutSec() == null) {
                sysJob.setJobTimeoutSec(600);
            }
            if (sysJob.getRemainTimeSec() == null) {
                sysJob.setRemainTimeSec(0);
            }
            if (sysJob.getLocked() == null) {
                sysJob.setLocked(0);
            }
            if (sysJob.getStatus() == null) {
                sysJob.setStatus(1);
            }
            if (sysJob.getCreateTime() == null) {
                sysJob.setCreateTime(LocalDateTime.now());
            }
            if (sysJob.getUpdateTime() == null) {
                sysJob.setUpdateTime(LocalDateTime.now());
            }
            
            return sysJobMapper.insert(sysJob) > 0;
        } catch (Exception e) {
            log.error("保存定时任务失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateJob(SysJob sysJob) {
        try {
            sysJob.setUpdateTime(LocalDateTime.now());
            return sysJobMapper.updateById(sysJob) > 0;
        } catch (Exception e) {
            log.error("更新定时任务失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteJob(Long id) {
        try {
            return sysJobMapper.deleteById(id) > 0;
        } catch (Exception e) {
            log.error("删除定时任务失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateStatus(Long id, Integer status) {
        try {
            return sysJobMapper.updateStatus(id, status) > 0;
        } catch (Exception e) {
            log.error("更新定时任务状态失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateLocked(Long id, Integer locked) {
        try {
            return sysJobMapper.updateLocked(id, locked) > 0;
        } catch (Exception e) {
            log.error("更新定时任务锁定状态失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateExecuteTime(Long id, LocalDateTime lastExecuteTime, LocalDateTime nextExecuteTime) {
        try {
            return sysJobMapper.updateExecuteTime(id, lastExecuteTime, nextExecuteTime) > 0;
        } catch (Exception e) {
            log.error("更新定时任务执行时间失败", e);
            throw e;
        }
    }
    
    @Override
    public boolean executeJobNow(Long id) {
        // 此方法将在定时任务管理器中实现
        log.info("立即执行任务：{}", id);
        return true;
    }
} 