package com.itmk.web.dashboard;

import com.itmk.utils.ResultUtils;
import com.itmk.utils.ResultVo;
import com.itmk.web.dashboard.DashboardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 数据大屏接口
 */
@RestController
@RequestMapping("/api/dashboard")
public class DashboardController {

    @Autowired
    private DashboardService dashboardService;

    /**
     * 获取实时统计数据
     */
    @GetMapping("/getRealTimeStats")
    public ResultVo getRealTimeStats() {
        DashboardVo vo = dashboardService.getRealTimeStats();
        return ResultUtils.success("查询成功", vo);
    }

    /**
     * 获取本周预约趋势
     */
    @GetMapping("/getWeekTrend")
    public ResultVo getWeekTrend() {
        List<DashboardItem> list = dashboardService.getWeekTrend();
        return ResultUtils.success("查询成功", list);
    }

    /**
     * 获取阅览室使用率
     */
    @GetMapping("/getRoomUsage")
    public ResultVo getRoomUsage() {
        List<DashboardItem> list = dashboardService.getRoomUsage();
        return ResultUtils.success("查询成功", list);
    }

    /**
     * 获取最近活动
     */
    @GetMapping("/getRecentActivity")
    public ResultVo getRecentActivity() {
        List<ActivityItem> list = dashboardService.getRecentActivity();
        return ResultUtils.success("查询成功", list);
    }

    /**
     * 获取座位状态分布
     */
    @GetMapping("/getSeatStatus")
    public ResultVo getSeatStatus() {
        List<DashboardItem> list = dashboardService.getSeatStatus();
        return ResultUtils.success("查询成功", list);
    }
}
