package com.itmk.web.back_out.service.impl;

import com.itmk.web.back_out.entity.BackOut;
import com.itmk.web.back_out.mapper.BackOutMapper;
import com.itmk.web.back_out.service.BackOutService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * <p>
 *  服务实现类
 * </p>
 *

 */
@Service
public class BackOutServiceImpl extends ServiceImpl<BackOutMapper, BackOut> implements BackOutService {

    @Override
    public List<BackOut> getBackList(Integer stuId) {
        return this.baseMapper.getBackList(stuId);
    }
}
