package com.example.module.service.mapper;

import com.example.module.service.entity.SysRoleMenu;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 角色与菜单关系Mapper接口
 */
@Mapper
public interface SysRoleMenuMapper {

    /**
     * 根据角色ID查询菜单关系
     *
     * @param roleId 角色ID
     * @return 菜单关系列表
     */
    List<SysRoleMenu> selectByRoleId(@Param("roleId") Long roleId);

    /**
     * 根据菜单ID查询角色关系
     *
     * @param menuId 菜单ID
     * @return 角色关系列表
     */
    List<SysRoleMenu> selectByMenuId(@Param("menuId") Long menuId);

    /**
     * 根据角色ID列表查询菜单关系
     *
     * @param roleIds 角色ID列表
     * @return 菜单关系列表
     */
    List<SysRoleMenu> selectByRoleIds(@Param("roleIds") List<Long> roleIds);

    /**
     * 插入角色菜单关系
     *
     * @param roleMenu 角色菜单关系
     * @return 影响行数
     */
    int insert(SysRoleMenu roleMenu);

    /**
     * 批量插入角色菜单关系
     *
     * @param roleMenus 角色菜单关系列表
     * @return 影响行数
     */
    int insertBatch(@Param("list") List<SysRoleMenu> roleMenus);

    /**
     * 根据角色ID删除菜单关系
     *
     * @param roleId 角色ID
     * @return 影响行数
     */
    int deleteByRoleId(@Param("roleId") Long roleId);

    /**
     * 根据菜单ID删除角色关系
     *
     * @param menuId 菜单ID
     * @return 影响行数
     */
    int deleteByMenuId(@Param("menuId") Long menuId);

    /**
     * 删除指定的角色菜单关系
     *
     * @param roleId 角色ID
     * @param menuId 菜单ID
     * @return 影响行数
     */
    int deleteByRoleIdAndMenuId(@Param("roleId") Long roleId, @Param("menuId") Long menuId);
} 