package com.itmk.web.sys_student.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Getter;
import lombok.Setter;

import java.io.Serializable;

/**
 * <p>
 * 
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-09
 */
@Getter
@Setter
@TableName("sys_student")
public class SysStudent implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 学生id
     */
      @TableId(value = "stu_id", type = IdType.AUTO)
    private Integer stuId;

    /**
     * 班级id
     */
    private Integer classId;

    /**
     * 学生姓名
     */
    private String stuName;

    /**
     * 性别
     */
    private String sex;

    /**
     * 电话
     */
    private String phone;

    /**
     * 学号
     */
    private String stuNum;

    /**
     * 密码
     */
    private String password;

    /**
     * 状态: 0 启用 1：停用 
     */
    private String status;
    private String image;
    private String nickName;


}
