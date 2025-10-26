package com.example.module.common.view;

import com.example.module.common.constant.GlobalSysContents;
import com.fasterxml.jackson.annotation.JsonInclude;

import java.util.HashMap;
import java.util.Map;

/**
 * @author pengcong.du@guoran100.com
 * @description: 统一返回类
 * @date 2019/7/1611:22
 */

public class ViewResult {

    protected Integer code;

    protected String message = "success";

    @JsonInclude(JsonInclude.Include.NON_NULL)
    protected Object data;

    protected Map<String, Object> dataExt;// 扩展信息

    @JsonInclude(JsonInclude.Include.NON_EMPTY)
    protected RequestPageBase page = null;//分页信息

    /**
     * 处理boolean
     * @param result 结果
     * @param msg    信息
     * @return
     */
    public static ViewResult processFlag(Boolean result, String msg) {
        if (result) {
            return ViewResult.getDefaultSuccessResult();
        }
        return ViewResult.getDefaultERRORResult(msg);
    }

    public static ViewResult getDefaultSuccessResult() {
        return new ViewResult(GlobalSysContents.SysContent.SUCCESS_CODE.getValue(),
                GlobalSysContents.SysContent.SUCCESS_CODE.getContent());
    }

    public static ViewResult getDefaultERRORResult() {
        return new ViewResult(GlobalSysContents.SysContent.ERROR_CODE.getValue());
    }

    public static ViewResult getDefaultERRORResult(String message, Object data) {
        return new ViewResult(GlobalSysContents.SysContent.ERROR_CODE.getValue(),message).setData(data);
    }

    public static ViewResult getDefaultSuccessMsgResult(String message) {
        return new ViewResult(GlobalSysContents.SysContent.SUCCESS_CODE.getValue(), message);
    }

    public static ViewResult getDefaultSuccessResult(Object data) {
        return new ViewResult(GlobalSysContents.SysContent.SUCCESS_CODE.getValue(),
                GlobalSysContents.SysContent.SUCCESS_CODE.getContent()).setData(data);
    }


    public static ViewResult getDefaultSuccessResult(Object data, Map<String, Object> dataExt) {
        return new ViewResult(GlobalSysContents.SysContent.SUCCESS_CODE.getValue(),
                GlobalSysContents.SysContent.SUCCESS_CODE.getContent()).setData(data).setDataExt(dataExt);
    }


    public static ViewResult getDefaultSuccessResult(String messgae, Object data, Map<String, Object> dataExt) {
        return new ViewResult(GlobalSysContents.SysContent.SUCCESS_CODE.getValue(), messgae).setData(data).setDataExt(dataExt);
    }


    public static ViewResult getDefaultSuccessResult(String message, Object data) {
        return new ViewResult(GlobalSysContents.SysContent.SUCCESS_CODE.getValue(), message).setData(data);
    }

    public static ViewResult getDefaultExtResult(Integer code, String message, Object data) {
        return new ViewResult(code, message).setData(data);
    }

    public static ViewResult getDefaultERRORResult(String message, Map<String, Object> dataExt) {
        return new ViewResult(GlobalSysContents.SysContent.ERROR_CODE.getValue(), message, dataExt);
    }

    public static ViewResult getDefaultERRORResult(String message) {
        return new ViewResult(GlobalSysContents.SysContent.ERROR_CODE.getValue(), message);
    }

    public static ViewResult getDefaultERRORResult(Object data) {
        return new ViewResult(GlobalSysContents.SysContent.ERROR_CODE.getValue(),
                GlobalSysContents.SysContent.ERROR_CODE.getContent()).setData(data);
    }

    public static ViewResult getDefaultERRORResult(Object data, Map<String, Object> dataExt) {
        return new ViewResult(GlobalSysContents.SysContent.ERROR_CODE.getValue(),
                GlobalSysContents.SysContent.ERROR_CODE.getContent()).setData(data).setDataExt(dataExt);
    }

    public static ViewResult getERRORResult(Integer code, String message) {
        return new ViewResult(code, message);
    }

    public static ViewResult getERRORResult(Integer code, String message, Map<String, Object> dataExt) {
        return new ViewResult(code, message, dataExt);
    }


    public ViewResult() {
    }

    public ViewResult(Integer code) {
        this.code = code;
    }

    public ViewResult(Integer code, String message) {
        this.code = code;
        this.message = message;
        this.dataExt = new HashMap<>();
    }



    public ViewResult(Integer code, String message, Map<String, Object> dataExt) {
        this.code = code;
        this.message = message;
        this.dataExt = dataExt;
    }

    public Integer getCode() {
        return code;
    }

    public ViewResult setCode(Integer code) {
        this.code = code;
        return this;
    }

    public String getMessage() {
        return message;
    }

    public boolean success() {
        return GlobalSysContents.SysContent.SUCCESS_CODE.getValue()
                .equals(this.code);
    }

    public void setSuccess(Object object) {
        this.code = GlobalSysContents.SysContent.SUCCESS_CODE.getValue();
        this.message = GlobalSysContents.SysContent.SUCCESS_CODE.getContent();
        this.data = object;
    }

    public Object getData() {
        return data;
    }

    public Map<String, Object> getDataExt() {
        return dataExt;
    }

    public ViewResult setDataExt(Map<String, Object> dataExt) {
        this.dataExt = dataExt;
        return this;
    }

    public ViewResult setData(Object data) {
        this.data = data;
        return this;
    }


    public RequestPageBase getPage() {
        if (page == null) {
            return null;
        }
        return page;
    }

    public ViewResult setPage(RequestPageBase page) {
        this.page = page;
        return this;
    }

    public void setMessage(String message) {
        this.message = message;
    }

}
