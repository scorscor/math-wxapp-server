package com.example.module.admin.controller;

import com.example.module.admin.security.AdminUserDetails;
import com.example.module.common.view.ViewResult;
import com.example.module.service.entity.SysAdmin;
import com.example.module.service.entity.SysRole;
import com.example.module.service.entity.SysMenu;
import com.example.module.service.service.SysAdminService;
import com.example.module.service.service.SysMenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;
import java.util.Arrays;
import org.springframework.util.StringUtils;

/**
 * 管理员控制器
 */
@RestController
@RequestMapping("/api/admin")
public class AdminController {

    @Autowired
    private SysAdminService sysAdminService;

    @Autowired
    private SysMenuService sysMenuService;

    /**
     * 获取当前登录管理员信息、菜单和权限
     *
     * @return 管理员信息、菜单和权限
     */
    @RequestMapping("/info")
    public ViewResult getInfo() {
        // 获取当前认证信息
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        AdminUserDetails userDetails = (AdminUserDetails) authentication.getPrincipal();
        
        // 获取管理员信息
        SysAdmin admin = userDetails.getAdmin();
        List<SysRole> roles = userDetails.getRoles();
        
        // 构建结果，与前端期望的结构保持一致
        Map<String, Object> result = new HashMap<>();
        // 角色列表
        result.put("roles", roles.stream().map(SysRole::getRoleCode).collect(Collectors.toList()));
        // 介绍信息
        result.put("introduction", "I am a super administrator");
        // 头像
        result.put("avatar", admin.getAvatar() != null ? admin.getAvatar() : "https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif");
        // 姓名
        result.put("name", admin.getRealName() != null ? admin.getRealName() : "Super Admin");
        
        // 获取用户所有菜单
        List<SysMenu> allMenus = sysMenuService.getUserMenus(admin.getId());
        
        // 按照新的逻辑构建菜单权限数组
        List<String> menuPermissions = buildMenuPermissions(allMenus);
        result.put("menus", menuPermissions);
        
        // 提取按钮权限（type=2的菜单的perms字段）
        List<String> buttonPermissions = allMenus.stream()
                .filter(menu -> menu.getType() == 2 && menu.getPerms() != null && !menu.getPerms().isEmpty())
                .map(SysMenu::getPerms)
                .flatMap(perms -> Arrays.asList(perms.split(",")).stream())
                .map(String::trim)
                .filter(perm -> !perm.isEmpty())
                .distinct()
                .collect(Collectors.toList());
        result.put("permissions", buttonPermissions);
        
        return ViewResult.getDefaultSuccessResult(result);
    }
    
    /**
     * 获取所有路由配置
     *
     * @return 路由配置列表
     */
    @GetMapping("/routes")
    public ViewResult getRoutes() {
        // 获取所有菜单（只包括type为0和1的菜单，即目录和菜单）
        List<SysMenu> allMenus = sysMenuService.getAllMenusByType(0, 1);
        
        // 构建前端路由格式的菜单树
        List<Map<String, Object>> routes = buildFrontendRoutes(allMenus, 0L);
        
        return ViewResult.getDefaultSuccessResult(routes);
    }

    /**
     * 构建路由格式的菜单树
     *
     * @param menus 菜单列表
     * @param parentId 父菜单ID
     * @return 路由格式的菜单树
     */
    private List<Map<String, Object>> buildRoutes(List<SysMenu> menus, Long parentId) {
        return menus.stream()
                .filter(menu -> parentId.equals(menu.getParentId()))
                .sorted((a, b) -> {
                    Integer orderA = a.getOrderNum() != null ? a.getOrderNum() : 0;
                    Integer orderB = b.getOrderNum() != null ? b.getOrderNum() : 0;
                    return orderA.compareTo(orderB);
                })
                .map(menu -> {
                    Map<String, Object> route = new HashMap<>();
                    
                    // 直接使用数据库中的url值，不进行任何拼接
                    route.put("url", menu.getUrl());
                    route.put("name", menu.getName());
                    route.put("title", menu.getTitle());
                    route.put("order_num", menu.getOrderNum());
                    
                    // 递归获取子菜单
                    List<Map<String, Object>> children = buildRoutes(menus, menu.getId());
                    if (!children.isEmpty()) {
                        route.put("children", children);
                    }
                    
                    return route;
                })
                .collect(Collectors.toList());
    }

    /**
     * 构建前端路由格式的菜单树
     *
     * @param menus 菜单列表
     * @param parentId 父菜单ID
     * @return 前端路由格式的菜单树
     */
    private List<Map<String, Object>> buildFrontendRoutes(List<SysMenu> menus, Long parentId) {
        return menus.stream()
                .filter(menu -> parentId.equals(menu.getParentId()))
                .sorted((a, b) -> {
                    Integer orderA = a.getOrderNum() != null ? a.getOrderNum() : 0;
                    Integer orderB = b.getOrderNum() != null ? b.getOrderNum() : 0;
                    return orderA.compareTo(orderB);
                })
                .map(menu -> {
                    Map<String, Object> route = new HashMap<>();
                    
                    // 设置路径，使用url字段
                    route.put("path", menu.getUrl());
                    
                    // 设置名称，使用name字段（已经是根据URL处理过的）
                    route.put("name", menu.getName());
                    
                    // 设置元数据
                    Map<String, Object> meta = new HashMap<>();
                    // 使用title字段作为显示名称
                    meta.put("title", menu.getTitle());
                    meta.put("icon", menu.getIcon() != null ? menu.getIcon() : menu.getTitle().toLowerCase());
            
                    // 设置缓存
                    if (menu.getNoCache() != null) {
                        meta.put("noCache", menu.getNoCache());
            }
                    
                    // 设置固定标签
                    if (menu.getAffix() != null) {
                        meta.put("affix", menu.getAffix());
            }
            
                    route.put("meta", meta);
                    
                    // 递归获取子菜单
                    List<Map<String, Object>> children = buildFrontendRoutesChildren(menus, menu.getId(), menu.getUrl());
                    if (!children.isEmpty()) {
                        route.put("children", children);
                        
                        // 如果有子菜单，设置重定向到第一个子菜单
                        String firstChildPath = menu.getUrl() + "/" + children.get(0).get("path");
                        route.put("redirect", firstChildPath);
            }
                    
                    return route;
                })
                .collect(Collectors.toList());
    }

    /**
     * 构建前端路由子菜单
     *
     * @param menus 菜单列表
     * @param parentId 父菜单ID
     * @param parentPath 父菜单路径
     * @return 前端路由子菜单
     */
    private List<Map<String, Object>> buildFrontendRoutesChildren(List<SysMenu> menus, Long parentId, String parentPath) {
        return menus.stream()
                .filter(menu -> parentId.equals(menu.getParentId()))
                .sorted((a, b) -> {
                    Integer orderA = a.getOrderNum() != null ? a.getOrderNum() : 0;
                    Integer orderB = b.getOrderNum() != null ? b.getOrderNum() : 0;
                    return orderA.compareTo(orderB);
                })
                .map(menu -> {
                    Map<String, Object> route = new HashMap<>();
                    
                    // 设置路径，使用path字段（URL的最后一部分）
                    // 如果path为空，则从url中提取
                    String path = menu.getPath();
                    if (path == null || path.isEmpty()) {
                        // 从URL中提取路径
                        String url = menu.getUrl();
                        if (url != null && url.startsWith(parentPath + "/")) {
                            path = url.substring((parentPath + "/").length());
                } else {
                            path = url;
                        }
                    }
                    route.put("path", path);
                    
                    // 设置名称，使用name字段（已经是根据URL处理过的）
                    route.put("name", menu.getName());
                    
                    // 设置元数据
                    Map<String, Object> meta = new HashMap<>();
                    // 使用title字段作为显示名称
                    meta.put("title", menu.getTitle());
                    meta.put("icon", menu.getIcon() != null ? menu.getIcon() : menu.getTitle().toLowerCase());
                    
                    // 设置缓存
                    if (menu.getNoCache() != null) {
                        meta.put("noCache", menu.getNoCache());
                    }
                    
                    // 设置固定标签
                    if (menu.getAffix() != null) {
                        meta.put("affix", menu.getAffix());
                    }
                    
                    route.put("meta", meta);
                    
                    // 递归获取子菜单
                    List<Map<String, Object>> children = buildFrontendRoutesChildren(menus, menu.getId(), menu.getUrl());
                    if (!children.isEmpty()) {
                        route.put("children", children);
                    }
                    
                    return route;
                })
                .collect(Collectors.toList());
    }

    /**
     * 构建菜单权限数组
     * 逻辑：先筛选有权限的目录类型菜单，再根据目录筛选有权限的菜单类型菜单，只保留name
     *
     * @param allMenus 所有菜单列表
     * @return 菜单权限数组
     */
    private List<String> buildMenuPermissions(List<SysMenu> allMenus) {
        List<String> menuPermissions = new ArrayList<>();
        
        // 1. 先筛选有权限的目录类型菜单（type=0）
        List<SysMenu> directories = allMenus.stream()
                .filter(menu -> menu.getType() == 0)
                .collect(Collectors.toList());
        
        // 将目录的name添加到权限数组中
        for (SysMenu directory : directories) {
            if (directory.getName() != null && !directory.getName().isEmpty()) {
                menuPermissions.add(directory.getName());
            }
        }
        
        // 2. 根据有权限的目录，筛选对应的菜单类型菜单（type=1）
        Set<Long> directoryIds = directories.stream()
                .map(SysMenu::getId)
                .collect(Collectors.toSet());
        
        List<SysMenu> menus = allMenus.stream()
                .filter(menu -> menu.getType() == 1 && directoryIds.contains(menu.getParentId()))
                .collect(Collectors.toList());
        
        // 将菜单的name添加到权限数组中
        for (SysMenu menu : menus) {
            if (menu.getName() != null && !menu.getName().isEmpty()) {
                menuPermissions.add(menu.getName());
            }
        }
        
        return menuPermissions;
    }
} 