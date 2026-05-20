package com.itmk.web.sys_student.entity;

import lombok.Data;

/**
 * @Author java实战基地
 * @Version 2383404558
 */
@Data
public class PageParm {
    //当前第几页
    private Long currentPage;
    //没有查询的条数
    private Long pageSize;
    //学生
    private String stuName;
    //电话
    private String phone;
    //班级
    private String classId;
    //学号
    private String stuNum;
}
