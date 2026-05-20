package com.itmk.web.back_out.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.itmk.web.back_out.entity.BackOut;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * <p>
 *  Mapper 接口
 * </p>
 *
 */
public interface BackOutMapper extends BaseMapper<BackOut> {
    List<BackOut> getBackList(@Param("stuId") Integer stuId);
}
