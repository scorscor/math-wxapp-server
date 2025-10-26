package com.example.module.service.service.impl;

import com.example.module.service.entity.SysRole;
import com.example.module.service.entity.SysMenu;
import com.example.module.service.entity.SysRoleMenu;
import com.example.module.service.mapper.SysRoleMapper;
import com.example.module.service.mapper.SysMenuMapper;
import com.example.module.service.mapper.SysRoleMenuMapper;
import com.example.module.service.mapper.SysAdminRoleMapper;
import com.example.module.service.service.SysRoleService;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.example.module.service.dto.RoleQueryRequest;

import java.util.Date;
import java.util.List;
import java.util.Collections;
import java.util.stream.Collectors;

/**
 * 系统角色服务实现类
 */
@Service
public class SysRoleServiceImpl implements SysRoleService {

    @Autowired
    private SysRoleMapper sysRoleMapper;

    @Autowired
    private SysMenuMapper sysMenuMapper;

    @Autowired
    private SysRoleMenuMapper sysRoleMenuMapper;

    @Autowired
    private SysAdminRoleMapper sysAdminRoleMapper;

    @Override
    public SysRole getById(Long id) {
        return sysRoleMapper.selectById(id);
    }

    @Override
    public SysRole getByRoleCode(String roleCode) {
        return sysRoleMapper.selectByRoleCode(roleCode);
    }

    @Override
    public List<SysRole> list() {
        return sysRoleMapper.selectList();
    }

    @Override
    public List<SysRole> listByPage(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return sysRoleMapper.selectList();
    }

    @Override
    @Transactional
    public boolean save(SysRole role) {
        role.setCreateTime(new Date());
        role.setUpdateTime(new Date());
        return sysRoleMapper.insert(role) > 0;
    }

    @Override
    @Transactional
    public boolean update(SysRole role) {
        role.setUpdateTime(new Date());
        return sysRoleMapper.update(role) > 0;
    }

    @Override
    @Transactional
    public boolean delete(Long id) {
        // 删除角色关联的菜单
        sysRoleMenuMapper.deleteByRoleId(id);
        // 删除角色关联的用户
        sysAdminRoleMapper.deleteByRoleId(id);
        // 删除角色
        return sysRoleMapper.delete(id) > 0;
    }

    @Override
    public List<SysMenu> getMenus(Long roleId) {
        List<SysRoleMenu> roleMenus = sysRoleMenuMapper.selectByRoleId(roleId);
        List<Long> menuIds = roleMenus.stream()
                .map(SysRoleMenu::getMenuId)
                .collect(Collectors.toList());
        
        if (menuIds.isEmpty()) {
            return Collections.emptyList();
        }
        
        return sysMenuMapper.selectByIds(menuIds);
    }

    @Override
    @Transactional
    public boolean assignMenus(Long roleId, List<Long> menuIds) {
        // 先删除角色原有的菜单权限
        sysRoleMenuMapper.deleteByRoleId(roleId);
        
        // 添加新的菜单权限
        if (menuIds != null && !menuIds.isEmpty()) {
            List<SysRoleMenu> roleMenus = menuIds.stream()
                    .map(menuId -> {
                        SysRoleMenu roleMenu = new SysRoleMenu();
                        roleMenu.setRoleId(roleId);
                        roleMenu.setMenuId(menuId);
                        roleMenu.setCreateTime(new Date());
                        return roleMenu;
                    })
                    .collect(Collectors.toList());
            
            sysRoleMenuMapper.insertBatch(roleMenus);
        }
        
        return true;
    }

    @Override
    public List<SysRole> getByAdminId(Long adminId) {
        return sysRoleMapper.selectByAdminId(adminId);
    }

    @Override
    public List<SysRole> listByRequest(RoleQueryRequest request) {
        // 启用分页
        request.startPage();
        
        // 调用mapper的条件查询方法
        return sysRoleMapper.selectByCondition(request);
    }
} 