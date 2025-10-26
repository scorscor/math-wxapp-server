package com.example.module.admin.controller;

import com.example.module.admin.annotation.SysLogOperation;
import com.example.module.admin.dto.ConfQueryRequest;
import com.example.module.common.view.ViewResult;
import com.example.module.common.view.ViewPageResult;
import com.example.module.service.entity.SysConf;
import com.example.module.service.service.SysConfService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 系统配置管理Controller
 */
@Slf4j
@RestController
@RequestMapping("/api/admin/conf")
public class SysConfController {
    
    @Autowired
    private SysConfService sysConfService;
    
    /**
     * 分页查询系统配置
     */
    @PostMapping("/list")
    public ViewResult list(@RequestBody ConfQueryRequest request) {
        try {
            request.startPage();
            List<SysConf> list = sysConfService.listByCondition(
                    request.getName(), 
                    request.getCnName(), 
                    request.getConfigType()
            );
            log.info("dddd",list.toString());
            return ViewPageResult.getSuccessList(list);
        } catch (Exception e) {
            log.error("查询系统配置列表失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 根据ID查询系统配置
     */
    @GetMapping("/{id}")
    public ViewResult getById(@PathVariable Integer id) {
        try {
            SysConf conf = sysConfService.getById(id);
            if (conf != null) {
                return ViewResult.getDefaultSuccessResult(conf);
            }
            return ViewResult.getDefaultERRORResult("系统配置不存在");
        } catch (Exception e) {
            log.error("查询系统配置失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 根据name查询系统配置
     */
    @GetMapping("/name/{name}")
    public ViewResult getByName(@PathVariable String name) {
        try {
            SysConf conf = sysConfService.getByName(name);
            if (conf != null) {
                return ViewResult.getDefaultSuccessResult(conf);
            }
            return ViewResult.getDefaultERRORResult("系统配置不存在");
        } catch (Exception e) {
            log.error("根据name查询系统配置失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
    
    /**
     * 新增系统配置
     */
    @PostMapping("/save")
    @SysLogOperation("新增系统配置")
    public ViewResult save(@RequestBody SysConf conf) {
        try {
            // 检查name是否已存在
            SysConf existConf = sysConfService.getByName(conf.getName());
            if (existConf != null) {
                return ViewResult.getDefaultERRORResult("配置名称已存在");
            }
            
            conf.setCreateTime(LocalDateTime.now());
            
            boolean result = sysConfService.saveConf(conf);
            if (result) {
                return ViewResult.getDefaultSuccessResult("新增成功");
            }
            return ViewResult.getDefaultERRORResult("新增失败");
        } catch (Exception e) {
            log.error("新增系统配置失败", e);
            return ViewResult.getDefaultERRORResult("新增失败：" + e.getMessage());
        }
    }
    
    /**
     * 更新系统配置
     */
    @PostMapping("/update")
    @SysLogOperation("更新系统配置")
    public ViewResult update(@RequestBody SysConf conf) {
        try {
            // 检查配置是否存在
            SysConf existConf = sysConfService.getById(conf.getId());
            if (existConf == null) {
                return ViewResult.getDefaultERRORResult("系统配置不存在");
            }
            
            // 检查name是否被其他配置使用
            SysConf nameConf = sysConfService.getByName(conf.getName());
            if (nameConf != null && !nameConf.getId().equals(conf.getId())) {
                return ViewResult.getDefaultERRORResult("配置名称已被其他配置使用");
            }
            
            boolean result = sysConfService.updateConf(conf);
            if (result) {
                return ViewResult.getDefaultSuccessResult("更新成功");
            }
            return ViewResult.getDefaultERRORResult("更新失败");
        } catch (Exception e) {
            log.error("更新系统配置失败", e);
            return ViewResult.getDefaultERRORResult("更新失败：" + e.getMessage());
        }
    }
    
    /**
     * 删除系统配置
     */
    @PostMapping("/delete/{id}")
    @SysLogOperation("删除系统配置")
    public ViewResult delete(@PathVariable Integer id) {
        try {
            // 检查配置是否存在
            SysConf conf = sysConfService.getById(id);
            if (conf == null) {
                return ViewResult.getDefaultERRORResult("系统配置不存在");
            }
            
            boolean result = sysConfService.deleteConf(id);
            if (result) {
                return ViewResult.getDefaultSuccessResult("删除成功");
            }
            return ViewResult.getDefaultERRORResult("删除失败");
        } catch (Exception e) {
            log.error("删除系统配置失败", e);
            return ViewResult.getDefaultERRORResult("删除失败：" + e.getMessage());
        }
    }
    
    /**
     * 获取所有系统配置
     */
    @GetMapping("/all")
    public ViewResult getAll() {
        try {
            List<SysConf> list = sysConfService.getAll();
            return ViewResult.getDefaultSuccessResult(list);
        } catch (Exception e) {
            log.error("获取所有系统配置失败", e);
            return ViewResult.getDefaultERRORResult("查询失败");
        }
    }
} 