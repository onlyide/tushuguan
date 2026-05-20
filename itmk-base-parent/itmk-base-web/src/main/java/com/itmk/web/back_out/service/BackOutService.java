package com.itmk.web.back_out.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.itmk.web.back_out.entity.BackOut;

import java.util.List;

/**
 * <p>
 *  服务类
 * </p>
 *

 */
public interface BackOutService extends IService<BackOut> {
    List<BackOut> getBackList(Integer stuId);
}
