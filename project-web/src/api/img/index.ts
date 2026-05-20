import http from "@/http";
//图片上传
export const uploadImageApi = (parm:any)=>{
    return http.upload("/api/upload/uploadImage",parm)
}
//删除图片（使用DELETE方法，与后端@DeleteMapping匹配）
export const deleteImageApi = (path: string) => {
    return http.delete(`/api/upload/deleteImage?path=${encodeURIComponent(path)}`)
}