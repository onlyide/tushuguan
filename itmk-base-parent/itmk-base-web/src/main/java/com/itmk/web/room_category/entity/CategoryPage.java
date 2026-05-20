package com.itmk.web.room_category.entity;

import lombok.Data;

/**

 */
@Data
public class CategoryPage {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //分类名称
    private String categoryName;
}
