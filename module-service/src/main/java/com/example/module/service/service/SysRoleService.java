package com.example.module.service.service;

import com.example.module.service.entity.SysRole;
import com.example.module.service.entity.SysMenu;
import com.example.module.service.dto.RoleQueryRequest;

import java.util.List;

/**
 * 系统角色服务接口
 */
public interface SysRoleService {

    /**
     * 根据ID查询角色
     *
     * @param id 角色ID
     * @return 角色信息
     */
    SysRole getById(Long id);

    /**
     * 根据角色编码查询角色
     *
     * @param roleCode 角色编码
     * @return 角色信息
     */
    SysRole getByRoleCode(String roleCode);

    /**
     * 查询角色列表
     *
     * @return 角色列表
     */
    List<SysRole> list();

    /**
     * 分页查询角色列表
     *
     * @param pageNum 页码
     * @param pageSize 页大小
     * @return 角色列表
     */
    List<SysRole> listByPage(int pageNum, int pageSize);

    /**
     * 新增角色
     *
     * @param role 角色信息
     * @return 是否成功
     */
    boolean save(SysRole role);

    /**
     * 更新角色
     *
     * @param role 角色信息
     * @return 是否成功
     */
    boolean update(SysRole role);

    /**
     * 删除角色
     *
     * @param id 角色ID
     * @return 是否成功
     */
    boolean delete(Long id);

    /**
     * 获取角色的菜单列表
     *
     * @param roleId 角色ID
     * @return 菜单列表
     */
    List<SysMenu> getMenus(Long roleId);

    /**
     * 为角色分配菜单
     *
     * @param roleId 角色ID
     * @param menuIds 菜单ID列表
     * @return 是否成功
     */
    boolean assignMenus(Long roleId, List<Long> menuIds);

    /**
     * 根据管理员ID获取角色列表
     *
     * @param adminId 管理员ID
     * @return 角色列表
     */
    List<SysRole> getByAdminId(Long adminId);

    /**
     * 分页查询角色列表（使用请求对象）
     *
     * @param request 查询请求
     * @return 角色列表
     */
    List<SysRole> listByRequest(RoleQueryRequest request);
} 