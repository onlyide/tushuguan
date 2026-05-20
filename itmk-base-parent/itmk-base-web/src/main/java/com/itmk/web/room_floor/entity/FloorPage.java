package com.itmk.web.room_floor.entity;

import lombok.Data;

/**

 */
@Data
public class FloorPage {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //楼层名称
    private String floorName;
}
