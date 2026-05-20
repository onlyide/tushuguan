package com.itmk.web.sys_class.mapper;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.itmk.web.sys_class.entity.SysClass;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Param;

/**
 * <p>
 *  Mapper 接口
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-08
 */
public interface SysClassMapper extends BaseMapper<SysClass> {
    IPage<SysClass> getList(IPage<SysClass> page, @Param("majorId") String majorId,@Param("className") String className,@Param("years") String years);
}
