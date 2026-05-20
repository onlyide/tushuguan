package com.itmk.web.select_seat.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.itmk.utils.ResultUtils;
import com.itmk.utils.ResultVo;
import com.itmk.web.select_seat.entity.SelectSeat;
import com.itmk.web.select_seat.entity.SelectSeatParm;
import com.itmk.web.select_seat.service.SelectSeatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * <p>
 *  前端控制器
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-28
 */
@RestController
@RequestMapping("/api/selectSeat")
public class SelectSeatController {
    @Autowired
    private SelectSeatService selectSeatService;

    /**
     * 查询预约列表（后台管理）
     * 包含分页和条件查询，排除已删除的记录
     * @param parm 查询参数（包含分页信息、状态、学生姓名等）
     * @return ResultVo 包含预约列表分页数据的结果对象
     */
    @GetMapping("/getList")
    public ResultVo getList(SelectSeatParm parm){
        //构造分页对象
        IPage<SelectSeat> list = selectSeatService.getList(parm);
        return ResultUtils.success("查询成功",list);
    }

    /**
     * 单条删除预约记录（软删除）
     * 将deleted字段设为1，不真正删除数据
     * @param selectId 预约ID
     * @return ResultVo 删除结果
     */
    @DeleteMapping("/delete")
    public ResultVo delete(Long selectId){
        selectSeatService.deleteSelectSeat(selectId);
        return ResultUtils.success("删除成功");
    }

    /**
     * 批量删除预约记录（软删除）
     * 将多条记录的deleted字段设为1
     * @param ids 预约ID列表
     * @return ResultVo 删除结果
     */
    @PostMapping("/batchDelete")
    public ResultVo batchDelete(@RequestBody List<Long> ids){
        selectSeatService.batchDelete(ids);
        return ResultUtils.success("批量删除成功");
    }

    /**
     * 清理已完成/已取消的预约记录（软删除）
     * 将status为"3"(已签退)或"4"(已取消)的记录设为deleted=1
     * @return ResultVo 包含清理记录数的结果对象
     */
    @DeleteMapping("/cleanup")
    public ResultVo cleanup(){
        int count = selectSeatService.cleanupCompleted();
        return ResultUtils.success("清理成功，共删除" + count + "条记录");
    }
}
