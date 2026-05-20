package com.itmk.web.notice_category.entity;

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

 */
@Getter
@Setter
@TableName("notice_category")
public class NoticeCategory implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 类型id
     */
      @TableId(value = "cagegory_id", type = IdType.AUTO)
    private Integer cagegoryId;

    /**
     * 类型名称
     */
    private String categoryName;

    /**
     * 序号
     */
    private Integer orderNum;


}
