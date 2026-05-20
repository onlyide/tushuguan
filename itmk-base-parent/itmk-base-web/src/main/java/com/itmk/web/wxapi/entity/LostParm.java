package com.itmk.web.wxapi.entity;

import lombok.Data;

/**
 * @Author java实战基地
 * @Version 2383404558
 */
@Data
public class LostParm {
     //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //0：失物 1：招领
    private String type;
}
