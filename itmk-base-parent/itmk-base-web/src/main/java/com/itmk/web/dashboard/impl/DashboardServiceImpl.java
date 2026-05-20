package com.itmk.web.dashboard.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.itmk.web.back_out.entity.BackOut;
import com.itmk.web.back_out.service.BackOutService;
import com.itmk.web.dashboard.ActivityItem;
import com.itmk.web.dashboard.DashboardItem;
import com.itmk.web.dashboard.DashboardService;
import com.itmk.web.dashboard.DashboardVo;
import com.itmk.web.room.entity.Room;
import com.itmk.web.room.service.RoomService;
import com.itmk.web.room_seat.entity.RoomSeat;
import com.itmk.web.room_seat.service.RoomSeatService;
import com.itmk.web.select_seat.entity.SelectSeat;
import com.itmk.web.select_seat.service.SelectSeatService;
import com.itmk.web.sys_student.entity.SysStudent;
import com.itmk.web.sys_student.service.SysStudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

/**
 * 大屏数据服务实现类
 */
@Service
public class DashboardServiceImpl implements DashboardService {

    @Autowired
    private SelectSeatService selectSeatService;

    @Autowired
    private RoomSeatService roomSeatService;

    @Autowired
    private BackOutService backOutService;

    @Autowired
    private SysStudentService sysStudentService;

    @Autowired
    private RoomService roomService;

    /**
     * 获取实时统计数据
     */
    @Override
    public DashboardVo getRealTimeStats() {
        DashboardVo vo = new DashboardVo();
        LocalDateTime now = LocalDateTime.now();
        LocalDate today = now.toLocalDate();

        // 今日预约数（状态1=已预约）
        QueryWrapper<SelectSeat> orderQuery = new QueryWrapper<>();
        orderQuery.lambda().eq(SelectSeat::getStatus, "1")
                .likeRight(SelectSeat::getOrderTime, today);
        vo.setTodayOrder((int) selectSeatService.count(orderQuery));

        // 当前在座人数（use_status=1 表示使用中）
        QueryWrapper<SelectSeat> seatQuery = new QueryWrapper<>();
        seatQuery.lambda().eq(SelectSeat::getUseStatus, "1");
        vo.setCurrentSeat((int) selectSeatService.count(seatQuery));

        // 总座位数
        vo.setTotalSeat((int) roomSeatService.count());

        // 使用率
        int total = vo.getTotalSeat();
        int used = vo.getCurrentSeat();
        vo.setUsageRate(total > 0 ? Math.round((double) used / total * 100 * 100) / 100.0 : 0.0);

        // 本月违约次数（状态4=漏签退）
        QueryWrapper<BackOut> violationQuery = new QueryWrapper<>();
        String currentMonth = today.getYear() + "-" + String.format("%02d", today.getMonthValue());
        violationQuery.lambda().eq(BackOut::getStatus, "4")
                .likeRight(BackOut::getCreateTime, currentMonth);
        vo.setMonthViolation((int) backOutService.count(violationQuery));

        // 今日签到数（status 1=正常签到 或 2=迟到）
        QueryWrapper<BackOut> signQuery = new QueryWrapper<>();
        signQuery.lambda().in(BackOut::getStatus, "1", "2")
                .likeRight(BackOut::getCreateTime, today);
        vo.setTodaySign((int) backOutService.count(signQuery));

        // 今日签退数（status 3=正常签退 或 4=漏签退）
        QueryWrapper<BackOut> signOutQuery = new QueryWrapper<>();
        signOutQuery.lambda().in(BackOut::getStatus, "3", "4")
                .likeRight(BackOut::getCreateTime, today);
        vo.setTodaySignOut((int) backOutService.count(signOutQuery));

        return vo;
    }

    /**
     * 获取本周预约趋势
     */
    @Override
    public List<DashboardItem> getWeekTrend() {
        List<DashboardItem> list = new ArrayList<>();
        LocalDate today = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM-dd");

        String[] weekDays = {"周一", "周二", "周三", "周四", "周五", "周六", "周日"};

        for (int i = 6; i >= 0; i--) {
            LocalDate date = today.minusDays(i);

            QueryWrapper<SelectSeat> query = new QueryWrapper<>();
            query.lambda().likeRight(SelectSeat::getOrderTime, date);

            long count = selectSeatService.count(query);
            list.add(new DashboardItem(weekDays[(date.getDayOfWeek().getValue() - 1)], (int) count));
        }

        return list;
    }

    /**
     * 获取阅览室使用率
     */
    @Override
    public List<DashboardItem> getRoomUsage() {
        List<DashboardItem> list = new ArrayList<>();

        // 获取所有阅览室
        List<Room> rooms = roomService.list();

        // 获取当前在座的预约记录
        QueryWrapper<SelectSeat> currentQuery = new QueryWrapper<>();
        currentQuery.lambda().eq(SelectSeat::getUseStatus, "1");
        List<SelectSeat> currentSeats = selectSeatService.list(currentQuery);

        // 统计每个阅览室的使用率
        for (Room room : rooms) {
            Integer roomId = room.getRoomId();

            // 该阅览室总座位数
            QueryWrapper<RoomSeat> totalQuery = new QueryWrapper<>();
            totalQuery.lambda().eq(RoomSeat::getRoomId, roomId);
            int total = (int) roomSeatService.count(totalQuery);

            // 该阅览室当前使用座位数
            long used = currentSeats.stream()
                    .filter(s -> roomId.equals(s.getRoomId()))
                    .count();

            // 计算使用率（百分比）
            int usageRate = total > 0 ? (int) Math.round((double) used / total * 100) : 0;

            // 使用真实阅览室名称
            String roomName = room.getRoomName() != null ? room.getRoomName() : "阅览室" + roomId;
            list.add(new DashboardItem(roomName, usageRate));
        }

        // 按使用率排序，取前5
        list.sort((a, b) -> b.getValue() - a.getValue());
        if (list.size() > 5) {
            list = list.subList(0, 5);
        }

        return list;
    }

    /**
     * 获取最近活动
     */
    @Override
    public List<ActivityItem> getRecentActivity() {
        List<ActivityItem> list = new ArrayList<>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm");

        // 获取最近的预约记录
        QueryWrapper<SelectSeat> orderQuery = new QueryWrapper<>();
        orderQuery.lambda().orderByDesc(SelectSeat::getOrderTime).last("limit 5");
        List<SelectSeat> orders = selectSeatService.list(orderQuery);

        for (SelectSeat order : orders) {
            ActivityItem item = new ActivityItem();
            item.setType("order");
            item.setStuName(getStuName(order.getStuId()));
            item.setMessage("预约了座位");
            item.setTime(order.getOrderTime().format(formatter));
            list.add(item);
        }

        // 获取最近的签到记录
        QueryWrapper<BackOut> signQuery = new QueryWrapper<>();
        signQuery.lambda().orderByDesc(BackOut::getCreateTime).last("limit 5");
        List<BackOut> signs = backOutService.list(signQuery);

        for (BackOut sign : signs) {
            ActivityItem item = new ActivityItem();
            item.setType("sign");
            item.setStuName(getStuName(sign.getStuId()));
            item.setMessage("签到成功");
            item.setTime(sign.getCreateTime().format(formatter));
            list.add(item);
        }

        // 合并排序（按时间倒序）
        list.sort((a, b) -> b.getTime().compareTo(a.getTime()));

        return list.size() > 10 ? list.subList(0, 10) : list;
    }

    /**
     * 获取座位状态分布
     */
    @Override
    public List<DashboardItem> getSeatStatus() {
        List<DashboardItem> list = new ArrayList<>();

        // 已使用的座位数（use_status=1）
        QueryWrapper<SelectSeat> usedQuery = new QueryWrapper<>();
        usedQuery.lambda().eq(SelectSeat::getUseStatus, "1");
        int usedCount = (int) selectSeatService.count(usedQuery);

        // 总座位数
        int totalSeat = (int) roomSeatService.count();

        // 空闲
        int available = totalSeat - usedCount;
        list.add(new DashboardItem("空闲", available));
        list.add(new DashboardItem("已使用", usedCount));

        return list;
    }

    /**
     * 根据学生ID获取学生姓名
     */
    private String getStuName(Integer stuId) {
        if (stuId == null) return "匿名用户";
        SysStudent student = sysStudentService.getById(stuId);
        return student != null ? student.getStuName() : "用户" + stuId;
    }
}
