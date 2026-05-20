package com.itmk.web.notice_category.entity;

import lombok.Data;

/**

 */
@Data
public class CatePage {
     //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //阅览室名称
    private String categoryName;
}
