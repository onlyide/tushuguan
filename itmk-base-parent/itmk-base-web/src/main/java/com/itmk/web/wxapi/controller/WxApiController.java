package com.itmk.web.wxapi.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.itmk.utils.ResultUtils;
import com.itmk.utils.ResultVo;
import com.itmk.web.back_out.entity.BackOut;
import com.itmk.web.back_out.service.BackOutService;
import com.itmk.web.notice.entity.Notice;
import com.itmk.web.notice.service.NoticeService;
import com.itmk.web.room.entity.Room;
import com.itmk.web.room.entity.RoomPage;
import com.itmk.web.room.service.RoomService;
import com.itmk.web.room_category.entity.RoomCategory;
import com.itmk.web.room_category.service.RoomCategoryService;
import com.itmk.web.room_seat.entity.RoomSeat;
import com.itmk.web.room_seat.service.RoomSeatService;
import com.itmk.web.select_seat.entity.SelectSeat;
import com.itmk.web.select_seat.entity.SignParm;
import com.itmk.web.select_seat.service.SelectSeatService;
import com.itmk.web.sys_class.entity.SysClass;
import com.itmk.web.sys_class.service.SysClassService;
import com.itmk.web.sys_lost.entity.SysLost;
import com.itmk.web.sys_lost.service.SysLostService;
import com.itmk.web.sys_student.entity.SysStudent;
import com.itmk.web.sys_student.service.SysStudentService;
import com.itmk.web.sys_suggestion.entity.SysSuggestion;
import com.itmk.web.sys_suggestion.service.SysSuggestionService;
import com.itmk.web.wxapi.entity.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * @Author java实战基地
 * @Version 2383404558
 */
@RestController
@RequestMapping("/wxapi/allApi")
public class WxApiController {
    @Autowired
    private RoomCategoryService roomCategoryService;
    @Autowired
    private RoomService roomService;
    @Autowired
    private SysLostService sysLostService;
    @Autowired
    private NoticeService noticeService;
    @Autowired
    private SysStudentService sysStudentService;
    @Autowired
    private SysClassService sysClassService;
    @Autowired
    private SelectSeatService selectSeatService;
    @Autowired
    private RoomSeatService roomSeatService;
    @Autowired
    private BackOutService backOutService;
    @Autowired
    private SysSuggestionService sysSuggestionService;


    /**
     * 获取首页公告列表（最新3条）
     * @return ResultVo 包含公告列表的结果对象
     */
    @GetMapping("/getHomeNoticeList")
    public ResultVo getHomeNoticeList(){
        QueryWrapper<Notice> query = new QueryWrapper<>();
        query.lambda().orderByDesc(Notice::getCreateTime).last(" limit 3");
        List<Notice> list = noticeService.list(query);
        return ResultUtils.success("查询成功",list);
    }


    /**
     * 获取最受欢迎阅览室统计
     * @return ResultVo 包含阅览室预约次数统计的结果对象
     */
    @GetMapping("/getHotRoom")
    public ResultVo getHotRoom(){
        List<EchartsItem> list = selectSeatService.getHotRoom();
        return ResultUtils.success("查询成功",list);
    }


    /**
     * 获取每月预约总数统计
     * @return ResultVo 包含每月预约统计的结果对象
     */
    @GetMapping("/getTotalMonth")
    public ResultVo getTotalMonth(){
        List<EchartsItem> category = selectSeatService.getTotalMonth();
        //组装数据
        Echart echart = new Echart();
        List<String> names = new ArrayList<>();
        List<Integer> values = new ArrayList<>();
        if(category.size()>0){
            for (int i=0;i<category.size();i++){
                names.add(category.get(i).getName());
                values.add(category.get(i).getValue());
            }
        }
        echart.setNames(names);
        echart.setValues(values);
        return ResultUtils.success("查询成功",echart);
    }
    /**
     * 获取首页统计数据（班级总数、学生总数、阅览室总数、反馈总数）
     * @return ResultVo 包含统计结果的结果对象
     */
    @GetMapping("/getTotal")
    public ResultVo getTotal(){
        TotalVo totalVo = new TotalVo();
        //班级总数
        int classCount = sysClassService.count();
        totalVo.setClassCount(classCount);
        //学生总数
        int stuCount = sysStudentService.count();
        totalVo.setStuCount(stuCount);
        //预览室总数
        int roomCount = roomService.count();
        totalVo.setRoomCount(roomCount);
        //反馈总数
        int suggestionCount = sysSuggestionService.count();
        totalVo.setSuggestCount(suggestionCount);
        return ResultUtils.success("查询成功",totalVo);
    }


    /**
     * 修改学生密码
     * @param parm 修改密码参数（包含用户ID、旧密码、新密码）
     * @return ResultVo 修改结果
     */
    @PostMapping("/updatePassword")
    public ResultVo updatePassword(@RequestBody UpdatePasswordParm parm){
        //根据id查询学生信息
        SysStudent student = sysStudentService.getById(parm.getUserId());
        if(!parm.getOldPassword().equals(student.getPassword())){
            return ResultUtils.error("原密码不正确!");
        }
        SysStudent sysStudent = new SysStudent();
        sysStudent.setStuId(parm.getUserId());
        sysStudent.setPassword(parm.getPassword());
        if(sysStudentService.updateById(sysStudent)){
            return ResultUtils.success("修改成功!");
        }
        return ResultUtils.error("修改失败!");
    }


    /**
     * 新增意见反馈
     * @param sysSuggestion 意见反馈实体
     * @return ResultVo 新增结果
     */
    @PostMapping("/addSuggestion")
    public ResultVo addSuggestion(@RequestBody SysSuggestion sysSuggestion){
        sysSuggestion.setCreateTime(LocalDateTime.now());
        if(sysSuggestionService.save(sysSuggestion)){
            return ResultUtils.success("新增成功!");
        }
        return ResultUtils.error("新增失败!");
    }


    /**
     * 查询我的签到/签退历史记录
     * @param parm 查询参数（包含学生ID、分页信息）
     * @return ResultVo 包含历史记录列表的结果对象
     */
    @GetMapping("/getMySeatHistryList")
    public ResultVo getMySeatHistryList(SeatListParm parm){
        IPage<BackOut> page = new Page<>(parm.getCurrentPage(),parm.getPageSize());
        QueryWrapper<BackOut> query = new QueryWrapper<>();
        query.lambda().eq(BackOut::getStuId,parm.getStuId()).orderByDesc(BackOut::getOrderTime);
        IPage<BackOut> list = backOutService.page(page,query);
        return ResultUtils.success("查询成功",list);
    }

    /**
     * 签退操作
     * 判断当前时间是否在关门时间之前，决定是正常签退还是漏签退
     * @param signParm 签退参数（包含预约ID、签退状态）
     * @return ResultVo 签退结果
     */
    @PostMapping("/signOut")
    public ResultVo signOut(@RequestBody SignParm signParm){
        //判断签退时间，是否在关门时间之前
        SelectSeat selectSeat = selectSeatService.getById(signParm.getSelectId());
        //查询图书馆关门时间
        Room room = roomService.getById(selectSeat.getRoomId());
        //获取预约时间
        LocalDateTime seatOrderTime = selectSeat.getOrderTime();
        //获取预约时间的 年 月 日
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
        String format = seatOrderTime.format(formatter);
        //获取关门时间 时分秒
        DateTimeFormatter hourFormatter = DateTimeFormatter.ofPattern("HH:mm:ss");
        String formattedTime = room.getEndTime().format(hourFormatter);
        // 预约时间  年 月 日 + 关门时间  时分秒 = 关店时间
        String colseString = format + " " + formattedTime;
        DateTimeFormatter colseForm = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        //得到关店时间
        LocalDateTime closeTime = LocalDateTime.parse(colseString, colseForm);

        LocalDateTime currentTime = LocalDateTime.now();

        if(currentTime.isBefore(closeTime) || currentTime.isEqual(closeTime)){ //关门时间之前：正常签退
            signParm.setStatus("3");
            selectSeatService.signOut(signParm);
            return ResultUtils.success("签退成功！");
        }else{ //漏签: 超时签退
            signParm.setStatus("4");
            signParm.setLastTime(closeTime);
            selectSeatService.signOut(signParm);
            return ResultUtils.success("签退成功【漏签退】！");
        }

    }


    /**
     * 签到操作
     * 判断当前时间是否在预约时间范围内，决定是正常签到、迟到签到还是未到签到时间
     * @param signParm 签到参数（包含预约ID、签到状态）
     * @return ResultVo 签到结果
     */
    @PostMapping("/sign")
    public ResultVo sign(@RequestBody SignParm signParm){
        //判断是否在预约时间开始前半小时内
        LocalDateTime currentTime = LocalDateTime.now();
        SelectSeat seat = selectSeatService.getById(signParm.getSelectId());
        LocalDateTime firstTime = seat.getFirstTime();
        LocalDateTime lastTime = seat.getLastTime();
        if(currentTime.isBefore(firstTime)){ //未到签到时间
            return ResultUtils.error("未到签到时间，不能签到！");
        }else if(currentTime.isAfter(lastTime)){ //迟到签到
            signParm.setStatus("2");
            selectSeatService.signSeat(signParm);
            return ResultUtils.success("迟到签到！");
        }else{ //时间范围内签到
            signParm.setStatus("1");
            selectSeatService.signSeat(signParm);
            return ResultUtils.success("签到成功！");
        }

    }


    /**
     * 取消预约
     * 将预约状态更新为"已取消"(4)，并将座位使用状态设为"未使用"(0)
     * @param selectSeat 预约实体（包含预约ID）
     * @return ResultVo 取消结果
     */
    @PostMapping("/cancel")
    public ResultVo cancel(@RequestBody SelectSeat selectSeat){
        UpdateWrapper<SelectSeat> updateWrapper = new UpdateWrapper<>();
        updateWrapper.lambda().set(SelectSeat::getStatus,"4").set(SelectSeat::getUseStatus,"0")
                .eq(SelectSeat::getSelectId,selectSeat.getSelectId());
        if(selectSeatService.update(updateWrapper)){
            return ResultUtils.success("取消成功!");
        }
        return ResultUtils.error("取消失败!");
    }


    /**
     * 查询我的预约列表
     * @param parm 查询参数（包含学生ID、分页信息）
     * @return ResultVo 包含预约列表的结果对象
     */
    @GetMapping("/getMySeatList")
    public ResultVo getMySeatList(SeatListParm parm){
        IPage<SelectSeat> page = new Page<>(parm.getCurrentPage(),parm.getPageSize());
        QueryWrapper<SelectSeat> query = new QueryWrapper<>();
        query.lambda().eq(SelectSeat::getStuId,parm.getStuId()).orderByDesc(SelectSeat::getOrderTime);
        IPage<SelectSeat> list = selectSeatService.page(page,query);
        return ResultUtils.success("查询成功",list);
    }

    /**
     * 根据ID查询学生信息
     * @param stuId 学生ID
     * @return ResultVo 包含学生信息的结果对象
     */
    @GetMapping("/getStuById")
    public ResultVo getStuById(Integer stuId){
        SysStudent student = sysStudentService.getById(stuId);
        return ResultUtils.success("查询成功",student);
    }

    /**
     * 更新学生信息
     * @param student 学生实体（包含学生ID和要更新的字段）
     * @return ResultVo 更新结果
     */
    @PostMapping("/updateStuById")
    public ResultVo updateStuById(@RequestBody SysStudent student){
        if(sysStudentService.updateById(student)){
            return ResultUtils.success("修改成功");
        }
        return ResultUtils.error("修改失败");
    }

    /**
     * 获取小程序首页阅览室分类数据
     * @return ResultVo 包含阅览室分类列表的结果对象
     */
    @GetMapping("/getIndexCategory")
    public ResultVo getIndexCategory(){
        QueryWrapper<RoomCategory> query = new QueryWrapper<>();
        query.lambda().orderByAsc(RoomCategory::getOrderNum);
        List<RoomCategory> list = roomCategoryService.list(query);
        return ResultUtils.success("查询成功",list);
    }


    /**
     * 获取小程序首页阅览室列表（分页）
     * @param parm 查询参数（包含分类ID、分页信息）
     * @return ResultVo 包含阅览室列表的结果对象
     */
    @GetMapping("/getIndex")
    public ResultVo getIndex(RoomPage parm){
        IPage<Room> list = roomService.getIndexList(parm);
        return ResultUtils.success("查询成功",list);
    }


    /**
     * 获取失物招领列表（分页）
     * @param parm 查询参数（包含类型、分页信息）
     * @return ResultVo 包含失物招领列表的结果对象
     */
    @GetMapping("/getLostList")
    public ResultVo getLostList(LostParm parm){
        //构造分页对象
        IPage<SysLost> page = new Page<>(parm.getCurrentPage(),parm.getPageSize());
        //构造查询条件
        QueryWrapper<SysLost> query = new QueryWrapper<>();
        query.lambda().eq(SysLost::getType,parm.getType())
                .eq(SysLost::getStatus,"0")
                .orderByDesc(SysLost::getCteateTime);
        IPage<SysLost> list = sysLostService.page(page, query);
        return ResultUtils.success("查询成功",list);
    }

    /**
     * 获取公告列表（分页）
     * @param parm 查询参数（包含分页信息）
     * @return ResultVo 包含公告列表的结果对象
     */
    @GetMapping("/getNoticeList")
    public ResultVo getNoticeList(LostParm parm){
        //构造分页对象
        IPage<Notice> page = new Page<>(parm.getCurrentPage(),parm.getPageSize());
        //构造查询条件
        QueryWrapper<Notice> query = new QueryWrapper<>();
                query.lambda().orderByDesc(Notice::getCreateTime);
        IPage<Notice> list = noticeService.page(page, query);
        return ResultUtils.success("查询成功",list);
    }

    /**
     * 小程序登录接口
     * 根据学号和密码验证用户身份
     * @param student 学生实体（包含学号、密码）
     * @return ResultVo 包含登录结果和学生ID的结果对象
     */
    @PostMapping("/login")
    public ResultVo login(@RequestBody SysStudent student){
        QueryWrapper<SysStudent> query = new QueryWrapper<>();
        query.lambda().eq(SysStudent::getStuNum,student.getStuNum())
                .eq(SysStudent::getPassword,student.getPassword());
        SysStudent one = sysStudentService.getOne(query);
        if(one == null){
            return ResultUtils.error("账号或密码错误!");
        }
        return ResultUtils.success("登录成功",one.getStuId());
    }
    /**
     * 获取班级下拉列表
     * 用于注册页面选择班级
     * @return ResultVo 包含班级列表的结果对象
     */
    @GetMapping("/getClassesList")
    public ResultVo getClassesList(){
        QueryWrapper<SysClass> query = new QueryWrapper<>();
        query.lambda().orderByDesc(SysClass::getOrderNum);
        List<SysClass> list = sysClassService.list(query);
        //返回的组装数据
        List<ClassVo> classVoList = new ArrayList<>();
        Optional.ofNullable(list).orElse(new ArrayList<>())
                .stream()
                .forEach(item ->{
                    ClassVo vo  =  new ClassVo();
                    vo.setClassId(item.getClassId());
                    vo.setName(item.getClassName());
                    classVoList.add(vo);
                });
        return ResultUtils.success("查询成功",classVoList);
    }

    /**
     * 学生注册接口
     * 验证学生是否存在于系统中，若存在则更新密码
     * @param parm 注册参数（包含班级ID、学号、密码）
     * @return ResultVo 注册结果
     */
    @PostMapping("/register")
    public ResultVo register(@RequestBody RegisterParm parm){
        //查询学生是否存在
        QueryWrapper<SysStudent> query = new QueryWrapper<>();
        query.lambda().eq(SysStudent::getClassId,parm.getClassId())
                .eq(SysStudent::getStuNum,parm.getStuNum());
        SysStudent one = sysStudentService.getOne(query);
        if(one == null){
            return ResultUtils.error("您不是本校学生，不能注册!");
        }
        //更新密码
        UpdateWrapper<SysStudent> up = new UpdateWrapper<>();
        up.lambda().set(SysStudent::getPassword,parm.getPassword())
                .eq(SysStudent::getStuId,one.getStuId());
        if(sysStudentService.update(up)){
            return ResultUtils.success("注册成功!");
        }
        return ResultUtils.error("注册失败!");
    }

    /**
     * 预约座位保存
     * 包含以下逻辑：
     * 1. 检查当月违约记录是否超过3次
     * 2. 检查是否存在未签到/签退的预约
     * 3. 检查预约时间是否在营业时间范围内
     * 4. 检查座位是否已被使用
     * 5. 保存预约记录
     * @param selectSeat 预约实体（包含学生ID、座位ID、阅览室ID、预约时间等）
     * @return ResultVo 预约结果
     */
    @PostMapping("/selectSeatSave")
    public ResultVo selectSeatSave(@RequestBody SelectSeat selectSeat){
        //查询当月违约记录是否超过3次
        List<BackOut> backList = backOutService.getBackList(selectSeat.getStuId());
        if(backList.size() >=3){
            return ResultUtils.error("本月已违约3次，无法预约座位！");
        }
        //判断是否有未签到和签退的预约
        QueryWrapper<SelectSeat> queryStatus = new QueryWrapper<>();
        String[] statusin = {"1","2"};
        queryStatus.lambda().eq(SelectSeat::getStuId,selectSeat.getStuId()).in(SelectSeat::getStatus,statusin);
        List<SelectSeat> list = selectSeatService.list(queryStatus);
        if(!list.isEmpty()){
            return ResultUtils.error("您存在未签到或者签退的预约，请先签到或者签退!");
        }
        //判断预约时间是否在营业时间范围内
        LocalDateTime seatOrderTime = selectSeat.getOrderTime();
        // 获取阅览室的关门时间
        Room room = roomService.getById(selectSeat.getRoomId());
        // 组合：预约日期 + 阅览室关门时间
        LocalDateTime roomEndDateTime = seatOrderTime.toLocalDate().atTime(room.getEndTime());
        if(seatOrderTime.isBefore(selectSeat.getBeginTime()) || seatOrderTime.isAfter(roomEndDateTime)){
            return ResultUtils.error("预约时间不在营业时间范围内！");
        }
        //根据roomId和seatId判断是否已经被使用
        QueryWrapper<SelectSeat> query = new QueryWrapper<>();
        query.lambda().eq(SelectSeat::getRoomId,selectSeat.getRoomId())
                .eq(SelectSeat::getSeatId,selectSeat.getSeatId())
                .eq(SelectSeat::getUseStatus,"1");
        SelectSeat one = selectSeatService.getOne(query);
        if(one != null){
            return ResultUtils.error("【"+selectSeat.getSeatName()+"】座位已经被预约使用");
        }
        //预约时间
        LocalDateTime orderTime = selectSeat.getOrderTime();
        //设置最早签到时间
        selectSeat.setFirstTime(orderTime.minusMinutes(30));
        //设置最迟签到时间
        selectSeat.setLastTime(orderTime.plusMinutes(30));

        selectSeat.setUseStatus("1");
        selectSeat.setStatus("1");
        if(selectSeatService.save(selectSeat)){
            return ResultUtils.success("预约成功!");
        }
        return ResultUtils.error("预约失败!");
    }

    /**
     * 查询阅览室座位列表
     * 标记已被使用的座位
     * @param roomId 阅览室ID
     * @return ResultVo 包含座位列表的结果对象
     */
    @GetMapping("/getSeatList")
    public ResultVo getSeatList(Integer roomId){
        //查询预览室下面的所有座位
        QueryWrapper<RoomSeat> query = new QueryWrapper<>();
        query.lambda().eq(RoomSeat::getRoomId,roomId);
        List<RoomSeat> seatList = roomSeatService.list(query);
        //查询预览室下面被使用的座位
        QueryWrapper<SelectSeat> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(SelectSeat::getUseStatus,"1");
        List<SelectSeat> list = selectSeatService.list(queryWrapper);
        if(list.size() > 0){
            for (int i = 0;i<list.size();i++){
                for (int j =0;j<seatList.size();j++){
                    //查询哪些座位被选了
                    if(list.get(i).getSeatId().equals(seatList.get(j).getSeatId())){
                        seatList.get(j).setHasSelect("1");
                        seatList.get(j).setSelect(true);
                    }
                }
            }
        }
        return ResultUtils.success("查询成功",seatList);
    }
}
