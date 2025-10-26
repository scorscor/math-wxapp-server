package com.example.module.admin.controller;

import com.example.module.common.service.QiniuService;
import com.example.module.common.view.ViewResult;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.HashMap;
import java.util.Map;

/**
 * 七牛云文件管理控制器
 */
@RestController
@RequestMapping("/api/admin/file")
@Slf4j
public class QiniuController {

    @Autowired
    private QiniuService qiniuService;

    /**
     * 上传文件到七牛云
     *
     * @param file 文件
     * @param type 文件类型（可选：image、video、file、all）
     * @return 上传结果
     */
    @PostMapping("/upload")
    public ViewResult upload(@RequestParam("file") MultipartFile file,
                           @RequestParam(value = "type", required = false, defaultValue = "all") String type) {
        if (file.isEmpty()) {
            return ViewResult.getDefaultERRORResult("上传文件不能为空");
        }

        try {
            // 验证文件类型
            if (!validateFileType(file, type)) {
                return ViewResult.getDefaultERRORResult("不支持的文件类型");
            }

            // 验证文件大小（默认最大50MB）
            long maxSize = 50 * 1024 * 1024; // 50MB
            if (file.getSize() > maxSize) {
                return ViewResult.getDefaultERRORResult("文件大小超过限制，最大支持50MB");
            }

            String fileUrl = qiniuService.uploadFile(file);
            if (fileUrl != null) {
                Map<String, Object> result = new HashMap<>();
                result.put("url", fileUrl);
                result.put("fileName", file.getOriginalFilename());
                result.put("fileSize", file.getSize());
                result.put("fileType", file.getContentType());
                
                log.info("文件上传成功: {} -> {}", file.getOriginalFilename(), fileUrl);
                return ViewResult.getDefaultSuccessResult(result);
            } else {
                return ViewResult.getDefaultERRORResult("文件上传失败");
            }
        } catch (Exception e) {
            log.error("文件上传异常: {}", file.getOriginalFilename(), e);
            return ViewResult.getDefaultERRORResult("文件上传异常: " + e.getMessage());
        }
    }

    /**
     * 删除七牛云上的文件
     *
     * @param fileUrl 文件URL
     * @return 删除结果
     */
    @DeleteMapping("/delete")
    public ViewResult delete(@RequestParam("fileUrl") String fileUrl) {
        try {
            boolean result = qiniuService.deleteFile(fileUrl);
            if (result) {
                log.info("文件删除成功: {}", fileUrl);
                return ViewResult.getDefaultSuccessResult("删除成功");
            } else {
                return ViewResult.getDefaultERRORResult("删除失败");
            }
        } catch (Exception e) {
            log.error("文件删除异常: {}", fileUrl, e);
            return ViewResult.getDefaultERRORResult("文件删除异常: " + e.getMessage());
        }
    }

    /**
     * 获取文件信息
     *
     * @param fileUrl 文件URL
     * @return 文件信息
     */
    @GetMapping("/info")
    public ViewResult getFileInfo(@RequestParam("fileUrl") String fileUrl) {
        try {
            Map<String, Object> fileInfo = new HashMap<>();
            fileInfo.put("url", fileUrl);
            fileInfo.put("fileName", getFileNameFromUrl(fileUrl));
            fileInfo.put("fileType", getFileTypeFromUrl(fileUrl));
            
            return ViewResult.getDefaultSuccessResult(fileInfo);
        } catch (Exception e) {
            log.error("获取文件信息异常: {}", fileUrl, e);
            return ViewResult.getDefaultERRORResult("获取文件信息失败");
        }
    }

    /**
     * 验证文件类型
     *
     * @param file 文件
     * @param type 允许的类型
     * @return 是否通过验证
     */
    private boolean validateFileType(MultipartFile file, String type) {
        if ("all".equals(type)) {
            return true;
        }

        String contentType = file.getContentType();
        if (contentType == null) {
            return false;
        }

        switch (type.toLowerCase()) {
            case "image":
                return contentType.startsWith("image/");
            case "video":
                return contentType.startsWith("video/");
            case "file":
                return contentType.equals("application/pdf") ||
                       contentType.equals("application/msword") ||
                       contentType.equals("application/vnd.openxmlformats-officedocument.wordprocessingml.document") ||
                       contentType.equals("application/vnd.ms-excel") ||
                       contentType.equals("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet") ||
                       contentType.equals("text/plain");
            default:
                return false;
        }
    }

    /**
     * 从URL获取文件名
     *
     * @param fileUrl 文件URL
     * @return 文件名
     */
    private String getFileNameFromUrl(String fileUrl) {
        if (fileUrl == null || fileUrl.isEmpty()) {
            return "unknown";
        }
        
        String[] parts = fileUrl.split("/");
        return parts[parts.length - 1];
    }

    /**
     * 从URL获取文件类型
     *
     * @param fileUrl 文件URL
     * @return 文件类型
     */
    private String getFileTypeFromUrl(String fileUrl) {
        String fileName = getFileNameFromUrl(fileUrl);
        int lastDotIndex = fileName.lastIndexOf(".");
        
        if (lastDotIndex > 0 && lastDotIndex < fileName.length() - 1) {
            return fileName.substring(lastDotIndex + 1).toLowerCase();
        }
        
        return "unknown";
    }
} 