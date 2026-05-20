package com.itmk.web.sys_major.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Getter;
import lombok.Setter;

/**
 * <p>
 * 
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-08
 */
@Getter
@Setter
@TableName("sys_major")
public class Major implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 专业id
     */
    @TableId(value = "major_id", type = IdType.AUTO)
    private Integer majorId;

    /**
     * 专业名称
     */
    private String majorName;

    /**
     * 专业编号
     */
    private String majorNum;

    /**
     * 序号
     */
    private Integer orderNum;


}
