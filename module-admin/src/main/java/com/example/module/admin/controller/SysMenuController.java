package com.example.module.admin.controller;

import com.example.module.admin.dto.MenuCreateDTO;
import com.example.module.admin.dto.MenuUpdateDTO;
import com.example.module.admin.dto.MenuQueryDTO;
import com.example.module.admin.vo.MenuVO;
import com.example.module.common.view.ViewPageResult;
import com.example.module.common.view.ViewResult;
import com.example.module.service.entity.SysMenu;
import com.example.module.service.service.SysMenuService;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 系统菜单管理控制器
 */
@RestController
@RequestMapping("/api/admin/sys/menu")
public class SysMenuController {

    @Autowired
    private SysMenuService sysMenuService;

    /**
     * 获取菜单树结构
     */
    @GetMapping("/tree")
    public ViewResult getMenuTree(MenuQueryDTO queryDTO) {
        List<SysMenu> menuTree;
        
        // 根据查询条件获取菜单树
        if (queryDTO != null && StringUtils.hasText(queryDTO.getTitle())) {
            menuTree = sysMenuService.getMenuTreeByTitle(queryDTO.getTitle());
        } else {
            menuTree = sysMenuService.getMenuTree();
        }
        
        // 转换为前端需要的格式
        List<MenuVO> menuVOs = convertToMenuVOs(menuTree);
        
        return ViewPageResult.getDefaultSuccessResult(menuVOs);
    }
    
    /**
     * 递归转换菜单树
     */
    private List<MenuVO> convertToMenuVOs(List<SysMenu> menus) {
        if (menus == null || menus.isEmpty()) {
            return new ArrayList<>();
        }
        
        return menus.stream().map(menu -> {
            MenuVO vo = new MenuVO();
            BeanUtils.copyProperties(menu, vo);
            
            // 递归处理子菜单
            if (menu.getChildren() != null && !menu.getChildren().isEmpty()) {
                vo.setChildren(convertToMenuVOs(menu.getChildren()));
            }
            
            return vo;
        }).collect(Collectors.toList());
    }

    /**
     * 获取菜单列表
     */
    @GetMapping("/list")
    public ViewResult list() {
        List<SysMenu> menus = sysMenuService.list();
        
        // 转换为VO对象
        List<MenuVO> menuVOs = menus.stream().map(menu -> {
            MenuVO vo = new MenuVO();
            BeanUtils.copyProperties(menu, vo);
            return vo;
        }).collect(Collectors.toList());
        
        return ViewResult.getDefaultSuccessResult(menuVOs);
    }

    /**
     * 根据ID查询菜单详情
     */
    @GetMapping("/{id}")
    public ViewResult getById(@PathVariable Long id) {
        SysMenu menu = sysMenuService.getById(id);
        if (menu == null) {
            return ViewResult.getDefaultERRORResult("菜单不存在");
        }
        
        MenuVO vo = new MenuVO();
        BeanUtils.copyProperties(menu, vo);
        
        return ViewResult.getDefaultSuccessResult(vo);
    }

    /**
     * 新增菜单
     */
    @PostMapping
    public ViewResult create(@Valid @RequestBody MenuCreateDTO dto) {
        SysMenu menu = new SysMenu();
        BeanUtils.copyProperties(dto, menu);
        menu.setStatus(1); // 默认启用
        menu.setCreateTime(new Date());
        menu.setUpdateTime(new Date());
        
        boolean success = sysMenuService.save(menu);
        if (success) {
            return ViewResult.getDefaultSuccessResult("新增成功");
        } else {
            return ViewResult.getDefaultERRORResult("新增失败");
        }
    }

    /**
     * 更新菜单
     */
    @PutMapping("/{id}")
    public ViewResult update(@PathVariable Long id, @Valid @RequestBody MenuUpdateDTO dto) {
        SysMenu menu = sysMenuService.getById(id);
        if (menu == null) {
            return ViewResult.getDefaultERRORResult("菜单不存在");
        }
        
        BeanUtils.copyProperties(dto, menu);
        menu.setUpdateTime(new Date());
        
        boolean success = sysMenuService.update(menu);
        if (success) {
            return ViewResult.getDefaultSuccessResult("更新成功");
        } else {
            return ViewResult.getDefaultERRORResult("更新失败");
        }
    }

    /**
     * 删除菜单
     */
    @DeleteMapping("/{id}")
    public ViewResult delete(@PathVariable Long id) {
        // 检查是否有子菜单
        List<SysMenu> children = sysMenuService.getByParentId(id);
        if (!children.isEmpty()) {
            return ViewResult.getDefaultERRORResult("该菜单下有子菜单，无法删除");
        }
        
        boolean success = sysMenuService.delete(id);
        if (success) {
            return ViewResult.getDefaultSuccessResult("删除成功");
        } else {
            return ViewResult.getDefaultERRORResult("删除失败");
        }
    }
} 