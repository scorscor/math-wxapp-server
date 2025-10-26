package com.example.module.wxapp.interceptor;

import com.alibaba.fastjson.JSON;
import com.example.module.common.view.ViewResult;
import com.example.module.wxapp.utils.TokenUtils;
import com.example.module.wxapp.utils.WxUserContext;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.List;

/**
 * 微信认证拦截器
 */
@Slf4j
@Component
public class WxAuthInterceptor implements HandlerInterceptor {

    /**
     * 不需要验证token的接口路径
     */
    private static final List<String> EXCLUDE_PATHS = Arrays.asList(
            "/api/wx/login",
            "/api/wx/test/hello"
    );

    @Autowired
    private TokenUtils tokenUtils;

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String requestURI = request.getRequestURI();
        log.debug("拦截请求: {}", requestURI);
        
        // 如果是不需要验证的路径，直接放行
        if (isExcludePath(requestURI)) {
            return true;
        }
        
        // 获取token
        String token = request.getHeader("Authorization");
        if (StringUtils.isBlank(token)) {
            // 尝试从请求参数中获取token
            token = request.getParameter("token");
        }
        
        // 如果token为空，返回未认证错误
        if (StringUtils.isBlank(token)) {
            responseError(response, "未登录或登录已过期");
            return false;
        }
        
        // 从token中解析openId和userId
        String openId = tokenUtils.getOpenIdFromToken(token);
        Long userId = tokenUtils.getUserIdFromToken(token);
        
        if (openId == null || userId == null) {
            responseError(response, "无效的登录凭证");
            return false;
        }
        
        // 验证token有效性
        boolean valid = tokenUtils.verifyToken(token, openId);
        if (!valid) {
            responseError(response, "登录已过期，请重新登录");
            return false;
        }
        
        // 将用户ID存入上下文
        WxUserContext.setUserId(userId);
        
        return true;
    }
    
    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) {
        // 请求结束后清除上下文
        WxUserContext.clear();
    }
    
    /**
     * 判断是否是排除的路径
     *
     * @param requestURI 请求路径
     * @return 是否排除
     */
    private boolean isExcludePath(String requestURI) {
        for (String path : EXCLUDE_PATHS) {
            if (requestURI.startsWith(path)) {
                return true;
            }
        }
        return false;
    }
    
    /**
     * 输出错误信息
     *
     * @param response 响应对象
     * @param message 错误信息
     */
    private void responseError(HttpServletResponse response, String message) throws IOException {
        response.setContentType("application/json;charset=UTF-8");
        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        
        ViewResult result = ViewResult.getDefaultERRORResult(message);
        
        PrintWriter writer = response.getWriter();
        writer.write(JSON.toJSONString(result));
        writer.flush();
    }
} 