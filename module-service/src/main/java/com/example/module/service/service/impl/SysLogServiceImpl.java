package com.example.module.service.service.impl;

import com.example.module.service.entity.SysLog;
import com.example.module.service.mapper.SysLogMapper;
import com.example.module.service.service.SysLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 系统日志Service实现类
 */
@Slf4j
@Service
public class SysLogServiceImpl implements SysLogService {
    
    @Autowired
    private SysLogMapper sysLogMapper;
    
    @Override
    public SysLog getById(Long id) {
        try {
            return sysLogMapper.selectById(id);
        } catch (Exception e) {
            log.error("查询系统日志失败", e);
            return null;
        }
    }
    
    @Override
    public List<SysLog> listByCondition(String username, String operation, 
                                       LocalDateTime startTime, LocalDateTime endTime) {
        try {
            return sysLogMapper.listByCondition(username, operation, startTime, endTime);
        } catch (Exception e) {
            log.error("查询系统日志列表失败", e);
            return null;
        }
    }
    
    @Override
    public boolean saveLog(SysLog sysLog) {
        try {
            if (sysLog.getCreateTime() == null) {
                sysLog.setCreateTime(LocalDateTime.now());
            }
            return sysLogMapper.insert(sysLog) > 0;
        } catch (Exception e) {
            log.error("保存系统日志失败", e);
            return false;
        }
    }
    
    @Override
    @Async
    public void saveLogAsync(SysLog sysLog) {
        try {
            if (sysLog.getCreateTime() == null) {
                sysLog.setCreateTime(LocalDateTime.now());
            }
            sysLogMapper.insert(sysLog);
        } catch (Exception e) {
            log.error("异步保存系统日志失败", e);
        }
    }
    
    @Override
    public boolean deleteLog(Long id) {
        try {
            return sysLogMapper.deleteById(id) > 0;
        } catch (Exception e) {
            log.error("删除系统日志失败", e);
            return false;
        }
    }
    
    @Override
    public boolean cleanExpiredLogs(int days) {
        try {
            LocalDateTime beforeTime = LocalDateTime.now().minusDays(days);
            int count = sysLogMapper.cleanExpiredLogs(beforeTime);
            log.info("清理过期日志完成，共删除{}条记录", count);
            return true;
        } catch (Exception e) {
            log.error("清理过期日志失败", e);
            return false;
        }
    }
    
    @Override
    public int cleanExpiredLogs(LocalDateTime beforeTime) {
        try {
            int count = sysLogMapper.cleanExpiredLogs(beforeTime);
            log.info("清理{}之前的过期日志完成，共删除{}条记录", beforeTime, count);
            return count;
        } catch (Exception e) {
            log.error("清理过期日志失败", e);
            return 0;
        }
    }
} 