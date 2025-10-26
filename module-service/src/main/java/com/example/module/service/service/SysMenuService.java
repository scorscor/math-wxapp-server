package com.example.module.service.service;

import com.example.module.service.entity.SysMenu;

import java.util.List;

/**
 * 系统菜单服务接口
 */
public interface SysMenuService {

    /**
     * 根据ID查询菜单
     *
     * @param id 菜单ID
     * @return 菜单信息
     */
    SysMenu getById(Long id);

    /**
     * 查询所有菜单列表
     *
     * @return 菜单列表
     */
    List<SysMenu> list();

    /**
     * 查询菜单树结构
     *
     * @return 菜单树
     */
    List<SysMenu> getMenuTree();

    /**
     * 根据父菜单ID查询子菜单
     *
     * @param parentId 父菜单ID
     * @return 子菜单列表
     */
    List<SysMenu> getByParentId(Long parentId);

    /**
     * 新增菜单
     *
     * @param menu 菜单信息
     * @return 是否成功
     */
    boolean save(SysMenu menu);

    /**
     * 更新菜单
     *
     * @param menu 菜单信息
     * @return 是否成功
     */
    boolean update(SysMenu menu);

    /**
     * 删除菜单
     *
     * @param id 菜单ID
     * @return 是否成功
     */
    boolean delete(Long id);

    /**
     * 根据管理员ID获取用户菜单
     *
     * @param adminId 管理员ID
     * @return 菜单列表
     */
    List<SysMenu> getUserMenus(Long adminId);

    /**
     * 根据角色ID列表获取菜单
     *
     * @param roleIds 角色ID列表
     * @return 菜单列表
     */
    List<SysMenu> getMenusByRoleIds(List<Long> roleIds);

    /**
     * 根据管理员ID获取用户权限
     *
     * @param adminId 管理员ID
     * @return 权限列表
     */
    List<String> getUserPerms(Long adminId);

    /**
     * 获取指定类型的所有菜单
     *
     * @param types 菜单类型数组
     * @return 菜单列表
     */
    List<SysMenu> getAllMenusByType(Integer... types);

    /**
     * 根据title关键词查询菜单树结构
     *
     * @param title 菜单名称关键词
     * @return 菜单树
     */
    List<SysMenu> getMenuTreeByTitle(String title);
} 