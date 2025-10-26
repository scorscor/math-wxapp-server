package com.example.module.admin.controller;

import com.example.module.admin.annotation.SysLogOperation;
import com.example.module.admin.dto.RoleCreateDTO;
import com.example.module.admin.dto.RoleUpdateDTO;
import com.example.module.admin.dto.AssignMenusDTO;
import com.example.module.admin.vo.RoleVO;
import com.example.module.common.view.ViewPageResult;
import com.example.module.common.view.ViewResult;
import com.example.module.service.entity.SysRole;
import com.example.module.service.entity.SysMenu;
import com.example.module.service.service.SysRoleService;
import com.example.module.service.service.SysMenuService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.example.module.service.dto.RoleQueryRequest;

import javax.validation.Valid;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 系统角色管理控制器
 */
@RestController
@RequestMapping("/api/admin/sys/role")
public class SysRoleController {

    @Autowired
    private SysRoleService sysRoleService;

    @Autowired
    private SysMenuService sysMenuService;

    /**
     * 分页查询角色列表
     */
    @PostMapping("/list")
    public ViewResult list(@RequestBody RoleQueryRequest request) {
        List<SysRole> roles = sysRoleService.listByRequest(request);
        return ViewPageResult.getSuccessList(roles);
    }

    /**
     * 查询所有角色列表（不分页）
     */
    @GetMapping("/all")
    public ViewResult listAll() {
        List<SysRole> roles = sysRoleService.list();
        return ViewResult.getDefaultSuccessResult(roles);
    }

    /**
     * 根据ID查询角色详情
     */
    @GetMapping("/{id}")
    public ViewResult getById(@PathVariable Long id) {
        SysRole role = sysRoleService.getById(id);
        if (role == null) {
            return ViewResult.getDefaultERRORResult("角色不存在");
        }
        
        RoleVO vo = new RoleVO();
        BeanUtils.copyProperties(role, vo);
        
        // 获取角色的菜单列表
        List<SysMenu> menus = sysRoleService.getMenus(role.getId());
        vo.setMenus(menus);
        vo.setMenuNames(menus.stream().map(SysMenu::getName).collect(Collectors.toList()));
        
        return ViewResult.getDefaultSuccessResult(vo);
    }

    /**
     * 新增角色
     */
    @PostMapping
    @SysLogOperation("新增角色")
    public ViewResult create(@Valid @RequestBody RoleCreateDTO dto) {
        // 检查角色编码是否已存在
        SysRole existing = sysRoleService.getByRoleCode(dto.getRoleCode());
        if (existing != null) {
            return ViewResult.getDefaultERRORResult("角色编码已存在");
        }
        
        SysRole role = new SysRole();
        BeanUtils.copyProperties(dto, role);
        role.setStatus(1); // 默认启用
        role.setCreateTime(new Date());
        role.setUpdateTime(new Date());
        
        boolean success = sysRoleService.save(role);
        if (success) {
            // 分配菜单权限
            if (dto.getMenuIds() != null && !dto.getMenuIds().isEmpty()) {
                sysRoleService.assignMenus(role.getId(), dto.getMenuIds());
            }
            return ViewResult.getDefaultSuccessResult("新增成功");
        } else {
            return ViewResult.getDefaultERRORResult("新增失败");
        }
    }

    /**
     * 更新角色
     */
    @PutMapping("/{id}")
    @SysLogOperation("更新角色")
    public ViewResult update(@PathVariable Long id, @Valid @RequestBody RoleUpdateDTO dto) {
        SysRole role = sysRoleService.getById(id);
        if (role == null) {
            return ViewResult.getDefaultERRORResult("角色不存在");
        }
        
        // 检查角色编码是否已被其他角色使用
        if (!role.getRoleCode().equals(dto.getRoleCode())) {
            SysRole existing = sysRoleService.getByRoleCode(dto.getRoleCode());
            if (existing != null) {
                return ViewResult.getDefaultERRORResult("角色编码已存在");
            }
        }
        
        BeanUtils.copyProperties(dto, role);
        role.setUpdateTime(new Date());
        
        boolean success = sysRoleService.update(role);
        if (success) {
            return ViewResult.getDefaultSuccessResult("更新成功");
        } else {
            return ViewResult.getDefaultERRORResult("更新失败");
        }
    }

    /**
     * 删除角色
     */
    @DeleteMapping("/{id}")
    @SysLogOperation("删除角色")
    public ViewResult delete(@PathVariable Long id) {
        SysRole role = sysRoleService.getById(id);
        if (role == null) {
            return ViewResult.getDefaultERRORResult("角色不存在");
        }
        
        boolean success = sysRoleService.delete(id);
        if (success) {
            return ViewResult.getDefaultSuccessResult("删除成功");
        } else {
            return ViewResult.getDefaultERRORResult("删除失败");
        }
    }

    /**
     * 获取角色的菜单权限
     */
    @GetMapping("/{id}/menus")
    public ViewResult getRoleMenus(@PathVariable Long id) {
        List<SysMenu> menus = sysRoleService.getMenus(id);
        return ViewResult.getDefaultSuccessResult(menus);
    }

    /**
     * 为角色分配菜单权限
     */
    @PostMapping("/{id}/menus")
    @SysLogOperation(value = "分配角色权限", logParams = true, maxParamsLength = 1000)
    public ViewResult assignMenus(@PathVariable Long id, @Valid @RequestBody AssignMenusDTO dto) {
        SysRole role = sysRoleService.getById(id);
        if (role == null) {
            return ViewResult.getDefaultERRORResult("角色不存在");
        }
        
        boolean success = sysRoleService.assignMenus(id, dto.getMenuIds());
        if (success) {
            return ViewResult.getDefaultSuccessResult("菜单权限分配成功");
        } else {
            return ViewResult.getDefaultERRORResult("菜单权限分配失败");
        }
    }
} 