package com.example.module.admin.dto;

import lombok.Data;

import javax.validation.constraints.NotEmpty;
import java.util.List;

/**
 * 角色分配DTO
 */
@Data
public class AssignRolesDTO {

    /**
     * 角色ID列表
     */
    @NotEmpty(message = "角色列表不能为空")
    private List<Long> roleIds;
} 