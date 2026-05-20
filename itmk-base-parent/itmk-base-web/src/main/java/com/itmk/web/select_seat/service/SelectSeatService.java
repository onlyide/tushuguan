package com.itmk.web.select_seat.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.itmk.web.select_seat.entity.SelectSeat;
import com.itmk.web.select_seat.entity.SelectSeatParm;
import com.itmk.web.select_seat.entity.SignParm;
import com.itmk.web.wxapi.entity.EchartsItem;

import java.util.List;

/**
 * <p>
 *  服务类
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-28
 */
public interface SelectSeatService extends IService<SelectSeat> {
    /**
     * 查询预约列表（后台管理）
     * @param parm 查询参数（包含分页信息、状态、学生姓名等）
     * @return IPage<SelectSeat> 预约列表分页对象
     */
    IPage<SelectSeat> getList(SelectSeatParm parm);
    
    /**
     * 签到操作
     * 更新预约状态为已签到(2)，并插入签到记录到back_out表
     * @param signParm 签到参数（包含预约ID、签到状态）
     */
    void signSeat(SignParm signParm);
    
    /**
     * 签退操作
     * 更新预约状态为已签退(3)，并插入签退记录到back_out表
     * @param signParm 签退参数（包含预约ID、签退状态、最迟签退时间）
     */
    void signOut(SignParm signParm);
    
    /**
     * 统计每月预约总数
     * @return List<EchartsItem> 每月预约统计数据
     */
    List<EchartsItem> getTotalMonth();
    
    /**
     * 统计最受欢迎阅览室（预约次数最多）
     * @return List<EchartsItem> 阅览室预约次数统计
     */
    List<EchartsItem> getHotRoom();
    
    /**
     * 单条删除预约记录（软删除）
     * @param selectId 预约ID
     */
    void deleteSelectSeat(Long selectId);
    
    /**
     * 批量删除预约记录（软删除）
     * @param ids 预约ID列表
     */
    void batchDelete(List<Long> ids);
    
    /**
     * 清理已完成/已取消的预约记录（软删除）
     * @return int 清理的记录数
     */
    int cleanupCompleted();
}
