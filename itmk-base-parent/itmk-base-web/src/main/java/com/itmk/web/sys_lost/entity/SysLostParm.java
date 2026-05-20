package com.itmk.web.sys_lost.entity;

import lombok.Data;

/**
 * @Author java实战基地
 * @Version 2383404558
 */
@Data
public class SysLostParm {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //名称
    private String title;
    //类型
    private String type;
}
