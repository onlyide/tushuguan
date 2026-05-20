package com.itmk.web.dashboard;

import java.util.List;

/**
 * 大屏数据服务接口
 */
public interface DashboardService {
    /**
     * 获取实时统计数据
     */
    DashboardVo getRealTimeStats();

    /**
     * 获取本周预约趋势
     */
    List<DashboardItem> getWeekTrend();

    /**
     * 获取阅览室使用率
     */
    List<DashboardItem> getRoomUsage();

    /**
     * 获取最近活动
     */
    List<ActivityItem> getRecentActivity();

    /**
     * 获取座位状态分布
     */
    List<DashboardItem> getSeatStatus();
}
