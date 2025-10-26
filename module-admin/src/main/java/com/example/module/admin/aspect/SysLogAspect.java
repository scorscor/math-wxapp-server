package com.example.module.admin.aspect;

import com.example.module.admin.annotation.SysLogOperation;
import com.example.module.service.entity.SysLog;
import com.example.module.service.service.SysLogService;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

/**
 * 系统日志AOP切面
 */
@Slf4j
@Aspect
@Component
public class SysLogAspect {
    
    @Autowired
    private SysLogService sysLogService;
    
    @Autowired
    private ObjectMapper objectMapper;
    
    /**
     * 定义切点：admin/sys相关接口
     */
    @Pointcut("execution(* com.example.module.admin.controller.Sys*Controller.*(..))")
    public void sysControllerPointcut() {}
    
    /**
     * 定义切点：有SysLogOperation注解的方法
     */
    @Pointcut("@annotation(com.example.module.admin.annotation.SysLogOperation)")
    public void logOperationPointcut() {}
    
    /**
     * 环绕通知：记录系统操作日志
     */
    @Around("sysControllerPointcut() || logOperationPointcut()")
    public Object around(ProceedingJoinPoint joinPoint) throws Throwable {
        long startTime = System.currentTimeMillis();
        
        try {
            // 执行目标方法
            Object result = joinPoint.proceed();
            
            // 计算执行时间
            long endTime = System.currentTimeMillis();
            long executeTime = endTime - startTime;
            
            // 异步记录日志
            recordLog(joinPoint, executeTime, null);
            
            return result;
        } catch (Exception e) {
            // 计算执行时间
            long endTime = System.currentTimeMillis();
            long executeTime = endTime - startTime;
            
            // 记录异常日志
            recordLog(joinPoint, executeTime, e);
            
            throw e;
        }
    }
    
    /**
     * 记录操作日志
     */
    private void recordLog(ProceedingJoinPoint joinPoint, long executeTime, Exception exception) {
        try {
            // 获取方法签名
            MethodSignature signature = (MethodSignature) joinPoint.getSignature();
            String methodName = signature.getName();
            
            // 过滤查询相关操作，不记录日志
            if (isQueryOperation(methodName)) {
                return;
            }
            
            String fullMethodName = signature.getDeclaringTypeName() + "." + methodName;
            
            // 获取操作描述
            String operation = getOperation(signature, joinPoint);
            
            // 获取当前用户名
            String username = getCurrentUsername();
            
            // 获取IP地址
            String ip = getClientIp();
            
            // 获取参数
            String params = getParams(signature, joinPoint);
            
            // 如果有异常，在操作描述后添加"失败"
            if (exception != null) {
                operation = operation + " - 失败: " + exception.getMessage();
            }
            
            // 创建日志对象
            SysLog sysLog = new SysLog();
            sysLog.setUsername(username);
            sysLog.setOperation(operation);
            sysLog.setMethod(fullMethodName);
            sysLog.setParams(params);
            sysLog.setTime(executeTime);
            sysLog.setIp(ip);
            sysLog.setCreateTime(LocalDateTime.now());
            
            // 异步保存日志
            sysLogService.saveLogAsync(sysLog);
            
        } catch (Exception e) {
            log.error("记录系统日志失败", e);
        }
    }
    
    /**
     * 判断是否为查询操作
     */
    private boolean isQueryOperation(String methodName) {
        // 定义查询相关的方法名前缀和关键字
        String[] queryKeywords = {
            "list", "get", "find", "search", "query", "select", 
            "show", "view", "detail", "info", "count", "exists",
            "listAll", "getAll", "getById", "getByName", "getRoles",
            "getMenus", "getUserMenus", "getRoutes", "getRoleMenus"
        };
        
        String lowerMethodName = methodName.toLowerCase();
        for (String keyword : queryKeywords) {
            if (lowerMethodName.startsWith(keyword.toLowerCase()) || 
                lowerMethodName.contains(keyword.toLowerCase())) {
                return true;
            }
        }
        
        return false;
    }
    
    /**
     * 获取操作描述
     */
    private String getOperation(MethodSignature signature, ProceedingJoinPoint joinPoint) {
        SysLogOperation annotation = signature.getMethod().getAnnotation(SysLogOperation.class);
        if (annotation != null && !annotation.value().isEmpty()) {
            return annotation.value();
        }
        
        // 根据方法名和类名自动生成操作描述
        String className = signature.getDeclaringType().getSimpleName();
        String methodName = signature.getName();
        
        // 移除Controller后缀
        if (className.endsWith("Controller")) {
            className = className.substring(0, className.length() - 10);
        }
        
        // 生成操作描述
        Map<String, String> operationMap = new HashMap<>();
        operationMap.put("list", "查询");
        operationMap.put("getById", "查看详情");
        operationMap.put("save", "新增");
        operationMap.put("add", "新增");
        operationMap.put("create", "新增");
        operationMap.put("update", "修改");
        operationMap.put("edit", "修改");
        operationMap.put("delete", "删除");
        operationMap.put("remove", "删除");
        
        String operation = operationMap.getOrDefault(methodName, methodName);
        return operation + className.replace("Sys", "");
    }
    
    /**
     * 获取当前用户名
     */
    private String getCurrentUsername() {
        try {
            Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
            if (authentication != null && authentication.isAuthenticated()) {
                return authentication.getName();
            }
        } catch (Exception e) {
            log.warn("获取当前用户名失败", e);
        }
        return "anonymous";
    }
    
    /**
     * 获取客户端IP地址
     */
    private String getClientIp() {
        try {
            ServletRequestAttributes attributes = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
            if (attributes != null) {
                HttpServletRequest request = attributes.getRequest();
                String ip = request.getHeader("X-Forwarded-For");
                if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
                    ip = request.getHeader("Proxy-Client-IP");
                }
                if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
                    ip = request.getHeader("WL-Proxy-Client-IP");
                }
                if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
                    ip = request.getRemoteAddr();
                }
                // 如果是多级代理，取第一个IP
                if (ip != null && ip.contains(",")) {
                    ip = ip.substring(0, ip.indexOf(",")).trim();
                }
                return ip;
            }
        } catch (Exception e) {
            log.warn("获取客户端IP失败", e);
        }
        return "unknown";
    }
    
    /**
     * 获取方法参数
     */
    private String getParams(MethodSignature signature, ProceedingJoinPoint joinPoint) {
        try {
            SysLogOperation annotation = signature.getMethod().getAnnotation(SysLogOperation.class);
            if (annotation != null && !annotation.logParams()) {
                return "参数记录已禁用";
            }
            
            Object[] args = joinPoint.getArgs();
            if (args == null || args.length == 0) {
                return "";
            }
            
            // 过滤敏感参数
            Object[] filteredArgs = new Object[args.length];
            for (int i = 0; i < args.length; i++) {
                if (args[i] instanceof HttpServletRequest || 
                    args[i] instanceof javax.servlet.http.HttpServletResponse) {
                    filteredArgs[i] = "[Servlet对象]";
                } else {
                    filteredArgs[i] = args[i];
                }
            }
            
            String params = objectMapper.writeValueAsString(filteredArgs);
            
            // 限制参数长度
            int maxLength = annotation != null ? annotation.maxParamsLength() : 2000;
            if (params.length() > maxLength) {
                params = params.substring(0, maxLength) + "...[参数过长已截断]";
            }
            
            return params;
        } catch (Exception e) {
            log.warn("获取方法参数失败", e);
            return "参数获取失败";
        }
    }
} 