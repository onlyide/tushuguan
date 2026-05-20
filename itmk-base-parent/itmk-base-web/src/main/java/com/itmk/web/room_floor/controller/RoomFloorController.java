package com.itmk.web.room_floor.controller;


import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.itmk.utils.ResultUtils;
import com.itmk.utils.ResultVo;
import com.itmk.web.room_floor.entity.FloorPage;
import com.itmk.web.room_floor.entity.RoomFloor;
import com.itmk.web.room_floor.service.RoomFloorService;
import com.itmk.web.sys_major.entity.SelectMajor;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * <p>
 *  前端控制器
 * </p>
 *

 */
@RestController
@RequestMapping("/api/roomFloor")
public class RoomFloorController {
    @Autowired
    private RoomFloorService roomFloorService;

    //新增
    @PostMapping
    public ResultVo add(@RequestBody RoomFloor roomFloor){
        if(roomFloorService.save(roomFloor)){
            return ResultUtils.success("新增成功!");
        }
        return ResultUtils.error("新增失败!");
    }

    //编辑
    @PutMapping
    public ResultVo edit(@RequestBody RoomFloor roomFloor){
        if(roomFloorService.updateById(roomFloor)){
            return ResultUtils.success("编辑成功!");
        }
        return ResultUtils.error("编辑失败!");
    }

    //删除
    @DeleteMapping("/{floorId}")
    public ResultVo delete(@PathVariable("floorId") Integer floorId){
        if(roomFloorService.removeById(floorId)){
            return ResultUtils.success("删除成功!");
        }
        return ResultUtils.error("删除失败!");
    }

    //列表
    @GetMapping("/list")
    public ResultVo list(FloorPage parm){
        //构造分页对象
        IPage<RoomFloor> page = new Page<>(parm.getCurrentPage(),parm.getPageSize());
        //构造查询条件
        QueryWrapper<RoomFloor> query = new QueryWrapper<>();
        query.lambda().like(StringUtils.isNotEmpty(parm.getFloorName()),RoomFloor::getFloorName,parm.getFloorName())
                .orderByDesc(RoomFloor::getOrderNum);
        IPage<RoomFloor> list = roomFloorService.page(page, query);
        return ResultUtils.success("查询成功",list);
    }

    //楼层下拉数据
    @GetMapping("/select")
    public ResultVo select(){
        List<RoomFloor> list = roomFloorService.list();
        List<SelectMajor> selectMajors = new ArrayList<>();
        Optional.ofNullable(list).orElse(new ArrayList<>())
                .stream()
                .forEach(item ->{
                    SelectMajor major = new SelectMajor();
                    major.setLabel(item.getFloorName());
                    major.setValue(item.getFloorId());
                    selectMajors.add(major);
                });
        return ResultUtils.success("查询成功",selectMajors);
    }
}

