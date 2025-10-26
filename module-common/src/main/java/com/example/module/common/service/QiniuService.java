package com.example.module.common.service;

import com.qiniu.common.QiniuException;
import com.qiniu.http.Response;
import com.qiniu.storage.BucketManager;
import com.qiniu.storage.Configuration;
import com.qiniu.storage.Region;
import com.qiniu.storage.UploadManager;
import com.qiniu.util.Auth;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.UUID;

/**
 * 七牛云存储服务
 */
@Service
@Slf4j
public class QiniuService {

    @Value("${qiniu.accessKey}")
    private String accessKey;

    @Value("${qiniu.secretKey}")
    private String secretKey;

    @Value("${qiniu.bucket}")
    private String bucket;

    @Value("${qiniu.domain}")
    private String domain;

    /**
     * 上传文件到七牛云
     * @param file 文件
     * @return 文件访问URL
     */
    public String uploadFile(MultipartFile file) {
        // 构造一个带指定 Region 对象的配置类
        Configuration cfg = new Configuration(Region.autoRegion());
        UploadManager uploadManager = new UploadManager(cfg);

        try {
            // 生成上传凭证
            Auth auth = Auth.create(accessKey, secretKey);
            String upToken = auth.uploadToken(bucket);

            // 生成文件名
            String originalFilename = file.getOriginalFilename();
            String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
            String fileName = UUID.randomUUID().toString() + fileExtension;

            // 上传文件
            Response response = uploadManager.put(file.getBytes(), fileName, upToken);
            
            if (response.isOK()) {
                // 返回文件访问URL
                return domain + "/" + fileName;
            } else {
                log.error("上传失败: {}", response.error);
                return null;
            }
        } catch (QiniuException ex) {
            log.error("七牛云上传异常: {}", ex.response.toString());
            return null;
        } catch (IOException e) {
            log.error("文件处理异常: {}", e.getMessage());
            return null;
        }
    }

    /**
     * 删除七牛云上的文件
     * @param fileUrl 文件URL
     * @return 是否删除成功
     */
    public boolean deleteFile(String fileUrl) {
        // 从URL中提取文件名
        String fileName = fileUrl.substring(fileUrl.lastIndexOf("/") + 1);
        
        Configuration cfg = new Configuration(Region.autoRegion());
        Auth auth = Auth.create(accessKey, secretKey);
        BucketManager bucketManager = new BucketManager(auth, cfg);

        try {
            bucketManager.delete(bucket, fileName);
            return true;
        } catch (QiniuException ex) {
            log.error("删除文件失败: {}", ex.response.toString());
            return false;
        }
    }
    
    /**
     * 根据文件二进制数据上传到七牛云
     * 
     * @param fileBytes 文件二进制数据
     * @param fileExtension 文件扩展名，例如".jpg"
     * @return 文件访问URL
     */
    public String uploadBytes(byte[] fileBytes, String fileExtension) {
        // 构造一个带指定 Region 对象的配置类
        Configuration cfg = new Configuration(Region.autoRegion());
        UploadManager uploadManager = new UploadManager(cfg);

        try {
            // 生成上传凭证
            Auth auth = Auth.create(accessKey, secretKey);
            String upToken = auth.uploadToken(bucket);

            // 生成文件名
            String fileName = UUID.randomUUID().toString() + fileExtension;

            // 上传文件
            Response response = uploadManager.put(fileBytes, fileName, upToken);
            
            if (response.isOK()) {
                // 返回文件访问URL
                return domain + "/" + fileName;
            } else {
                log.error("上传失败: {}", response.error);
                return null;
            }
        } catch (QiniuException ex) {
            log.error("七牛云上传异常: {}", ex.response.toString());
            return null;
        }
    }
    
    /**
     * 从URL获取图片并上传到七牛云
     * 
     * @param imageUrl 图片URL
     * @return 七牛云文件访问URL
     */
    public String uploadFromUrl(String imageUrl) {
        // 构造一个带指定 Region 对象的配置类
        Configuration cfg = new Configuration(Region.autoRegion());
        UploadManager uploadManager = new UploadManager(cfg);
        
        HttpURLConnection connection = null;
        InputStream inputStream = null;
        
        try {
            // 创建URL连接
            URL url = new URL(imageUrl);
            connection = (HttpURLConnection) url.openConnection();
            // 设置请求方式
            connection.setRequestMethod("GET");
            // 设置连接超时时间
            connection.setConnectTimeout(5000);
            // 设置读取超时时间
            connection.setReadTimeout(5000);
            // 设置User-Agent，某些服务器需要这个头信息
            connection.setRequestProperty("User-Agent", "Mozilla/5.0");
            
            // 获取输入流
            inputStream = connection.getInputStream();
            
            // 读取所有字节 (Java 8 兼容方式)
            ByteArrayOutputStream buffer = new ByteArrayOutputStream();
            int nRead;
            byte[] data = new byte[16384]; // 16KB buffer
            
            while ((nRead = inputStream.read(data, 0, data.length)) != -1) {
                buffer.write(data, 0, nRead);
            }
            
            buffer.flush();
            byte[] imageBytes = buffer.toByteArray();
            
            // 确定文件扩展名
            String fileExtension = ".jpg"; // 默认为jpg
            String contentType = connection.getContentType();
            if (contentType != null) {
                if (contentType.contains("png")) {
                    fileExtension = ".png";
                } else if (contentType.contains("gif")) {
                    fileExtension = ".gif";
                } else if (contentType.contains("jpeg") || contentType.contains("jpg")) {
                    fileExtension = ".jpg";
                } else if (contentType.contains("webp")) {
                    fileExtension = ".webp";
                }
            }
            
            // 生成上传凭证
            Auth auth = Auth.create(accessKey, secretKey);
            String upToken = auth.uploadToken(bucket);
            
            // 生成文件名
            String fileName = UUID.randomUUID().toString() + fileExtension;
            
            // 上传文件
            Response response = uploadManager.put(imageBytes, fileName, upToken);
            
            if (response.isOK()) {
                // 返回文件访问URL
                return domain + "/" + fileName;
            } else {
                log.error("上传失败: {}", response.error);
                return null;
            }
        } catch (Exception e) {
            log.error("从URL获取图片并上传失败: {}", e.getMessage());
            return null;
        } finally {
            // 关闭资源
            try {
                if (inputStream != null) {
                    inputStream.close();
                }
                if (connection != null) {
                    connection.disconnect();
                }
            } catch (IOException e) {
                log.error("关闭资源失败: {}", e.getMessage());
            }
        }
    }
} 