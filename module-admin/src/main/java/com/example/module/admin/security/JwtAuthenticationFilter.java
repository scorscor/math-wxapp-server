package com.example.module.admin.security;

import com.example.module.admin.util.JwtTokenUtil;
import com.example.module.common.constant.RedisKeyConstant;
import com.example.module.common.util.RedisUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.filter.OncePerRequestFilter;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * JWT认证过滤器
 */
@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {
    
    @Autowired
    private JwtTokenUtil jwtTokenUtil;
    
    @Autowired
    private AdminUserDetailsService userDetailsService;
    
    @Autowired
    private RedisUtil redisUtil;
    
    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain) throws ServletException, IOException {
        // 获取请求头中的Authorization
        String authHeader = request.getHeader("Authorization");
        
        // 判断是否有令牌
        if (StringUtils.hasText(authHeader) && authHeader.startsWith("Bearer ")) {
            // 获取令牌
            String token = authHeader.substring(7);
            
            // 判断令牌是否为空
            if (StringUtils.hasText(token)) {
                try {
                    // 从令牌中获取用户名
                    String username = jwtTokenUtil.getUsernameFromToken(token);
                    
                    // 判断用户名是否为空，以及是否已认证
                    if (StringUtils.hasText(username) && SecurityContextHolder.getContext().getAuthentication() == null) {
                        // 从Redis中获取令牌
                        String redisToken = (String) redisUtil.get(RedisKeyConstant.getAdminTokenKey(token));
                        
                        // 判断令牌是否存在于Redis中
                        if (StringUtils.hasText(redisToken) && redisToken.equals(token)) {
                            // 获取用户信息
                            UserDetails userDetails = userDetailsService.loadUserByUsername(username);
                            
                            // 验证令牌
                            if (jwtTokenUtil.validateToken(token, userDetails)) {
                                // 认证通过，设置上下文
                                UsernamePasswordAuthenticationToken authentication = new UsernamePasswordAuthenticationToken(
                                        userDetails, null, userDetails.getAuthorities());
                                authentication.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                                SecurityContextHolder.getContext().setAuthentication(authentication);
                            }
                        }
                    }
                } catch (Exception e) {
                    logger.error("JWT认证失败", e);
                }
            }
        }
        
        // 继续过滤器链
        chain.doFilter(request, response);
    }
} 