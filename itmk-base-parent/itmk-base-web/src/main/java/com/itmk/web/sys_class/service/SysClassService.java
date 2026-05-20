package com.itmk.web.sys_class.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.itmk.web.sys_class.entity.ClassPage;
import com.itmk.web.sys_class.entity.SysClass;
import com.baomidou.mybatisplus.extension.service.IService;

/**
 * <p>
 *  服务类
 * </p>
 *
 * @author java实战基地
 * @since 2023-10-08
 */
public interface SysClassService extends IService<SysClass> {
    IPage<SysClass> getList(ClassPage parm);
}
