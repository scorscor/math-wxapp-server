package com.example.module.admin.controller;

import com.example.module.admin.dto.JobLogQueryRequest;
import com.example.module.common.view.ViewResult;
import com.example.module.common.view.ViewPageResult;
import com.example.module.service.entity.SysJobLog;
import com.example.module.service.service.SysJobLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 定时任务日志Controller
 */
@Slf4j
@RestController
@RequestMapping("/api/admin/job/log")
public class SysJobLogController {
    
    @Autowired
    private SysJobLogService sysJobLogService;
    
    /**
     * 分页查询定时任务日志
     */
    @PostMapping("/list")
    public ViewResult list(@RequestBody JobLogQueryRequest request) {
        try {
            request.startPage();
            List<SysJobLog> list = sysJobLogService.listByCondition(
                    request.getJobId(),
                    request.getJobName(),
                    request.getStatus(),
                    request.getStartTime(),
                    request.getEndTime()
            );
            return ViewPageResult.getSuccessList(list);
        } catch (Exception e) {
            log.error("查询定时任务日志列表失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 根据ID查询定时任务日志
     */
    @GetMapping("/{id}")
    public ViewResult getById(@PathVariable Long id) {
        try {
            SysJobLog jobLog = sysJobLogService.getById(id);
            if (jobLog != null) {
                return ViewResult.getDefaultSuccessResult(jobLog);
            }
            return ViewResult.getDefaultERRORResult("日志不存在");
        } catch (Exception e) {
            log.error("查询定时任务日志失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 删除定时任务日志
     */
    @PostMapping("/delete/{id}")
    public ViewResult delete(@PathVariable Long id) {
        try {
            boolean result = sysJobLogService.deleteLog(id);
            if (result) {
                return ViewResult.getDefaultSuccessResult("删除成功");
            }
            return ViewResult.getDefaultERRORResult("删除失败");
        } catch (Exception e) {
            log.error("删除定时任务日志失败", e);
            return ViewResult.getDefaultERRORResult("删除失败：" + e.getMessage());
        }
    }
    
    /**
     * 根据任务ID删除所有相关日志
     */
    @PostMapping("/deleteByJobId/{jobId}")
    public ViewResult deleteByJobId(@PathVariable Long jobId) {
        try {
            boolean result = sysJobLogService.deleteByJobId(jobId);
            if (result) {
                return ViewResult.getDefaultSuccessResult("删除成功");
            }
            return ViewResult.getDefaultERRORResult("删除失败");
        } catch (Exception e) {
            log.error("根据任务ID删除日志失败", e);
            return ViewResult.getDefaultERRORResult("删除失败：" + e.getMessage());
        }
    }
    
    /**
     * 清理过期日志
     */
    @PostMapping("/clean")
    public ViewResult cleanExpiredLogs(@RequestParam(defaultValue = "30") int days) {
        try {
            boolean result = sysJobLogService.cleanExpiredLogs(days);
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