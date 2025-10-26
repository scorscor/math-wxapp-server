package com.example.module.service.mapper;

import com.example.module.service.entity.SysAdmin;
import com.example.module.service.dto.AdminQueryRequest;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统管理员Mapper接口
 */
@Mapper
public interface SysAdminMapper {

    /**
     * 根据用户名查询管理员
     *
     * @param username 用户名
     * @return 管理员信息
     */
    SysAdmin selectByUsername(@Param("username") String username);

    /**
     * 根据ID查询管理员
     *
     * @param id 管理员ID
     * @return 管理员信息
     */
    SysAdmin selectById(@Param("id") Long id);

    /**
     * 查询管理员列表
     *
     * @return 管理员列表
     */
    List<SysAdmin> selectList();

    /**
     * 根据条件查询管理员列表
     *
     * @param request 查询条件
     * @return 管理员列表
     */
    List<SysAdmin> selectByCondition(@Param("request") AdminQueryRequest request);

    /**
     * 插入管理员
     *
     * @param admin 管理员信息
     * @return 影响行数
     */
    int insert(SysAdmin admin);

    /**
     * 更新管理员
     *
     * @param admin 管理员信息
     * @return 影响行数
     */
    int update(SysAdmin admin);

    /**
     * 删除管理员
     *
     * @param id 管理员ID
     * @return 影响行数
     */
    int deleteById(@Param("id") Long id);
} 