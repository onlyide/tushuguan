package com.itmk.web.sys_suggestion.entity;

import lombok.Data;

/**
 * @author java实战基地
 * @since 2383404558
 */
@Data
public class SuggestionParm {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //反馈标题
    private String title;
}
