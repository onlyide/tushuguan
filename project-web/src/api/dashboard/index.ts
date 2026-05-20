import http from "@/http";

// 实时统计数据
export const getRealTimeStatsApi = () => {
    return http.get("/api/dashboard/getRealTimeStats")
}

// 本周预约趋势
export const getWeekTrendApi = () => {
    return http.get("/api/dashboard/getWeekTrend")
}

// 阅览室使用率
export const getRoomUsageApi = () => {
    return http.get("/api/dashboard/getRoomUsage")
}

// 最近活动
export const getRecentActivityApi = () => {
    return http.get("/api/dashboard/getRecentActivity")
}

// 座位状态分布
export const getSeatStatusApi = () => {
    return http.get("/api/dashboard/getSeatStatus")
}

// 总数统计
export const getTotalApi = () => {
    return http.get("/wxapi/allApi/getTotal")
}

// 每月预约统计
export const getTotalMonthApi = () => {
    return http.get("/wxapi/allApi/getTotalMonth")
}

// 最受欢迎统计
export const getHotRoomApi = () => {
    return http.get("/wxapi/allApi/getHotRoom")
}

// 公告列表
export const getNoticeListApi = () => {
    return http.get("/wxapi/allApi/getHomeNoticeList")
}
