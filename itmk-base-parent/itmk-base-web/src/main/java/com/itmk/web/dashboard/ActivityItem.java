package com.itmk.web.dashboard;

import lombok.Data;

/**
 * 活动记录项
 */
@Data
public class ActivityItem {
    private String type;      // 活动类型: order/sign/signOut/cancel
    private String message;   // 活动描述
    private String time;      // 活动时间
    private String stuName;   // 学生姓名
}
