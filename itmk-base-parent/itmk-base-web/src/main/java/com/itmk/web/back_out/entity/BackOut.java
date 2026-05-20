package com.itmk.web.back_out.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Getter;
import lombok.Setter;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * <p>
 * 
 * </p>
 *
 */
@Getter
@Setter
@TableName("back_out")
public class BackOut implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @TableId(value = "back_id", type = IdType.AUTO)
      private Integer backId;

    /**
     * 学生id
     */
    private Integer stuId;

    /**
     * 状态: 1:正常签到  2：迟到签到  3：正常签退  4：漏签退
     */
    private String status;

    /**
     * 预览室名称
     */
    private String roomName;

    /**
     * 楼层
     */
    private String floorName;

    /**
     * 座位名称
     */
    private String seatName;

    /**
     * 预约时间
     */
    private LocalDateTime orderTime;

    /**
     * 最迟签到时间
     */
    private LocalDateTime lastTime;

    /**
     * 签退时间
     */
    private LocalDateTime createTime;


}
