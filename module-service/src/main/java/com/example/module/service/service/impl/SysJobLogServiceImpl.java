package com.example.module.service.service.impl;

import com.example.module.service.entity.SysJobLog;
import com.example.module.service.mapper.SysJobLogMapper;
import com.example.module.service.service.SysJobLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 定时任务日志Service实现类
 */
@Slf4j
@Service
public class SysJobLogServiceImpl implements SysJobLogService {
    
    @Autowired
    private SysJobLogMapper sysJobLogMapper;
    
    @Override
    public SysJobLog getById(Long id) {
        return sysJobLogMapper.selectById(id);
    }
    
    @Override
    public List<SysJobLog> listByCondition(Long jobId, String jobName, Integer status, 
                                           LocalDateTime startTime, LocalDateTime endTime) {
        return sysJobLogMapper.selectByCondition(jobId, jobName, status, startTime, endTime);
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveLog(SysJobLog sysJobLog) {
        try {
            if (sysJobLog.getCreateTime() == null) {
                sysJobLog.setCreateTime(LocalDateTime.now());
            }
            return sysJobLogMapper.insert(sysJobLog) > 0;
        } catch (Exception e) {
            log.error("保存定时任务日志失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteLog(Long id) {
        try {
            return sysJobLogMapper.deleteById(id) > 0;
        } catch (Exception e) {
            log.error("删除定时任务日志失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteByJobId(Long jobId) {
        try {
            return sysJobLogMapper.deleteByJobId(jobId) > 0;
        } catch (Exception e) {
            log.error("根据任务ID删除定时任务日志失败", e);
            throw e;
        }
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean cleanExpiredLogs(int days) {
        try {
            LocalDateTime expireTime = LocalDateTime.now().minusDays(days);
            int count = sysJobLogMapper.deleteExpiredLogs(expireTime);
            log.info("清理{}天前的定时任务日志，删除{}条记录", days, count);
            return count >= 0;
        } catch (Exception e) {
            log.error("清理过期定时任务日志失败", e);
            throw e;
        }
    }
} 