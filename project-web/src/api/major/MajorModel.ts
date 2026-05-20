//专业数据类型
export type Major = {
    majorId:string;
    majorName:string;
    majorNum:string;
    orderNum:string;
}
//分页参数
export type MajorPage = {
    currentPage:number;
    pageSize:number;
    majorName:string;
    total:number;
}