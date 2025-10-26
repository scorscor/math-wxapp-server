package com.example.module.wxapp.controller;

import com.example.module.common.service.QiniuService;
import com.example.module.common.view.ViewResult;
import com.example.module.service.entity.WxUser;
import com.example.module.service.service.WxUserService;
import com.example.module.wxapp.utils.WxUserContext;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.Base64;
import java.util.HashMap;
import java.util.Map;

/**
 * 微信用户控制器
 */
@Slf4j
@RestController
@RequestMapping("/api/wx/user")
public class WxUserController {

    @Autowired
    private WxUserService wxUserService;
    
    @Autowired
    private QiniuService qiniuService;
    
    /**
     * 获取当前用户信息
     */
    @GetMapping("/info")
    public ViewResult getUserInfo() {
        // 从上下文中获取用户ID
        Long userId = WxUserContext.getUserId();
        log.info("获取用户信息，用户ID: {}", userId);
        
        if (userId == null) {
            return ViewResult.getDefaultERRORResult("用户未登录");
        }
        
        // 根据用户ID查询用户信息
        WxUser wxUser = wxUserService.getById(userId);
        if (wxUser == null) {
            return ViewResult.getDefaultERRORResult("用户不存在");
        }
        
        // 敏感信息处理
        wxUser.setSessionKey(null);
        
        return ViewResult.getDefaultSuccessResult(wxUser);
    }
    
    /**
     * 更新用户信息
     */
    @PutMapping("/update")
    public ViewResult updateUserInfo(@RequestBody WxUser wxUser) {
        // 从上下文中获取用户ID
        Long userId = WxUserContext.getUserId();
        log.info("更新用户信息，用户ID: {}", userId);
        
        if (userId == null) {
            return ViewResult.getDefaultERRORResult("用户未登录");
        }
        
        // 设置用户ID
        wxUser.setId(userId);
        
        // 更新用户信息
        boolean result = wxUserService.updateById(wxUser);
        if (result) {
            // 获取最新的用户信息
            WxUser updatedUser = wxUserService.getById(userId);
            // 敏感信息处理
            updatedUser.setSessionKey(null);
            
            return ViewResult.getDefaultSuccessResult(updatedUser);
        } else {
            return ViewResult.getDefaultERRORResult("更新失败");
        }
    }
    
    /**
     * 上传用户头像
     */
    @PostMapping("/avatar")
    public ViewResult uploadAvatar(@RequestParam("file") MultipartFile file) {
        // 从上下文中获取用户ID
        Long userId = WxUserContext.getUserId();
        log.info("上传用户头像，用户ID: {}", userId);
        
        if (userId == null) {
            return ViewResult.getDefaultERRORResult("用户未登录");
        }
        
        try {
            // 上传头像到七牛云
            String avatarUrl = qiniuService.uploadFile(file);
            if (avatarUrl == null) {
                return ViewResult.getDefaultERRORResult("头像上传失败");
            }
            
            // 更新用户头像
            WxUser wxUser = new WxUser();
            wxUser.setId(userId);
            wxUser.setAvatarUrl(avatarUrl);
            
            boolean result = wxUserService.updateById(wxUser);
            if (result) {
                Map<String, String> data = new HashMap<>();
                data.put("avatarUrl", avatarUrl);
                return ViewResult.getDefaultSuccessResult(data);
            } else {
                return ViewResult.getDefaultERRORResult("头像更新失败");
            }
        } catch (Exception e) {
            log.error("头像上传异常", e);
            return ViewResult.getDefaultERRORResult("头像上传异常: " + e.getMessage());
        }
    }
    
    /**
     * 上传URL形式的头像
     */
    @PostMapping("/avatar/url")
    public ViewResult uploadAvatarByUrl(@RequestBody Map<String, String> params) {
        String avatarUrl = params.get("avatarUrl");
        if (avatarUrl == null || avatarUrl.isEmpty()) {
            return ViewResult.getDefaultERRORResult("头像URL不能为空");
        }
        
        // 从上下文中获取用户ID
        Long userId = WxUserContext.getUserId();
        log.info("上传URL头像，用户ID: {}, 原头像URL: {}", userId, avatarUrl);
        
        if (userId == null) {
            return ViewResult.getDefaultERRORResult("用户未登录");
        }
        
        try {
            // 从URL获取图片并上传到七牛云
            String newAvatarUrl = qiniuService.uploadFromUrl(avatarUrl);
            if (newAvatarUrl == null) {
                return ViewResult.getDefaultERRORResult("头像上传失败");
            }
            
            // 更新用户头像
            WxUser wxUser = new WxUser();
            wxUser.setId(userId);
            wxUser.setAvatarUrl(newAvatarUrl);
            
            boolean result = wxUserService.updateById(wxUser);
            if (result) {
                Map<String, String> data = new HashMap<>();
                data.put("avatarUrl", newAvatarUrl);
                return ViewResult.getDefaultSuccessResult(data);
            } else {
                return ViewResult.getDefaultERRORResult("头像更新失败");
            }
        } catch (Exception e) {
            log.error("头像上传异常", e);
            return ViewResult.getDefaultERRORResult("头像上传异常: " + e.getMessage());
        }
    }
    
    /**
     * 上传Base64格式的头像
     */
    @PostMapping("/avatar/base64")
    public ViewResult uploadAvatarBase64(@RequestBody Map<String, String> params) {
        String avatarData = params.get("avatarData");
        if (avatarData == null || avatarData.isEmpty()) {
            return ViewResult.getDefaultERRORResult("头像数据不能为空");
        }
        
        // 从上下文中获取用户ID
        Long userId = WxUserContext.getUserId();
        log.info("上传Base64头像，用户ID: {}", userId);
        
        if (userId == null) {
            return ViewResult.getDefaultERRORResult("用户未登录");
        }
        
        try {
            // 处理Base64数据
            if (avatarData.contains("base64,")) {
                avatarData = avatarData.substring(avatarData.indexOf("base64,") + 7);
            }
            
            // 解码Base64数据
            byte[] imageBytes = Base64.getDecoder().decode(avatarData);
            
            // 上传头像到七牛云
            String avatarUrl = qiniuService.uploadBytes(imageBytes, ".jpg");
            if (avatarUrl == null) {
                return ViewResult.getDefaultERRORResult("头像上传失败");
            }
            
            // 更新用户头像
            WxUser wxUser = new WxUser();
            wxUser.setId(userId);
            wxUser.setAvatarUrl(avatarUrl);
            
            boolean result = wxUserService.updateById(wxUser);
            if (result) {
                Map<String, String> data = new HashMap<>();
                data.put("avatarUrl", avatarUrl);
                return ViewResult.getDefaultSuccessResult(data);
            } else {
                return ViewResult.getDefaultERRORResult("头像更新失败");
            }
        } catch (Exception e) {
            log.error("头像上传异常", e);
            return ViewResult.getDefaultERRORResult("头像上传异常: " + e.getMessage());
        }
    }
} 