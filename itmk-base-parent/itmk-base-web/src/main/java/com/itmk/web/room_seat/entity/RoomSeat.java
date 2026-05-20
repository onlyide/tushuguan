package com.itmk.web.room_seat.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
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
 * @since 2023-10-11
 */
@Getter
@Setter
@TableName("room_seat")
public class RoomSeat implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 座位id
     */
      @TableId(value = "seat_id", type = IdType.AUTO)
    private Integer seatId;

    /**
     * 阅览室id
     */
    private Integer roomId;

    /**
     * 行数
     */
    private Integer seatRow;

    /**
     * 列数
     */
    private Integer seatColumn;

    /**
     * 名称
     */
    private String seatName;
    @TableField(exist = false)
    private Boolean select = false;
    @TableField(exist = false)
    private String hasSelect = "0";


}
