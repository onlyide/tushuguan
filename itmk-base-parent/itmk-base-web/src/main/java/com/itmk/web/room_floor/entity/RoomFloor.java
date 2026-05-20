package com.itmk.web.room_floor.entity;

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
@TableName("room_floor")
public class RoomFloor implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
      @TableId(value = "floor_id", type = IdType.AUTO)
    private Integer floorId;

    /**
     * 楼层名称
     */
    private String floorName;

    /**
     * 楼层数
     */
    private Integer floorNum;

    /**
     * 序号
     */
    private Integer orderNum;


}
