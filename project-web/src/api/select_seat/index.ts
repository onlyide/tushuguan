import http from "@/http";

//列表查询参数类型
export type SelectSeatParm = {
    currentPage:number;
    pageSize:number;
    status:string;
    useStatus:string;
    stuName:string;
    total?:number;
    deleted?:number;
}

//列表
export const getListApi = (parm:SelectSeatParm)=>{
    return http.get("/api/selectSeat/getList",parm)
}
//单条删除
export const deleteApi = (selectId:number)=>{
    return http.delete("/api/selectSeat/delete",{params:{selectId}})
}
//批量删除
export const batchDeleteApi = (ids:number[])=>{
    return http.post("/api/selectSeat/batchDelete",ids)
}
//清理已完成/已取消的预约
export const cleanupApi = ()=>{
    return http.delete("/api/selectSeat/cleanup")
}
