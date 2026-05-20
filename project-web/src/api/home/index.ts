import http from "@/http";
//总数统计
export const getTotalApi = ()=>{
    return http.get("/wxapi/allApi/getTotal")
}
//每月预约统计
export const getTotalMonthApi = ()=>{
    return http.get("/wxapi/allApi/getTotalMonth")
}
//最受欢迎统计
export const getHotRoomApi = ()=>{
    return http.get("/wxapi/allApi/getHotRoom")
}
//公告列表
export const getNoticeListApi = ()=>{
    return http.get("/wxapi/allApi/getHomeNoticeList")
}