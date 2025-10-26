package com.example.module.admin.controller;

import com.example.module.admin.annotation.SysLogOperation;
import com.example.module.admin.dto.LogQueryRequest;
import com.example.module.common.view.ViewResult;
import com.example.module.common.view.ViewPageResult;
import com.example.module.service.entity.SysLog;
import com.example.module.service.service.SysLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 系统日志管理Controller
 */
@Slf4j
@RestController
@RequestMapping("/api/admin/sys/log")
public class SysLogController {
    
    @Autowired
    private SysLogService sysLogService;
    
    /**
     * 分页查询系统日志
     */
    @PostMapping("/list")
    @SysLogOperation("查询系统日志")
    public ViewResult list(@RequestBody LogQueryRequest request) {
        try {
            request.startPage();
            List<SysLog> list = sysLogService.listByCondition(
                    request.getUsername(),
                    request.getOperation(),
                    request.getStartTime(),
                    request.getEndTime()
            );
            return ViewPageResult.getSuccessList(list);
        } catch (Exception e) {
            log.error("查询系统日志列表失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 根据ID查询系统日志
     */
    @GetMapping("/{id}")
    @SysLogOperation("查看系统日志详情")
    public ViewResult getById(@PathVariable Long id) {
        try {
            SysLog sysLog = sysLogService.getById(id);
            if (sysLog != null) {
                return ViewResult.getDefaultSuccessResult(sysLog);
            }
            return ViewResult.getDefaultERRORResult("日志不存在");
        } catch (Exception e) {
            log.error("查询系统日志失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 删除系统日志
     */
    @PostMapping("/delete/{id}")
    @SysLogOperation("删除系统日志")
    public ViewResult delete(@PathVariable Long id) {
        try {
            boolean result = sysLogService.deleteLog(id);
            if (result) {
                return ViewResult.getDefaultSuccessResult("删除成功");
            }
            return ViewResult.getDefaultERRORResult("删除失败");
        } catch (Exception e) {
            log.error("删除系统日志失败", e);
            return ViewResult.getDefaultERRORResult("删除失败：" + e.getMessage());
        }
    }
    
    /**
     * 清理过期日志
     */
    @PostMapping("/clean")
    @SysLogOperation("清理过期系统日志")
    public ViewResult cleanExpiredLogs(@RequestParam(defaultValue = "30") int days) {
        try {
            boolean result = sysLogService.cleanExpiredLogs(days);
            if (result) {
                return ViewResult.getDefaultSuccessResult("清理完成");
            }
            return ViewResult.getDefaultERRORResult("清理失败");
        } catch (Exception e) {
            log.error("清理过期日志失败", e);
            return ViewResult.getDefaultERRORResult("清理失败：" + e.getMessage());
        }
    }
} 