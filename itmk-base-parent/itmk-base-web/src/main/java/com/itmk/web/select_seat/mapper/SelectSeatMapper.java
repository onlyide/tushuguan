package com.itmk.web.select_seat.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.itmk.web.select_seat.entity.SelectSeat;
import com.itmk.web.select_seat.entity.SelectSeatParm;
import com.itmk.web.wxapi.entity.EchartsItem;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * <p>
 *  Mapper 接口
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-28
 */
public interface SelectSeatMapper extends BaseMapper<SelectSeat> {
    IPage<SelectSeat> getList(IPage<SelectSeat> page, @Param("parm")SelectSeatParm parm);
    List<EchartsItem> getTotalMonth();
    List<EchartsItem> getHotRoom();
    int cleanupCompleted();
}
