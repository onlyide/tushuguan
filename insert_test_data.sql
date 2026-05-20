-- ============================================
-- 图书馆座位预约系统 - 测试数据插入脚本
-- 执行前请确保数据库已连接: self_study_room
-- ============================================

-- 设置当前数据库
USE self_study_room;

-- ============================================
-- 第一步：查看现有数据（可选，用于确认）
-- ============================================

-- 查看阅览室列表
-- SELECT room_id, room_name, seat_row, seat_column, (seat_row * seat_column) as total_seats FROM room;

-- 查看学生列表
-- SELECT stu_id, stu_name, stu_num FROM sys_student LIMIT 10;

-- 查看座位列表
-- SELECT seat_id, room_id, seat_name, seat_row, seat_column FROM room_seat LIMIT 20;

-- ============================================
-- 第二步：清理旧的测试数据（可选）
-- ============================================

-- 删除今天的测试预约记录（谨慎执行）
-- DELETE FROM select_seat WHERE DATE(order_time) = CURDATE();
-- DELETE FROM back_out WHERE DATE(create_time) = CURDATE();

-- ============================================
-- 第三步：插入今日预约记录
-- ============================================

-- 预约记录说明：
-- status: 1=已预约, 2=已签到, 3=已签退, 4=已取消
-- use_status: 0=未使用, 1=使用中

INSERT INTO select_seat 
(stu_id, seat_id, room_id, status, use_status, order_time, first_time, last_time, seat_name, room_name, floor_name, deleted) 
VALUES 
-- 墨香阁 (room_id=18) - 3条预约，2条已签到（在座）
(1, 1, 18, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -30 MINUTE), DATE_ADD(NOW(), INTERVAL 30 MINUTE), '1排1座', '墨香阁', '图书馆3层', 0),
(2, 2, 18, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -25 MINUTE), DATE_ADD(NOW(), INTERVAL 35 MINUTE), '1排2座', '墨香阁', '图书馆3层', 0),
(3, 3, 18, '1', '0', NOW(), DATE_ADD(NOW(), INTERVAL 10 MINUTE), DATE_ADD(NOW(), INTERVAL 70 MINUTE), '2排1座', '墨香阁', '图书馆3层', 0),

-- 知微堂 (room_id=19) - 2条预约，1条已签到
(4, 50, 19, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -20 MINUTE), DATE_ADD(NOW(), INTERVAL 40 MINUTE), '1排1座', '知微堂', '图书馆4层', 0),
(5, 51, 19, '1', '0', NOW(), DATE_ADD(NOW(), INTERVAL 15 MINUTE), DATE_ADD(NOW(), INTERVAL 75 MINUTE), '1排2座', '知微堂', '图书馆4层', 0),

-- 揽星书苑 (room_id=20) - 3条预约，2条已签到
(6, 100, 20, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -40 MINUTE), DATE_ADD(NOW(), INTERVAL 20 MINUTE), '1排1座', '揽星书苑', '图书馆3层', 0),
(7, 101, 20, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -35 MINUTE), DATE_ADD(NOW(), INTERVAL 25 MINUTE), '1排2座', '揽星书苑', '图书馆3层', 0),
(8, 102, 20, '1', '0', NOW(), DATE_ADD(NOW(), INTERVAL 5 MINUTE), DATE_ADD(NOW(), INTERVAL 65 MINUTE), '2排1座', '揽星书苑', '图书馆3层', 0),

-- 半亩方塘 (room_id=21) - 2条预约，1条已签到
(9, 150, 21, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -15 MINUTE), DATE_ADD(NOW(), INTERVAL 45 MINUTE), '1排1座', '半亩方塘', '图书馆2层', 0),
(10, 151, 21, '1', '0', NOW(), DATE_ADD(NOW(), INTERVAL 20 MINUTE), DATE_ADD(NOW(), INTERVAL 80 MINUTE), '1排2座', '半亩方塘', '图书馆2层', 0),

-- 启真室 (room_id=22) - 2条预约，1条已签到
(11, 200, 22, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -10 MINUTE), DATE_ADD(NOW(), INTERVAL 50 MINUTE), '1排1座', '启真室', '图书馆3层', 0),
(12, 201, 22, '1', '0', NOW(), DATE_ADD(NOW(), INTERVAL 25 MINUTE), DATE_ADD(NOW(), INTERVAL 85 MINUTE), '1排2座', '启真室', '图书馆3层', 0),

-- 行知阁 (room_id=23) - 2条预约，1条已签到
(13, 250, 23, '1', '1', NOW(), DATE_ADD(NOW(), INTERVAL -50 MINUTE), DATE_ADD(NOW(), INTERVAL 10 MINUTE), '1排1座', '行知阁', '图书馆4层', 0),
(14, 251, 23, '1', '0', NOW(), DATE_ADD(NOW(), INTERVAL 30 MINUTE), DATE_ADD(NOW(), INTERVAL 90 MINUTE), '1排2座', '行知阁', '图书馆4层', 0);

-- ============================================
-- 第四步：插入签到/签退记录到 back_out 表
-- ============================================

-- back_out 状态说明：
-- status: 1=正常签到, 2=迟到签到, 3=正常签退, 4=漏签退

INSERT INTO back_out 
(stu_id, status, room_name, seat_name, order_time, create_time) 
VALUES 
-- 墨香阁签到记录
(1, '1', '墨香阁', '1排1座', NOW(), DATE_ADD(NOW(), INTERVAL -30 MINUTE)),
(2, '1', '墨香阁', '1排2座', NOW(), DATE_ADD(NOW(), INTERVAL -25 MINUTE)),

-- 知微堂签到记录
(4, '1', '知微堂', '1排1座', NOW(), DATE_ADD(NOW(), INTERVAL -20 MINUTE)),

-- 揽星书苑签到记录
(6, '1', '揽星书苑', '1排1座', NOW(), DATE_ADD(NOW(), INTERVAL -40 MINUTE)),
(7, '2', '揽星书苑', '1排2座', NOW(), DATE_ADD(NOW(), INTERVAL -35 MINUTE)), -- 迟到签到

-- 半亩方塘签到记录
(9, '1', '半亩方塘', '1排1座', NOW(), DATE_ADD(NOW(), INTERVAL -15 MINUTE)),

-- 启真室签到记录
(11, '1', '启真室', '1排1座', NOW(), DATE_ADD(NOW(), INTERVAL -10 MINUTE)),

-- 行知阁签到记录
(13, '1', '行知阁', '1排1座', NOW(), DATE_ADD(NOW(), INTERVAL -50 MINUTE));

-- ============================================
-- 第五步：插入一些签退记录（模拟已离开的用户）
-- ============================================

INSERT INTO back_out 
(stu_id, status, room_name, seat_name, order_time, create_time) 
VALUES 
-- 昨天的一些签退记录（用于统计）
(1, '3', '墨香阁', '3排1座', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(2, '3', '知微堂', '2排2座', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(3, '3', '揽星书苑', '1排3座', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),
(4, '4', '半亩方塘', '2排1座', DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)); -- 漏签退（违约）

-- ============================================
-- 第六步：验证插入的数据
-- ============================================

-- 查看今日预约统计
SELECT 
    '今日预约总数' as 统计项,
    COUNT(*) as 数量
FROM select_seat 
WHERE DATE(order_time) = CURDATE()

UNION ALL

SELECT 
    '当前在座人数' as 统计项,
    COUNT(*) as 数量
FROM select_seat 
WHERE use_status = '1' AND DATE(order_time) = CURDATE()

UNION ALL

SELECT 
    '今日签到人数' as 统计项,
    COUNT(*) as 数量
FROM back_out 
WHERE status IN ('1', '2') AND DATE(create_time) = CURDATE()

UNION ALL

SELECT 
    '今日签退人数' as 统计项,
    COUNT(*) as 数量
FROM back_out 
WHERE status IN ('3', '4') AND DATE(create_time) = CURDATE();

-- ============================================
-- 第七步：查看各阅览室使用情况
-- ============================================

SELECT 
    room_name as 阅览室,
    COUNT(*) as 预约数,
    SUM(CASE WHEN use_status = '1' THEN 1 ELSE 0 END) as 在座数
FROM select_seat 
WHERE DATE(order_time) = CURDATE()
GROUP BY room_name
ORDER BY 预约数 DESC;

-- ============================================
-- 脚本执行完成！
-- ============================================
-- 数据说明：
-- - 今日预约：14条
-- - 当前在座：8人（use_status=1）
-- - 今日签到：8次
-- - 今日签退：4次（含1次违约）
-- - 涉及阅览室：墨香阁、知微堂、揽星书苑、半亩方塘、启真室、行知阁
-- ============================================
