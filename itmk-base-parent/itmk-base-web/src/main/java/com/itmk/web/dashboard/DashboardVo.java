package com.itmk.web.dashboard;

import lombok.Data;

/**
 * 大屏实时统计数据
 */
@Data
public class DashboardVo {
    // 今日预约数
    private Integer todayOrder;
    // 当前在座人数
    private Integer currentSeat;
    // 总座位数
    private Integer totalSeat;
    // 使用率
    private Double usageRate;
    // 本月违约次数
    private Integer monthViolation;
    // 今日签到数
    private Integer todaySign;
    // 今日签退数
    private Integer todaySignOut;
}
