package com.example.module.admin.controller;

import com.example.module.admin.dto.AdminCreateDTO;
import com.example.module.admin.dto.AdminUpdateDTO;
import com.example.module.admin.dto.AssignRolesDTO;
import com.example.module.admin.vo.AdminVO;
import com.example.module.common.view.ViewPageResult;
import com.example.module.common.view.ViewResult;
import com.example.module.service.entity.SysAdmin;
import com.example.module.service.entity.SysRole;
import com.example.module.service.service.SysAdminService;
import com.example.module.service.service.SysRoleService;
import com.example.module.service.dto.AdminQueryRequest;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;
import java.util.Date;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

/**
 * 系统管理员管理控制器
 */
@RestController
@RequestMapping("/api/admin/sys/admin")
public class SysAdminController {

    @Autowired
    private SysAdminService sysAdminService;

    @Autowired
    private SysRoleService sysRoleService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    /**
     * 分页查询管理员列表
     */
    @PostMapping("/list")
    public ViewResult list(@RequestBody AdminQueryRequest request) {
        List<SysAdmin> admins = sysAdminService.listByRequest(request);
        return ViewPageResult.getSuccessList(admins);
    }

    /**
     * 查询所有管理员列表（不分页）
     */
    @GetMapping("/all")
    public ViewResult listAll() {
        List<SysAdmin> admins = sysAdminService.list();
        return ViewResult.getDefaultSuccessResult(admins);
    }

    /**
     * 根据ID查询管理员详情
     */
    @GetMapping("/{id}")
    public ViewResult getById(@PathVariable Long id) {
        SysAdmin admin = sysAdminService.getById(id);
        if (admin == null) {
            return ViewResult.getDefaultERRORResult("管理员不存在");
        }
        
        AdminVO vo = new AdminVO();
        BeanUtils.copyProperties(admin, vo);
        
        // 获取管理员的角色列表
        List<SysRole> roles = sysAdminService.getRoles(admin.getId());
        vo.setRoles(roles);
        vo.setRoleNames(roles.stream().map(SysRole::getRoleName).collect(Collectors.toList()));
        
        return ViewResult.getDefaultSuccessResult(vo);
    }

    /**
     * 新增管理员
     */
    @PostMapping
    public ViewResult create(@Valid @RequestBody AdminCreateDTO dto) {
        // 检查用户名是否已存在
        SysAdmin existing = sysAdminService.getByUsername(dto.getUsername());
        if (existing != null) {
            return ViewResult.getDefaultERRORResult("用户名已存在");
        }
        
        SysAdmin admin = new SysAdmin();
        BeanUtils.copyProperties(dto, admin);
        
        // 生成盐值和加密密码
        String salt = UUID.randomUUID().toString().replace("-", "");
        String encodedPassword = passwordEncoder.encode(dto.getPassword() + salt);
        
        admin.setSalt(salt);
        admin.setPassword(encodedPassword);
        admin.setStatus(1); // 默认启用
        admin.setCreateTime(new Date());
        admin.setUpdateTime(new Date());
        
        boolean success = sysAdminService.save(admin);
        if (success) {
            // 分配角色
            if (dto.getRoleIds() != null && !dto.getRoleIds().isEmpty()) {
                sysAdminService.assignRoles(admin.getId(), dto.getRoleIds());
            }
            return ViewResult.getDefaultSuccessResult("新增成功");
        } else {
            return ViewResult.getDefaultERRORResult("新增失败");
        }
    }

    /**
     * 更新管理员
     */
    @PutMapping("/{id}")
    public ViewResult update(@PathVariable Long id, @Valid @RequestBody AdminUpdateDTO dto) {
        SysAdmin admin = sysAdminService.getById(id);
        if (admin == null) {
            return ViewResult.getDefaultERRORResult("管理员不存在");
        }
        
        // 检查用户名是否已被其他用户使用
        if (!admin.getUsername().equals(dto.getUsername())) {
            SysAdmin existing = sysAdminService.getByUsername(dto.getUsername());
            if (existing != null) {
                return ViewResult.getDefaultERRORResult("用户名已存在");
            }
        }
        
        BeanUtils.copyProperties(dto, admin);
        admin.setUpdateTime(new Date());
        
        boolean success = sysAdminService.update(admin);
        if (success) {
            return ViewResult.getDefaultSuccessResult("更新成功");
        } else {
            return ViewResult.getDefaultERRORResult("更新失败");
        }
    }

    /**
     * 删除管理员
     */
    @DeleteMapping("/{id}")
    public ViewResult delete(@PathVariable Long id) {
        boolean success = sysAdminService.delete(id);
        if (success) {
            return ViewResult.getDefaultSuccessResult("删除成功");
        } else {
            return ViewResult.getDefaultERRORResult("删除失败");
        }
    }

    /**
     * 获取管理员的角色权限
     */
    @GetMapping("/{id}/roles")
    public ViewResult getAdminRoles(@PathVariable Long id) {
        List<SysRole> roles = sysAdminService.getRoles(id);
        return ViewResult.getDefaultSuccessResult(roles);
    }

    /**
     * 为管理员分配角色
     */
    @PostMapping("/{id}/roles")
    public ViewResult assignRoles(@PathVariable Long id, @Valid @RequestBody AssignRolesDTO dto) {
        SysAdmin admin = sysAdminService.getById(id);
        if (admin == null) {
            return ViewResult.getDefaultERRORResult("管理员不存在");
        }
        
        boolean success = sysAdminService.assignRoles(id, dto.getRoleIds());
        if (success) {
            return ViewResult.getDefaultSuccessResult("角色分配成功");
        } else {
            return ViewResult.getDefaultERRORResult("角色分配失败");
        }
    }

    /**
     * 修改管理员状态
     */
    @PutMapping("/{id}/status")
    public ViewResult changeStatus(@PathVariable Long id, @RequestParam Integer status) {
        boolean success = sysAdminService.changeStatus(id, status);
        if (success) {
            return ViewResult.getDefaultSuccessResult("状态修改成功");
        } else {
            return ViewResult.getDefaultERRORResult("状态修改失败");
        }
    }

    /**
     * 重置管理员密码
     */
    @PutMapping("/{id}/password")
    public ViewResult resetPassword(@PathVariable Long id, @RequestParam String newPassword) {
        boolean success = sysAdminService.changePassword(id, newPassword);
        if (success) {
            return ViewResult.getDefaultSuccessResult("密码重置成功");
        } else {
            return ViewResult.getDefaultERRORResult("密码重置失败");
        }
    }
} 