package com.itmk.web.select_seat.service.impl;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.itmk.web.back_out.entity.BackOut;
import com.itmk.web.back_out.service.BackOutService;
import com.itmk.web.select_seat.entity.SelectSeat;
import com.itmk.web.select_seat.entity.SelectSeatParm;
import com.itmk.web.select_seat.entity.SignParm;
import com.itmk.web.select_seat.mapper.SelectSeatMapper;
import com.itmk.web.select_seat.service.SelectSeatService;
import com.itmk.web.wxapi.entity.EchartsItem;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * <p>
 *  服务实现类
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-28
 */
@Service
public class SelectSeatServiceImpl extends ServiceImpl<SelectSeatMapper, SelectSeat> implements SelectSeatService {
    @Autowired
    private BackOutService backOutService;

    /**
     * 查询预约列表（后台管理）
     * 设置deleted=0来排除已删除的记录
     * @param parm 查询参数（包含分页信息、状态、学生姓名等）
     * @return IPage<SelectSeat> 预约列表分页对象
     */
    @Override
    public IPage<SelectSeat> getList(SelectSeatParm parm) {
        // 查询时排除已删除的记录
        parm.setDeleted(0);
        IPage<SelectSeat> page = new Page<>(parm.getCurrentPage(),parm.getPageSize());
        return this.baseMapper.getList(page,parm);
    }

    /**
     * 签到操作
     * 1. 查询预约信息
     * 2. 更新预约表状态为已签到(2)
     * 3. 插入签到记录到back_out表
     * @param signParm 签到参数（包含预约ID、签到状态）
     */
    @Override
    @Transactional
    public void signSeat(SignParm signParm) {
        //查询预约信息
        SelectSeat seat = this.baseMapper.selectById(signParm.getSelectId());
        //更新预约表状态为已签到(2)
        SelectSeat selectSeat = new SelectSeat();
        selectSeat.setSelectId(signParm.getSelectId());
        selectSeat.setStatus("2");
        this.baseMapper.updateById(selectSeat);
        //插入签到记录到back_out表
        BackOut backOut = new BackOut();
        backOut.setStatus(signParm.getStatus());  // 1=正常签到 2=迟到签到
        backOut.setStuId(seat.getStuId());
        backOut.setSeatName(seat.getSeatName());
        backOut.setFloorName(seat.getFloorName());
        backOut.setRoomName(seat.getRoomName());
        backOut.setOrderTime(seat.getOrderTime());
        backOut.setLastTime(seat.getLastTime()); //最迟签到时间
        backOut.setCreateTime(LocalDateTime.now());
        backOutService.save(backOut);
    }

    /**
     * 签退操作
     * 1. 查询预约信息
     * 2. 更新预约表状态为已签退(3)，并将座位使用状态设为未使用(0)
     * 3. 插入签退记录到back_out表
     * @param signParm 签退参数（包含预约ID、签退状态、最迟签退时间）
     */
    @Override
    @Transactional
    public void signOut(SignParm signParm) {
        //查询预约信息
        SelectSeat seat = this.baseMapper.selectById(signParm.getSelectId());
        //更新预约表状态为已签退(3)，并将座位使用状态设为未使用(0)
        SelectSeat selectSeat = new SelectSeat();
        selectSeat.setSelectId(signParm.getSelectId());
        selectSeat.setStatus("3");
        selectSeat.setUseStatus("0"); //签退后座位设为未使用
        this.baseMapper.updateById(selectSeat);
        //插入签退记录到back_out表
        BackOut backOut = new BackOut();
        backOut.setStatus(signParm.getStatus());  // 3=正常签退 4=漏签退
        backOut.setStuId(seat.getStuId());
        backOut.setSeatName(seat.getSeatName());
        backOut.setFloorName(seat.getFloorName());
        backOut.setRoomName(seat.getRoomName());
        backOut.setOrderTime(seat.getOrderTime());
        backOut.setLastTime(signParm.getLastTime());//关门时间：最迟签退时间
        backOut.setCreateTime(LocalDateTime.now());
        backOutService.save(backOut);
    }

    /**
     * 统计每月预约总数
     * 调用Mapper的getTotalMonth方法
     * @return List<EchartsItem> 每月预约统计数据
     */
    @Override
    public List<EchartsItem> getTotalMonth() {
        return this.baseMapper.getTotalMonth();
    }

    /**
     * 统计最受欢迎阅览室（预约次数最多）
     * 调用Mapper的getHotRoom方法
     * @return List<EchartsItem> 阅览室预约次数统计
     */
    @Override
    public List<EchartsItem> getHotRoom() {
        return this.baseMapper.getHotRoom();
    }

    /**
     * 单条删除预约记录（软删除）
     * 将deleted字段设为1，不真正删除数据
     * @param selectId 预约ID
     */
    @Override
    public void deleteSelectSeat(Long selectId) {
        SelectSeat selectSeat = new SelectSeat();
        selectSeat.setSelectId(Math.toIntExact(selectId));
        selectSeat.setDeleted(1);
        this.baseMapper.updateById(selectSeat);
    }

    /**
     * 批量删除预约记录（软删除）
     * 遍历ID列表，将每条记录的deleted字段设为1
     * @param ids 预约ID列表
     */
    @Override
    public void batchDelete(List<Long> ids) {
        for (Long id : ids) {
            SelectSeat selectSeat = new SelectSeat();
            selectSeat.setSelectId(Math.toIntExact(id));
            selectSeat.setDeleted(1);
            this.baseMapper.updateById(selectSeat);
        }
    }

    /**
     * 清理已完成/已取消的预约记录（软删除）
     * 调用Mapper的cleanupCompleted方法，将status为"3"(已签退)或"4"(已取消)的记录设为deleted=1
     * @return int 清理的记录数
     */
    @Override
    public int cleanupCompleted() {
        return this.baseMapper.cleanupCompleted();
    }
}
