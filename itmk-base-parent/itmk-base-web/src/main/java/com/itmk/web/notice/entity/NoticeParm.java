package com.itmk.web.notice.entity;

import lombok.Data;

/**

 */
@Data
public class NoticeParm {
     //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //类型
    private String cagegoryId;
    //公告名称
    private String noticeTitle;
}
