package com.example.module.common.constant;

/**
 * 全局系统常量
 */
public class GlobalSysContents {

    /**
     * 系统内容常量
     */
    public enum SysContent {
        /**
         * 成功
         */
        SUCCESS_CODE(200, "操作成功"),
        /**
         * 失败
         */
        ERROR_CODE(500, "操作失败"),
        /**
         * 未授权
         */
        UNAUTHORIZED(401, "未授权"),
        /**
         * 禁止访问
         */
        FORBIDDEN(403, "禁止访问"),
        /**
         * 资源不存在
         */
        NOT_FOUND(404, "资源不存在"),
        /**
         * 服务器内部错误
         */
        INTERNAL_SERVER_ERROR(500, "服务器内部错误");

        private final Integer value;
        private final String content;

        SysContent(Integer value, String content) {
            this.value = value;
            this.content = content;
        }

        public Integer getValue() {
            return value;
        }

        public String getContent() {
            return content;
        }
    }
} 