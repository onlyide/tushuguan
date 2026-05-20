package com.itmk.web.select_seat.entity;

import lombok.Data;

@Data
public class SelectSeatParm {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //状态： 1:已预约 2：已签到 3：已签退4：已取消
    private String status;
    //使用状态 0:未使用 1：使用中
    private String useStatus;
    //学生姓名
    private String stuName;
    //删除标记：0-未删除 1-已删除
    private Integer deleted;
}
