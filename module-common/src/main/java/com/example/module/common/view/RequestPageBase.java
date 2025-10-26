package com.example.module.common.view;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.github.pagehelper.PageHelper;
import lombok.Data;

/**
 * RequsetPageParam.java
 *
 * 基础请求带分页
 *
 * @author hui.ye@guoran100.com
 **/
@Data
@JsonInclude(JsonInclude.Include.NON_EMPTY)
public class RequestPageBase extends RequestBase {

    private static final long serialVersionUID = 4236182258514251588L;

    /**
     * 当前页码
     */
    private Integer currentPage = 1;

    /**
     * 每页记录
     */
    private Integer pageSize = 10;

    /**
     * 总记录数
     */
    private Long totalRecords = null;

    public RequestPageBase(Integer pageSize, Integer currentPage, Long totalRecords) {
        this.currentPage = currentPage;
        this.pageSize = pageSize == 0 ? 10 : pageSize;
        this.totalRecords = totalRecords == null ? 0 : totalRecords;
    }

    public RequestPageBase() {

    }

    /**
     * 开始分页
     */
    public void startPage() {
        currentPage = currentPage == null ? 1 : currentPage;
        pageSize = pageSize == null ? 10 : pageSize;
        PageHelper.startPage(currentPage, pageSize);
    }

}
