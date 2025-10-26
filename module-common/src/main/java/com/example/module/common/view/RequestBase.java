package com.example.module.common.view;

import lombok.Data;

import java.io.Serializable;
import java.util.List;

/**
 * RequestBaseParam.java 基础公共请求
 * 
 * @author hui.ye@guoran100.com
 **/
@Data
public class RequestBase implements Serializable {

    private static final long serialVersionUID = 1866620743201838276L;

    private String id;

    private List<String> ids;
}
