package com.itmk.web.wxapi.entity;

import lombok.Data;

/**
 * @Author java实战基地
 * @Version 2383404558
 */
@Data
public class RegisterParm {
     /**
     * 班级id
     */
    private Integer classId;
     /**
     * 学号
     */
    private String stuNum;

    /**
     * 密码
     */
    private String password;
}
