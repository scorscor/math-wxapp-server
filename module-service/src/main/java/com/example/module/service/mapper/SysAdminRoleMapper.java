package com.example.module.service.mapper;

import com.example.module.service.entity.SysAdminRole;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 管理员与角色关系Mapper接口
 */
@Mapper
public interface SysAdminRoleMapper {

    /**
     * 根据管理员ID查询角色关系
     *
     * @param adminId 管理员ID
     * @return 角色关系列表
     */
    List<SysAdminRole> selectByAdminId(@Param("adminId") Long adminId);

    /**
     * 根据角色ID查询管理员关系
     *
     * @param roleId 角色ID
     * @return 管理员关系列表
     */
    List<SysAdminRole> selectByRoleId(@Param("roleId") Long roleId);

    /**
     * 插入管理员角色关系
     *
     * @param adminRole 管理员角色关系
     * @return 影响行数
     */
    int insert(SysAdminRole adminRole);

    /**
     * 批量插入管理员角色关系
     *
     * @param adminRoles 管理员角色关系列表
     * @return 影响行数
     */
    int insertBatch(@Param("list") List<SysAdminRole> adminRoles);

    /**
     * 根据管理员ID删除角色关系
     *
     * @param adminId 管理员ID
     * @return 影响行数
     */
    int deleteByAdminId(@Param("adminId") Long adminId);

    /**
     * 根据角色ID删除管理员关系
     *
     * @param roleId 角色ID
     * @return 影响行数
     */
    int deleteByRoleId(@Param("roleId") Long roleId);

    /**
     * 删除指定的管理员角色关系
     *
     * @param adminId 管理员ID
     * @param roleId 角色ID
     * @return 影响行数
     */
    int deleteByAdminIdAndRoleId(@Param("adminId") Long adminId, @Param("roleId") Long roleId);
} 