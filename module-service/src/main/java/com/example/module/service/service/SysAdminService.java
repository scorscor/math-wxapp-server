package com.example.module.service.service;

import com.example.module.service.entity.SysAdmin;
import com.example.module.service.entity.SysRole;
import com.example.module.service.dto.AdminQueryRequest;

import java.util.List;

/**
 * 系统管理员服务接口
 */
public interface SysAdminService {

    /**
     * 根据用户名查询管理员
     *
     * @param username 用户名
     * @return 管理员信息
     */
    SysAdmin getByUsername(String username);

    /**
     * 根据ID查询管理员
     *
     * @param id 管理员ID
     * @return 管理员信息
     */
    SysAdmin getById(Long id);

    /**
     * 查询管理员列表
     *
     * @return 管理员列表
     */
    List<SysAdmin> list();

    /**
     * 分页查询管理员列表
     *
     * @param pageNum 页码
     * @param pageSize 页大小
     * @return 管理员列表
     */
    List<SysAdmin> listByPage(int pageNum, int pageSize);

    /**
     * 根据查询条件分页查询管理员列表
     *
     * @param request 查询请求
     * @return 管理员列表
     */
    List<SysAdmin> listByRequest(AdminQueryRequest request);

    /**
     * 新增管理员
     *
     * @param admin 管理员信息
     * @return 是否成功
     */
    boolean save(SysAdmin admin);

    /**
     * 更新管理员
     *
     * @param admin 管理员信息
     * @return 是否成功
     */
    boolean update(SysAdmin admin);

    /**
     * 删除管理员
     *
     * @param id 管理员ID
     * @return 是否成功
     */
    boolean delete(Long id);

    /**
     * 获取管理员角色列表
     *
     * @param adminId 管理员ID
     * @return 角色列表
     */
    List<SysRole> getRoles(Long adminId);

    /**
     * 为管理员分配角色
     *
     * @param adminId 管理员ID
     * @param roleIds 角色ID列表
     * @return 是否成功
     */
    boolean assignRoles(Long adminId, List<Long> roleIds);

    /**
     * 修改管理员密码
     *
     * @param adminId 管理员ID
     * @param newPassword 新密码
     * @return 是否成功
     */
    boolean changePassword(Long adminId, String newPassword);

    /**
     * 修改管理员状态
     *
     * @param adminId 管理员ID
     * @param status 状态
     * @return 是否成功
     */
    boolean changeStatus(Long adminId, Integer status);
} 