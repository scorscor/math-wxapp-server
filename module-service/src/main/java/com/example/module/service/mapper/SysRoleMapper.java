package com.example.module.service.mapper;

import com.example.module.service.entity.SysRole;
import com.example.module.service.dto.RoleQueryRequest;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统角色Mapper接口
 */
@Mapper
public interface SysRoleMapper {

    /**
     * 根据管理员ID查询角色列表
     *
     * @param adminId 管理员ID
     * @return 角色列表
     */
    List<SysRole> selectByAdminId(@Param("adminId") Long adminId);

    /**
     * 根据ID查询角色
     *
     * @param id 角色ID
     * @return 角色信息
     */
    SysRole selectById(@Param("id") Long id);

    /**
     * 根据角色编码查询角色
     *
     * @param roleCode 角色编码
     * @return 角色信息
     */
    SysRole selectByRoleCode(@Param("roleCode") String roleCode);

    /**
     * 查询角色列表
     *
     * @return 角色列表
     */
    List<SysRole> selectList();

    /**
     * 插入角色
     *
     * @param role 角色信息
     * @return 影响行数
     */
    int insert(SysRole role);

    /**
     * 更新角色
     *
     * @param role 角色信息
     * @return 影响行数
     */
    int update(SysRole role);

    /**
     * 删除角色
     *
     * @param id 角色ID
     * @return 影响行数
     */
    int delete(@Param("id") Long id);

    /**
     * 根据ID删除角色
     *
     * @param id 角色ID
     * @return 影响行数
     */
    int deleteById(@Param("id") Long id);

    /**
     * 根据条件查询角色列表
     *
     * @param request 查询条件
     * @return 角色列表
     */
    List<SysRole> selectByCondition(@Param("request") RoleQueryRequest request);
} 