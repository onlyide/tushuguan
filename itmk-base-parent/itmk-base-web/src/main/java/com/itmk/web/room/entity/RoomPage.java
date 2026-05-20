package com.itmk.web.room.entity;

import lombok.Data;

/**

 */
@Data
public class RoomPage {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //类型
    private String categoryId;
    //阅览室名称
    private String roomName;
}
