package com.itmk.web.room_category.entity;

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
@TableName("room_category")
public class RoomCategory implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
      @TableId(value = "category_id", type = IdType.AUTO)
    private Integer categoryId;

    /**
     * 类型名称
     */
    private String categoryName;

    /**
     * 序号
     */
    private Integer orderNum;


}
