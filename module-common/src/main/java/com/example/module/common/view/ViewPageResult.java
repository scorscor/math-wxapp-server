package com.example.module.common.view;

import com.example.module.common.constant.GlobalSysContents;
import com.github.pagehelper.PageInfo;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * PageViewResult.java 分页返回 塞数据
 * 
 * @author hui.ye@guoran100.com
 **/
public class ViewPageResult extends ViewResult {

    public static <K> ViewPageResult getSuccessList(List<K> originalList, List<?> content) {
        PageInfo<K> info = new PageInfo<>(originalList);
        return getDefaultSuccessResult().setData(content)
            .setPage(new RequestPageBase(info.getPageSize(), info.getPageNum(), info.getTotal()));
    }

    public static <K> ViewPageResult getSuccessList(List<K> originalList, List<?> content,
                                                    Map<String, Object> dataExt) {
        PageInfo<K> info = new PageInfo<>(originalList);
        return getDefaultSuccessResult().setData(content).setDataExt(dataExt)
            .setPage(new RequestPageBase(info.getPageSize(), info.getPageNum(), info.getTotal()));
    }

    public static <K> ViewPageResult getSuccessList(List<K> datas, RequestPageBase page) {
        return getDefaultSuccessResult().setData(datas)
            .setPage(new RequestPageBase(page.getPageSize(), page.getCurrentPage(), page.getTotalRecords()));
    }

    public static <K> ViewPageResult getSuccessList(List<K> datas, RequestPageBase page, Map<String, Object> dataExt) {
        return getDefaultSuccessResult().setData(datas).setPage(new RequestPageBase(page.getPageSize(), page.getCurrentPage(), page.getTotalRecords())).setDataExt(dataExt);
    }

    public static <K> ViewPageResult getSuccessList(List<K> content) {
        PageInfo<K> info = new PageInfo<>(content);
        return getDefaultSuccessResult().setData(content)
            .setPage(new RequestPageBase(info.getPageSize(), info.getPageNum(), info.getTotal()));
    }

    public static <K> ViewPageResult getSuccessList(List<K> content, Map<String, Object> dataExt) {
        PageInfo<K> info = new PageInfo<>(content);
        return getDefaultSuccessResult().setData(content).setDataExt(dataExt)
            .setPage(new RequestPageBase(info.getPageSize(), info.getPageNum(), info.getTotal()));
    }

    public ViewPageResult(Integer code, String message, Map<String, Object> dataExt) {
        this.code = code;
        this.message = message;
        this.dataExt = dataExt;
    }

    public ViewPageResult(Integer code, String message) {
        this.code = code;
        this.message = message;
        this.dataExt = new HashMap<>();
    }

    public static ViewPageResult getDefaultSuccessResult() {
        return new ViewPageResult(GlobalSysContents.SysContent.SUCCESS_CODE.getValue(),
            GlobalSysContents.SysContent.SUCCESS_CODE.getContent());
    }

    public ViewPageResult setData(Object data) {
        this.data = data;
        return this;
    }

    public ViewPageResult setDataExt(Map<String, Object> dataExt) {
        this.dataExt = dataExt;
        return this;
    }

    public ViewPageResult setPage(RequestPageBase page) {
        this.page = page;
        return this;
    }

}
