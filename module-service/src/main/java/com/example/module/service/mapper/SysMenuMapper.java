package com.example.module.service.mapper;

import com.example.module.service.entity.SysMenu;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统菜单Mapper接口
 */
@Mapper
public interface SysMenuMapper {

    /**
     * 根据角色ID查询菜单列表
     *
     * @param roleId 角色ID
     * @return 菜单列表
     */
    List<SysMenu> selectByRoleId(@Param("roleId") Long roleId);

    /**
     * 根据管理员ID查询菜单列表
     *
     * @param adminId 管理员ID
     * @return 菜单列表
     */
    List<SysMenu> selectByAdminId(@Param("adminId") Long adminId);

    /**
     * 根据ID查询菜单
     *
     * @param id 菜单ID
     * @return 菜单信息
     */
    SysMenu selectById(@Param("id") Long id);

    /**
     * 根据ID列表查询菜单列表
     *
     * @param ids 菜单ID列表
     * @return 菜单列表
     */
    List<SysMenu> selectByIds(@Param("ids") List<Long> ids);

    /**
     * 根据父菜单ID查询子菜单列表
     *
     * @param parentId 父菜单ID
     * @return 子菜单列表
     */
    List<SysMenu> selectByParentId(@Param("parentId") Long parentId);

    /**
     * 查询菜单列表
     *
     * @return 菜单列表
     */
    List<SysMenu> selectList();

    /**
     * 插入菜单
     *
     * @param menu 菜单信息
     * @return 影响行数
     */
    int insert(SysMenu menu);

    /**
     * 更新菜单
     *
     * @param menu 菜单信息
     * @return 影响行数
     */
    int update(SysMenu menu);

    /**
     * 删除菜单
     *
     * @param id 菜单ID
     * @return 影响行数
     */
    int deleteById(@Param("id") Long id);
} 