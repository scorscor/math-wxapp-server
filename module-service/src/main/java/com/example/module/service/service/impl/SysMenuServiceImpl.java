package com.example.module.service.service.impl;

import com.example.module.service.entity.SysMenu;
import com.example.module.service.entity.SysRoleMenu;
import com.example.module.service.mapper.SysMenuMapper;
import com.example.module.service.mapper.SysRoleMenuMapper;
import com.example.module.service.mapper.SysAdminRoleMapper;
import com.example.module.service.service.SysMenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 系统菜单服务实现类
 */
@Service
public class SysMenuServiceImpl implements SysMenuService {

    @Autowired
    private SysMenuMapper sysMenuMapper;

    @Autowired
    private SysRoleMenuMapper sysRoleMenuMapper;

    @Autowired
    private SysAdminRoleMapper sysAdminRoleMapper;

    @Override
    public SysMenu getById(Long id) {
        return sysMenuMapper.selectById(id);
    }

    @Override
    public List<SysMenu> list() {
        return sysMenuMapper.selectList();
    }

    @Override
    public List<SysMenu> getMenuTree() {
        List<SysMenu> allMenus = sysMenuMapper.selectList();
        return buildMenuTree(allMenus, 0L);
    }

    @Override
    public List<SysMenu> getByParentId(Long parentId) {
        return sysMenuMapper.selectByParentId(parentId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean save(SysMenu menu) {
        menu.setCreateTime(new Date());
        menu.setUpdateTime(new Date());
        return sysMenuMapper.insert(menu) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean update(SysMenu menu) {
        menu.setUpdateTime(new Date());
        return sysMenuMapper.update(menu) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean delete(Long id) {
        // 删除菜单关联的角色权限
        sysRoleMenuMapper.deleteByMenuId(id);
        // 删除菜单
        return sysMenuMapper.deleteById(id) > 0;
    }

    @Override
    public List<SysMenu> getUserMenus(Long adminId) {
        return sysMenuMapper.selectByAdminId(adminId);
    }

    @Override
    public List<SysMenu> getMenusByRoleIds(List<Long> roleIds) {
        if (roleIds == null || roleIds.isEmpty()) {
            return new ArrayList<>();
        }
        
        List<SysRoleMenu> roleMenus = sysRoleMenuMapper.selectByRoleIds(roleIds);
        List<Long> menuIds = roleMenus.stream()
                .map(SysRoleMenu::getMenuId)
                .distinct()
                .collect(Collectors.toList());
        
        if (menuIds.isEmpty()) {
            return new ArrayList<>();
        }
        
        return sysMenuMapper.selectByIds(menuIds);
    }

    @Override
    public List<String> getUserPerms(Long adminId) {
        List<SysMenu> menus = sysMenuMapper.selectByAdminId(adminId);
        return menus.stream()
                .filter(menu -> StringUtils.hasText(menu.getPerms()))
                .map(SysMenu::getPerms)
                .flatMap(perms -> Arrays.asList(perms.split(",")).stream())
                .map(String::trim)
                .filter(StringUtils::hasText)
                .distinct()
                .collect(Collectors.toList());
    }
    
    @Override
    public List<SysMenu> getAllMenusByType(Integer... types) {
        if (types == null || types.length == 0) {
            return list();
        }
        
        List<SysMenu> allMenus = list();
        List<Integer> typeList = Arrays.asList(types);
        
        return allMenus.stream()
                .filter(menu -> typeList.contains(menu.getType()))
                .collect(Collectors.toList());
    }

    /**
     * 构建菜单树
     *
     * @param menus 菜单列表
     * @param parentId 父菜单ID
     * @return 菜单树
     */
    private List<SysMenu> buildMenuTree(List<SysMenu> menus, Long parentId) {
        List<SysMenu> result = new ArrayList<>();
        
        for (SysMenu menu : menus) {
            if (parentId.equals(menu.getParentId())) {
                // 递归获取子菜单
                List<SysMenu> children = buildMenuTree(menus, menu.getId());
                // 如果有子菜单，设置到当前菜单的children属性
                if (!children.isEmpty()) {
                    menu.setChildren(children);
                }
                result.add(menu);
            }
        }
        
        // 按排序字段排序
        result.sort((a, b) -> {
            if (a.getOrderNum() == null) return 1;
            if (b.getOrderNum() == null) return -1;
            return a.getOrderNum().compareTo(b.getOrderNum());
        });
        
        return result;
    }

    @Override
    public List<SysMenu> getMenuTreeByTitle(String title) {
        List<SysMenu> allMenus;
        if (StringUtils.hasText(title)) {
            // 如果有查询条件，先查询所有匹配的菜单
            allMenus = sysMenuMapper.selectList();
            
            // 过滤包含指定title的菜单
            List<SysMenu> filteredMenus = allMenus.stream()
                .filter(menu -> {
                    String menuTitle = menu.getTitle();
                    return menuTitle != null && menuTitle.toLowerCase().contains(title.toLowerCase());
                })
                .collect(Collectors.toList());
            
            // 获取匹配菜单的所有父菜单ID
            Set<Long> parentIds = new HashSet<>();
            for (SysMenu menu : filteredMenus) {
                Long parentId = menu.getParentId();
                while (parentId != null && parentId != 0) {
                    parentIds.add(parentId);
                    // 查找父菜单的父ID
                    final Long currentParentId = parentId;
                    SysMenu parentMenu = allMenus.stream()
                        .filter(m -> m.getId().equals(currentParentId))
                        .findFirst()
                        .orElse(null);
                    parentId = parentMenu != null ? parentMenu.getParentId() : 0L;
                }
            }
            
            // 合并匹配的菜单和它们的父菜单
            Set<Long> menuIds = filteredMenus.stream().map(SysMenu::getId).collect(Collectors.toSet());
            List<SysMenu> result = allMenus.stream()
                .filter(menu -> menuIds.contains(menu.getId()) || parentIds.contains(menu.getId()))
                .collect(Collectors.toList());
            
            // 构建树结构
            return buildMenuTree(result, 0L);
        } else {
            // 如果没有查询条件，返回所有菜单树
            return getMenuTree();
        }
    }
} 