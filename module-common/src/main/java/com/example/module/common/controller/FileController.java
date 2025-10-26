package com.example.module.common.controller;

import com.example.module.common.service.QiniuService;
import com.example.module.common.view.ViewResult;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.HashMap;
import java.util.Map;

/**
 * 文件上传控制器
 * 已迁移到 module-admin 下的 QiniuController
 * 保留此文件作为备份，实际功能已不使用
 */
/*
@RestController
@RequestMapping("/api/file")
@Slf4j
public class FileController {

    @Autowired
    private QiniuService qiniuService;

    /**
     * 上传文件到七牛云
     *
     * @param file 文件
     * @return 上传结果
     */
/*
    @PostMapping("/upload")
    public ViewResult upload(@RequestParam("file") MultipartFile file) {
        if (file.isEmpty()) {
            return ViewResult.getDefaultERRORResult("上传文件不能为空");
        }

        try {
            String fileUrl = qiniuService.uploadFile(file);
            if (fileUrl != null) {
                Map<String, String> result = new HashMap<>();
                result.put("url", fileUrl);
                return ViewResult.getDefaultSuccessResult(result);
            } else {
                return ViewResult.getDefaultERRORResult("文件上传失败");
            }
        } catch (Exception e) {
            log.error("文件上传异常", e);
            return ViewResult.getDefaultERRORResult("文件上传异常: " + e.getMessage());
        }
    }

    /**
     * 删除七牛云上的文件
     *
     * @param fileUrl 文件URL
     * @return 删除结果
     */
/*
    @DeleteMapping("/delete")
    public ViewResult delete(@RequestParam("fileUrl") String fileUrl) {
        try {
            boolean result = qiniuService.deleteFile(fileUrl);
            if (result) {
                return ViewResult.getDefaultSuccessResult("删除成功");
            } else {
                return ViewResult.getDefaultERRORResult("删除失败");
            }
        } catch (Exception e) {
            log.error("文件删除异常", e);
            return ViewResult.getDefaultERRORResult("文件删除异常: " + e.getMessage());
        }
    }
} 
*/ 