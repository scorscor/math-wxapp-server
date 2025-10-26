package com.example.module.admin.dto;

import lombok.Data;

import java.util.List;

/**
 * 菜单分配DTO
 */
@Data
public class AssignMenusDTO {

    /**
     * 菜单ID列表
     */
    private List<Long> menuIds;
} 