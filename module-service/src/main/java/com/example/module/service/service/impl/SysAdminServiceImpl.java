package com.example.module.service.service.impl;

import com.example.module.service.entity.SysAdmin;
import com.example.module.service.entity.SysRole;
import com.example.module.service.entity.SysAdminRole;
import com.example.module.service.mapper.SysAdminMapper;
import com.example.module.service.mapper.SysRoleMapper;
import com.example.module.service.mapper.SysAdminRoleMapper;
import com.example.module.service.service.SysAdminService;
import com.example.module.service.dto.AdminQueryRequest;
import com.github.pagehelper.PageHelper;
import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

/**
 * 系统管理员服务实现类
 */
@Service
public class SysAdminServiceImpl implements SysAdminService {

    @Autowired
    private SysAdminMapper sysAdminMapper;

    @Autowired
    private SysRoleMapper sysRoleMapper;

    @Autowired
    private SysAdminRoleMapper sysAdminRoleMapper;

//    @Autowired
//    private PasswordEncoder passwordEncoder;

    @Override
    public SysAdmin getByUsername(String username) {
        return sysAdminMapper.selectByUsername(username);
    }

    @Override
    public SysAdmin getById(Long id) {
        return sysAdminMapper.selectById(id);
    }

    @Override
    public List<SysAdmin> list() {
        return sysAdminMapper.selectList();
    }

    @Override
    public List<SysAdmin> listByPage(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        return sysAdminMapper.selectList();
    }

    @Override
    public List<SysAdmin> listByRequest(AdminQueryRequest request) {
        // 启用分页
        request.startPage();
        
        // 调用mapper的条件查询方法
        return sysAdminMapper.selectByCondition(request);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean save(SysAdmin admin) {
        return sysAdminMapper.insert(admin) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean update(SysAdmin admin) {
        return sysAdminMapper.update(admin) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean delete(Long id) {
        // 先删除管理员角色关系
        sysAdminRoleMapper.deleteByAdminId(id);
        // 删除管理员
        return sysAdminMapper.deleteById(id) > 0;
    }

    @Override
    public List<SysRole> getRoles(Long adminId) {
        return sysRoleMapper.selectByAdminId(adminId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean assignRoles(Long adminId, List<Long> roleIds) {
        // 先删除管理员原有的角色关系
        sysAdminRoleMapper.deleteByAdminId(adminId);
        
        // 添加新的角色关系
        if (roleIds != null && !roleIds.isEmpty()) {
            List<SysAdminRole> adminRoles = roleIds.stream()
                    .map(roleId -> {
                        SysAdminRole adminRole = new SysAdminRole();
                        adminRole.setAdminId(adminId);
                        adminRole.setRoleId(roleId);
                        adminRole.setCreateTime(new Date());
                        return adminRole;
                    })
                    .collect(Collectors.toList());
            
            sysAdminRoleMapper.insertBatch(adminRoles);
        }
        
        return true;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean changePassword(Long adminId, String newPassword) {
        SysAdmin admin = sysAdminMapper.selectById(adminId);
        if (admin == null) {
            return false;
        }
        
        // 生成新的盐值
        String salt = UUID.randomUUID().toString().replace("-", "");
//        String encodedPassword = passwordEncoder.encode(newPassword + salt);
        String encodedPassword = newPassword;
        admin.setSalt(salt);
        admin.setPassword(encodedPassword);
        admin.setUpdateTime(new Date());
        
        return sysAdminMapper.update(admin) > 0;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean changeStatus(Long adminId, Integer status) {
        SysAdmin admin = sysAdminMapper.selectById(adminId);
        if (admin == null) {
            return false;
        }
        
        admin.setStatus(status);
        admin.setUpdateTime(new Date());
        
        return sysAdminMapper.update(admin) > 0;
    }
} 