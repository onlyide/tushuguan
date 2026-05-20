package com.itmk.web.notice.controller;


import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.itmk.utils.ResultUtils;
import com.itmk.utils.ResultVo;
import com.itmk.web.notice.entity.Notice;
import com.itmk.web.notice.entity.NoticeParm;
import com.itmk.web.notice.service.NoticeService;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

/**
 * <p>
 *  前端控制器
 * </p>
 *

 */
@RestController
@RequestMapping("/api/notice")
public class NoticeController {
    @Autowired
    private NoticeService noticeService;

    //新增
    @PostMapping
    public ResultVo add(@RequestBody Notice notice){
        notice.setCreateTime(new Date());
        if(noticeService.save(notice)){
            return ResultUtils.success("新增成功!");
        }
        return ResultUtils.error("新增失败！");
    }

    //编辑
    @PutMapping
    public ResultVo edit(@RequestBody Notice notice){
        if(noticeService.updateById(notice)){
            return ResultUtils.success("编辑成功!");
        }
        return ResultUtils.error("编辑失败！");
    }

    //编辑
    @DeleteMapping("/{noticeId}")
    public ResultVo delete(@PathVariable Integer noticeId){
        if(noticeService.removeById(noticeId)){
            return ResultUtils.success("删除成功!");
        }
        return ResultUtils.error("删除失败！");
    }

    //列表
    @GetMapping("/list")
    public ResultVo list(NoticeParm parm){
        //构造分页对象
        IPage<Notice> page = new Page<>(parm.getCurrentPage(),parm.getPageSize());
        //构造查询条件
        QueryWrapper<Notice> query = new QueryWrapper<>();
        query.lambda().like(StringUtils.isNotEmpty(parm.getNoticeTitle()),Notice::getNoticeTitle,parm.getNoticeTitle())
                .eq(StringUtils.isNotEmpty(parm.getCagegoryId()),Notice::getCagegoryId,parm.getCagegoryId())
                .orderByDesc(Notice::getCreateTime);
        IPage<Notice> list = noticeService.page(page, query);
        return ResultUtils.success("查询成功",list);
    }

}

