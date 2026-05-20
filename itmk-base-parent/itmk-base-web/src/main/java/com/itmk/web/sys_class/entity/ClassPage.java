package com.itmk.web.sys_class.entity;

import lombok.Data;

/**
 * @Author java实战基地
 * @Version 2383404558
 */
@Data
public class ClassPage {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //专业名称
    private String className;
    private String majorId;
    private String years;
}
