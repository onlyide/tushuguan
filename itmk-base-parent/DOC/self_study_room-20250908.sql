/*
Navicat MySQL Data Transfer

Source Server         : localhost
Source Server Version : 50730
Source Host           : localhost:3306
Source Database       : self_study_room

Target Server Type    : MYSQL
Target Server Version : 50730
File Encoding         : 65001

Date: 2025-09-08 17:28:44
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for back_out
-- ----------------------------
DROP TABLE IF EXISTS `back_out`;
CREATE TABLE `back_out` (
  `back_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `stu_id` int(11) DEFAULT NULL COMMENT '学生id',
  `status` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '状态: 1:正常签到  2：迟到签到  3：正常签退  4：漏签退',
  `room_name` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '预览室名称',
  `floor_name` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '楼层',
  `seat_name` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '座位名称',
  `order_time` datetime DEFAULT NULL COMMENT '预约时间',
  `last_time` datetime DEFAULT NULL COMMENT '最迟签到时间',
  `create_time` datetime DEFAULT NULL COMMENT '签到、退时间',
  PRIMARY KEY (`back_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of back_out
-- ----------------------------
INSERT INTO `back_out` VALUES ('1', '1', '3', '测试12', '图书馆4层', '1排1列', '2024-01-13 10:00:00', '2024-01-13 10:30:00', '2024-01-23 21:22:16');
INSERT INTO `back_out` VALUES ('2', '1', '3', '测试12', '图书馆4层', '1排1列', '2024-01-13 10:00:00', '2024-01-13 22:40:00', '2024-01-23 21:31:58');
INSERT INTO `back_out` VALUES ('3', '1', '2', '测试12', '图书馆4层', '1排5列', '2024-01-13 08:00:00', '2024-01-13 08:30:00', '2024-01-23 22:15:50');
INSERT INTO `back_out` VALUES ('4', '1', '3', '测试12', '图书馆4层', '1排5列', '2024-01-13 08:00:00', '2024-01-13 22:40:00', '2024-01-23 22:16:00');
INSERT INTO `back_out` VALUES ('5', '1', '2', '测试14', '图书馆3层', '1排4列', '2024-01-13 07:00:00', '2024-01-13 07:30:00', '2024-01-23 23:00:23');
INSERT INTO `back_out` VALUES ('6', '1', '3', '测试14', '图书馆3层', '1排4列', '2024-01-13 07:00:00', '2024-01-13 22:30:00', '2024-01-23 23:00:36');
INSERT INTO `back_out` VALUES ('7', '1', '2', '测试12', '图书馆4层', '1排2列', '2023-10-29 11:00:00', '2023-10-29 11:30:00', '2024-01-23 23:00:43');
INSERT INTO `back_out` VALUES ('8', '1', '4', '测试12', '图书馆4层', '1排2列', '2023-10-29 11:00:00', '2023-10-29 22:40:00', '2024-01-23 23:00:54');
INSERT INTO `back_out` VALUES ('9', '1', '2', '测试6', '图书馆2层', '2排6列', '2024-01-30 09:00:00', '2024-01-30 09:30:00', '2024-01-30 19:39:23');
INSERT INTO `back_out` VALUES ('10', '1', '3', '测试6', '图书馆2层', '2排6列', '2024-01-30 09:00:00', null, '2024-01-30 19:39:32');
INSERT INTO `back_out` VALUES ('11', '1', '1', '测试8', '图书馆4层', '5排4列', '2024-01-30 21:00:00', '2024-01-30 21:30:00', '2024-01-30 20:58:58');
INSERT INTO `back_out` VALUES ('12', '1', '3', '测试8', '图书馆4层', '5排4列', '2024-01-30 21:00:00', null, '2024-01-30 20:59:05');
INSERT INTO `back_out` VALUES ('13', '1', '1', '测试8', '图书馆4层', '5排4列', '2024-01-30 21:00:00', '2024-01-30 21:30:00', '2024-01-30 21:01:05');

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `notice_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '公告id',
  `cagegory_id` int(11) DEFAULT NULL COMMENT '类型id',
  `notice_title` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '公告标题',
  `notice_text` text COLLATE utf8mb4_bin COMMENT '内容',
  `create_time` datetime DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES ('1', '1', '放假通知', 0xE7ABAFE58D88E694BEE58187EFBC8CE59BBEE4B9A6E9A686E6ADA3E5B8B8E5BC80E694BEEFBC8CE697B6E997B4E697A9E4B88A393A3030202D202032313A3030, '2023-10-14 17:32:39');
INSERT INTO `notice` VALUES ('2', '3', '图书馆1楼A001座位上捡到一个华为手机', 0xE59BBEE4B9A6E9A68631E6A5BC41303031E5BAA7E4BD8DE4B88AE68DA1E588B0E4B880E4B8AAE58D8EE4B8BAE6898BE69CBAEFBC8CE8AFB7E4B8A2E5A4B1E4BABAE69DA5E59BBEE4B9A6E9A686E79086E4BABAE59198E8AEA4E9A286EFBC9B, '2023-10-14 17:32:39');
INSERT INTO `notice` VALUES ('4', '3', '台风来临，大家注意躲避', 0xE58FB0E9A38EE9A38EE6B885E689ACE69DA5E4B8B4EFBC8CE5A4A7E5AEB6E6B3A8E6848FE8BAB2E981BFEFBC8CE998B2E6ADA2E8A2ABE590B9E9A39EE58FB0E9A38EE9A38EE6B885E689ACE69DA5E4B8B4EFBC8CE5A4A7E5AEB6E6B3A8E6848FE8BAB2E981BFEFBC8CE998B2E6ADA2E8A2ABE590B9E9A39EE58FB0E9A38EE9A38EE6B885E689ACE69DA5E4B8B4EFBC8CE5A4A7E5AEB6E6B3A8E6848FE8BAB2E981BFEFBC8CE998B2E6ADA2E8A2ABE590B9E9A39E, '2023-10-23 08:00:00');
INSERT INTO `notice` VALUES ('5', '1', '放假通知', 0xE7ABAFE58D88E694BEE58187EFBC8CE59BBEE4B9A6E9A686E6ADA3E5B8B8E5BC80E694BEEFBC8CE697B6E997B4E697A9E4B88A393A3030202D2032313A3030E58FB0E9A38EE9A38EE6B885E689ACE69DA5E4B8B4EFBC8CE5A4A7E5AEB6E6B3A8E6848FE8BAB2E981BFEFBC8CE998B2E6ADA2E8A2ABE590B9E9A39EE58FB0E9A38EE9A38EE6B885E689ACE69DA5E4B8B4EFBC8CE5A4A7E5AEB6E6B3A8E6848FE8BAB2E981BFEFBC8CE998B2E6ADA2E8A2ABE590B9E9A39E, '2023-10-23 08:00:00');
INSERT INTO `notice` VALUES ('6', '2', '放假通知', 0xE7ABAFE58D88E694BEE58187EFBC8CE59BBEE4B9A6E9A686E6ADA3E5B8B8E5BC80E694BEEFBC8CE697B6E997B4E697A9E4B88A393A3030202D2032313A3030E58FB0E9A38EE9A38EE6B885E689ACE69DA5E4B8B4EFBC8CE5A4A7E5AEB6E6B3A8E6848FE8BAB2E981BFEFBC8CE998B2E6ADA2E8A2ABE590B9E9A39EE58FB0E9A38EE9A38EE6B885E689ACE69DA5E4B8B4EFBC8CE5A4A7E5AEB6E6B3A8E6848FE8BAB2E981BFEFBC8CE998B2E6ADA2E8A2ABE590B9E9A39E, '2023-10-23 08:00:00');
INSERT INTO `notice` VALUES ('7', '2', '图书馆开放通知', 0xE7ABAFE58D88E694BEE58187EFBC8CE59BBEE4B9A6E9A686E6ADA3E5B8B8E5BC80E694BEEFBC8CE697B6E997B4E697A9E4B88A393A3030202D2032313A3030E7ABAFE58D88E694BEE58187EFBC8CE59BBEE4B9A6E9A686E6ADA3E5B8B8E5BC80E694BEEFBC8CE697B6E997B4E697A9E4B88A393A3030202D2032313A3030, '2023-10-23 08:00:00');
INSERT INTO `notice` VALUES ('8', '1', '通知', 0xE59BBEE4B9A6E9A68631E6A5BC41303031E5BAA7E4BD8DE4B88AE68DA1E588B0E4B880E4B8AAE58D8EE4B8BAE6898BE69CBAEFBC8CE8AFB7E4B8A2E5A4B1E4BABAE69DA5E59BBEE4B9A6E9A686E79086E4BABAE59198E8AEA4E9A286EFBC9B, '2023-10-23 08:00:00');
INSERT INTO `notice` VALUES ('9', '3', '认领通知', 0xE59BBEE4B9A6E9A68631E6A5BC41303031E5BAA7E4BD8DE4B88AE68DA1E588B0E4B880E4B8AAE58D8EE4B8BAE6898BE69CBAEFBC8CE8AFB7E4B8A2E5A4B1E4BABAE69DA5E59BBEE4B9A6E9A686E79086E4BABAE59198E8AEA4E9A286EFBC9B, '2023-10-23 08:00:00');
INSERT INTO `notice` VALUES ('10', '3', '失物通知', 0xE59BBEE4B9A6E9A68631E6A5BC41303031E5BAA7E4BD8DE4B88AE68DA1E588B0E4B880E4B8AAE58D8EE4B8BAE6898BE69CBAEFBC8CE8AFB7E4B8A2E5A4B1E4BABAE69DA5E59BBEE4B9A6E9A686E79086E4BABAE59198E8AEA4E9A286EFBC9B, '2023-10-23 08:00:00');
INSERT INTO `notice` VALUES ('11', '2', '认领通知', 0xE59BBEE4B9A6E9A68631E6A5BC41303031E5BAA7E4BD8DE4B88AE68DA1E588B0E4B880E4B8AAE58D8EE4B8BAE6898BE69CBAEFBC8CE8AFB7E4B8A2E5A4B1E4BABAE69DA5E59BBEE4B9A6E9A686E79086E4BABAE59198E8AEA4E9A286EFBC9B, '2023-10-23 08:00:00');

-- ----------------------------
-- Table structure for notice_category
-- ----------------------------
DROP TABLE IF EXISTS `notice_category`;
CREATE TABLE `notice_category` (
  `cagegory_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '类型id',
  `category_name` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '类型名称',
  `order_num` int(11) DEFAULT NULL COMMENT '序号',
  PRIMARY KEY (`cagegory_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of notice_category
-- ----------------------------
INSERT INTO `notice_category` VALUES ('1', '普通公告', '1');
INSERT INTO `notice_category` VALUES ('2', '行政公告', '2');
INSERT INTO `notice_category` VALUES ('3', '紧急公告', '3');

-- ----------------------------
-- Table structure for room
-- ----------------------------
DROP TABLE IF EXISTS `room`;
CREATE TABLE `room` (
  `room_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` int(11) DEFAULT NULL COMMENT '类型id',
  `floor_id` int(11) DEFAULT NULL COMMENT '楼层id',
  `room_name` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '阅览室名称',
  `image` varchar(256) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '图片',
  `num_x` int(11) DEFAULT NULL COMMENT '行数',
  `num_y` int(11) DEFAULT NULL COMMENT '列表',
  `area` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '区域',
  `order_num` int(11) DEFAULT NULL COMMENT '序号',
  `begin_time` time DEFAULT NULL COMMENT '开门时间',
  `end_time` time DEFAULT NULL COMMENT '关门时间',
  PRIMARY KEY (`room_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of room
-- ----------------------------
INSERT INTO `room` VALUES ('11', '2', '3', '测试1', 'http://192.168.31.70:8089/images/68c1bd25-02c0-4a2d-8c5f-a98ce7e973a1.jpg,http://192.168.31.70:8089/images/570f9bd4-0992-458c-90a3-c670ca0d5a7f.jpg', '4', '6', 'B', '2', '08:30:00', '22:30:00');
INSERT INTO `room` VALUES ('12', '1', '6', '测试3', 'http://192.168.31.70:8089/images/15b2841a-d4c3-4862-9a48-308146b05c19.jpg', '6', '4', 'F', '3', '08:30:00', '22:30:00');
INSERT INTO `room` VALUES ('13', '1', '6', '测试4', 'http://192.168.31.70:8089/images/0b972010-7279-4097-a1c0-b0208140b3d0.jpg', '5', '5', 'A', '4', '08:30:00', '22:30:00');
INSERT INTO `room` VALUES ('14', '5', '1', '测试2', 'http://192.168.31.70:8089/images/ebc3e582-a096-4510-a398-85b14b347be5.jpg', '5', '5', 'B', '4', '08:30:00', '22:30:00');
INSERT INTO `room` VALUES ('15', '6', '2', '测试6', 'http://192.168.31.70:8089/images/1de08aaf-f49d-475b-aa86-ce626953b49e.jpg', '6', '6', 'A', '5', '08:30:00', '22:30:00');
INSERT INTO `room` VALUES ('16', '7', '3', '测试7', 'http://192.168.31.70:8089/images/110f9682-afab-44c1-b02a-f9c9dbf93c83.jpg', '7', '7', 'B', '6', '08:30:00', '22:30:00');
INSERT INTO `room` VALUES ('17', '9', '6', '测试8', 'http://192.168.31.70:8089/images/c97fc307-6008-41f5-bf49-e58ac4e4e7b9.jpg', '5', '6', 'D', '7', '08:30:00', '22:30:00');
INSERT INTO `room` VALUES ('18', '10', '3', '测试9', 'http://192.168.31.70:8089/images/fdb44857-1c7f-466b-9818-bb5b80b9fa77.jpg', '7', '6', 'F', '8', '08:30:00', '22:45:00');
INSERT INTO `room` VALUES ('19', '2', '2', '测试10', 'http://192.168.31.70:8089/images/40328a22-76fb-4173-96a5-361e44738b4a.jpg', '8', '5', 'R', '10', '09:15:00', '22:45:00');
INSERT INTO `room` VALUES ('20', '5', '3', '测试11', 'http://192.168.31.70:8089/images/6b2551e9-4bf1-4a70-bf53-0113412698c8.jpg', '4', '8', 'E', '12', '09:00:00', '22:00:00');
INSERT INTO `room` VALUES ('21', '6', '6', '测试12', 'http://192.168.31.70:8089/images/6294eb5f-7714-4701-a0f3-81f96ce6d541.jpg', '6', '6', 'G', '13', '08:30:00', '22:40:00');
INSERT INTO `room` VALUES ('22', '8', '3', '测试14', 'http://localhost:8089/images/37142e0d-6eb4-4c96-8ab7-df90093bc856.jpg', '7', '8', 'S', '14', '08:40:00', '22:30:00');

-- ----------------------------
-- Table structure for room_category
-- ----------------------------
DROP TABLE IF EXISTS `room_category`;
CREATE TABLE `room_category` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_name` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '类型名称',
  `order_num` int(11) DEFAULT NULL COMMENT '序号',
  PRIMARY KEY (`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of room_category
-- ----------------------------
INSERT INTO `room_category` VALUES ('1', '舒适简约', '1');
INSERT INTO `room_category` VALUES ('2', '开阔明朗', '2');
INSERT INTO `room_category` VALUES ('5', '精巧从荣', '3');
INSERT INTO `room_category` VALUES ('6', '闭关修行', '4');
INSERT INTO `room_category` VALUES ('7', '左右逢源', '5');
INSERT INTO `room_category` VALUES ('8', '休闲简约', '6');
INSERT INTO `room_category` VALUES ('9', '华山论剑', '7');
INSERT INTO `room_category` VALUES ('10', '飞花逐蝶', '8');

-- ----------------------------
-- Table structure for room_floor
-- ----------------------------
DROP TABLE IF EXISTS `room_floor`;
CREATE TABLE `room_floor` (
  `floor_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `floor_name` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '楼层名称',
  `floor_num` int(11) DEFAULT NULL COMMENT '楼层数',
  `order_num` int(11) DEFAULT NULL COMMENT '序号',
  PRIMARY KEY (`floor_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of room_floor
-- ----------------------------
INSERT INTO `room_floor` VALUES ('1', '图书馆1层', '1', '1');
INSERT INTO `room_floor` VALUES ('2', '图书馆2层', '2', '2');
INSERT INTO `room_floor` VALUES ('3', '图书馆3层', '3', '3');
INSERT INTO `room_floor` VALUES ('6', '图书馆4层', '4', '4');

-- ----------------------------
-- Table structure for room_seat
-- ----------------------------
DROP TABLE IF EXISTS `room_seat`;
CREATE TABLE `room_seat` (
  `seat_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '座位id',
  `room_id` int(11) DEFAULT NULL COMMENT '阅览室id',
  `seat_row` int(11) DEFAULT NULL COMMENT '行数',
  `seat_column` int(11) DEFAULT NULL COMMENT '列数',
  `seat_name` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '名称',
  PRIMARY KEY (`seat_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1184 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of room_seat
-- ----------------------------
INSERT INTO `room_seat` VALUES ('283', '14', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('284', '14', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('285', '14', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('286', '14', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('287', '14', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('288', '14', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('289', '14', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('290', '14', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('291', '14', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('292', '14', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('293', '14', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('294', '14', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('295', '14', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('296', '14', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('297', '14', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('298', '14', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('299', '14', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('300', '14', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('301', '14', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('302', '14', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('303', '14', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('304', '14', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('305', '14', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('306', '14', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('307', '14', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('308', '15', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('309', '15', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('310', '15', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('311', '15', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('312', '15', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('313', '15', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('314', '15', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('315', '15', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('316', '15', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('317', '15', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('318', '15', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('319', '15', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('320', '15', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('321', '15', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('322', '15', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('323', '15', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('324', '15', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('325', '15', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('326', '15', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('327', '15', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('328', '15', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('329', '15', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('330', '15', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('331', '15', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('332', '15', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('333', '15', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('334', '15', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('335', '15', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('336', '15', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('337', '15', '5', '6', '5排6列');
INSERT INTO `room_seat` VALUES ('338', '15', '6', '1', '6排1列');
INSERT INTO `room_seat` VALUES ('339', '15', '6', '2', '6排2列');
INSERT INTO `room_seat` VALUES ('340', '15', '6', '3', '6排3列');
INSERT INTO `room_seat` VALUES ('341', '15', '6', '4', '6排4列');
INSERT INTO `room_seat` VALUES ('342', '15', '6', '5', '6排5列');
INSERT INTO `room_seat` VALUES ('343', '15', '6', '6', '6排6列');
INSERT INTO `room_seat` VALUES ('344', '16', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('345', '16', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('346', '16', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('347', '16', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('348', '16', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('349', '16', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('350', '16', '1', '7', '1排7列');
INSERT INTO `room_seat` VALUES ('351', '16', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('352', '16', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('353', '16', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('354', '16', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('355', '16', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('356', '16', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('357', '16', '2', '7', '2排7列');
INSERT INTO `room_seat` VALUES ('358', '16', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('359', '16', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('360', '16', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('361', '16', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('362', '16', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('363', '16', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('364', '16', '3', '7', '3排7列');
INSERT INTO `room_seat` VALUES ('365', '16', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('366', '16', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('367', '16', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('368', '16', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('369', '16', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('370', '16', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('371', '16', '4', '7', '4排7列');
INSERT INTO `room_seat` VALUES ('372', '16', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('373', '16', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('374', '16', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('375', '16', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('376', '16', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('377', '16', '5', '6', '5排6列');
INSERT INTO `room_seat` VALUES ('378', '16', '5', '7', '5排7列');
INSERT INTO `room_seat` VALUES ('379', '16', '6', '1', '6排1列');
INSERT INTO `room_seat` VALUES ('380', '16', '6', '2', '6排2列');
INSERT INTO `room_seat` VALUES ('381', '16', '6', '3', '6排3列');
INSERT INTO `room_seat` VALUES ('382', '16', '6', '4', '6排4列');
INSERT INTO `room_seat` VALUES ('383', '16', '6', '5', '6排5列');
INSERT INTO `room_seat` VALUES ('384', '16', '6', '6', '6排6列');
INSERT INTO `room_seat` VALUES ('385', '16', '6', '7', '6排7列');
INSERT INTO `room_seat` VALUES ('386', '16', '7', '1', '7排1列');
INSERT INTO `room_seat` VALUES ('387', '16', '7', '2', '7排2列');
INSERT INTO `room_seat` VALUES ('388', '16', '7', '3', '7排3列');
INSERT INTO `room_seat` VALUES ('389', '16', '7', '4', '7排4列');
INSERT INTO `room_seat` VALUES ('390', '16', '7', '5', '7排5列');
INSERT INTO `room_seat` VALUES ('391', '16', '7', '6', '7排6列');
INSERT INTO `room_seat` VALUES ('392', '16', '7', '7', '7排7列');
INSERT INTO `room_seat` VALUES ('393', '17', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('394', '17', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('395', '17', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('396', '17', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('397', '17', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('398', '17', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('399', '17', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('400', '17', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('401', '17', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('402', '17', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('403', '17', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('404', '17', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('405', '17', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('406', '17', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('407', '17', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('408', '17', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('409', '17', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('410', '17', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('411', '17', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('412', '17', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('413', '17', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('414', '17', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('415', '17', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('416', '17', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('417', '17', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('418', '17', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('419', '17', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('420', '17', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('421', '17', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('422', '17', '5', '6', '5排6列');
INSERT INTO `room_seat` VALUES ('793', '13', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('794', '13', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('795', '13', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('796', '13', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('797', '13', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('798', '13', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('799', '13', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('800', '13', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('801', '13', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('802', '13', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('803', '13', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('804', '13', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('805', '13', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('806', '13', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('807', '13', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('808', '13', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('809', '13', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('810', '13', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('811', '13', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('812', '13', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('813', '13', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('814', '13', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('815', '13', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('816', '13', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('817', '13', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('818', '12', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('819', '12', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('820', '12', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('821', '12', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('822', '12', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('823', '12', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('824', '12', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('825', '12', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('826', '12', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('827', '12', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('828', '12', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('829', '12', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('830', '12', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('831', '12', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('832', '12', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('833', '12', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('834', '12', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('835', '12', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('836', '12', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('837', '12', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('838', '12', '6', '1', '6排1列');
INSERT INTO `room_seat` VALUES ('839', '12', '6', '2', '6排2列');
INSERT INTO `room_seat` VALUES ('840', '12', '6', '3', '6排3列');
INSERT INTO `room_seat` VALUES ('841', '12', '6', '4', '6排4列');
INSERT INTO `room_seat` VALUES ('842', '11', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('843', '11', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('844', '11', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('845', '11', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('846', '11', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('847', '11', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('848', '11', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('849', '11', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('850', '11', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('851', '11', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('852', '11', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('853', '11', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('854', '11', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('855', '11', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('856', '11', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('857', '11', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('858', '11', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('859', '11', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('860', '11', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('861', '11', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('862', '11', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('863', '11', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('864', '11', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('865', '11', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('978', '21', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('979', '21', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('980', '21', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('981', '21', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('982', '21', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('983', '21', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('984', '21', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('985', '21', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('986', '21', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('987', '21', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('988', '21', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('989', '21', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('990', '21', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('991', '21', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('992', '21', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('993', '21', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('994', '21', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('995', '21', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('996', '21', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('997', '21', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('998', '21', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('999', '21', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('1000', '21', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('1001', '21', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('1002', '21', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('1003', '21', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('1004', '21', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('1005', '21', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('1006', '21', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('1007', '21', '5', '6', '5排6列');
INSERT INTO `room_seat` VALUES ('1008', '21', '6', '1', '6排1列');
INSERT INTO `room_seat` VALUES ('1009', '21', '6', '2', '6排2列');
INSERT INTO `room_seat` VALUES ('1010', '21', '6', '3', '6排3列');
INSERT INTO `room_seat` VALUES ('1011', '21', '6', '4', '6排4列');
INSERT INTO `room_seat` VALUES ('1012', '21', '6', '5', '6排5列');
INSERT INTO `room_seat` VALUES ('1013', '21', '6', '6', '6排6列');
INSERT INTO `room_seat` VALUES ('1014', '20', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('1015', '20', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('1016', '20', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('1017', '20', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('1018', '20', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('1019', '20', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('1020', '20', '1', '7', '1排7列');
INSERT INTO `room_seat` VALUES ('1021', '20', '1', '8', '1排8列');
INSERT INTO `room_seat` VALUES ('1022', '20', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('1023', '20', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('1024', '20', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('1025', '20', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('1026', '20', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('1027', '20', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('1028', '20', '2', '7', '2排7列');
INSERT INTO `room_seat` VALUES ('1029', '20', '2', '8', '2排8列');
INSERT INTO `room_seat` VALUES ('1030', '20', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('1031', '20', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('1032', '20', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('1033', '20', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('1034', '20', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('1035', '20', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('1036', '20', '3', '7', '3排7列');
INSERT INTO `room_seat` VALUES ('1037', '20', '3', '8', '3排8列');
INSERT INTO `room_seat` VALUES ('1038', '20', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('1039', '20', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('1040', '20', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('1041', '20', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('1042', '20', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('1043', '20', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('1044', '20', '4', '7', '4排7列');
INSERT INTO `room_seat` VALUES ('1045', '20', '4', '8', '4排8列');
INSERT INTO `room_seat` VALUES ('1046', '19', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('1047', '19', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('1048', '19', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('1049', '19', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('1050', '19', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('1051', '19', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('1052', '19', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('1053', '19', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('1054', '19', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('1055', '19', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('1056', '19', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('1057', '19', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('1058', '19', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('1059', '19', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('1060', '19', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('1061', '19', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('1062', '19', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('1063', '19', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('1064', '19', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('1065', '19', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('1066', '19', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('1067', '19', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('1068', '19', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('1069', '19', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('1070', '19', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('1071', '19', '6', '1', '6排1列');
INSERT INTO `room_seat` VALUES ('1072', '19', '6', '2', '6排2列');
INSERT INTO `room_seat` VALUES ('1073', '19', '6', '3', '6排3列');
INSERT INTO `room_seat` VALUES ('1074', '19', '6', '4', '6排4列');
INSERT INTO `room_seat` VALUES ('1075', '19', '6', '5', '6排5列');
INSERT INTO `room_seat` VALUES ('1076', '19', '7', '1', '7排1列');
INSERT INTO `room_seat` VALUES ('1077', '19', '7', '2', '7排2列');
INSERT INTO `room_seat` VALUES ('1078', '19', '7', '3', '7排3列');
INSERT INTO `room_seat` VALUES ('1079', '19', '7', '4', '7排4列');
INSERT INTO `room_seat` VALUES ('1080', '19', '7', '5', '7排5列');
INSERT INTO `room_seat` VALUES ('1081', '19', '8', '1', '8排1列');
INSERT INTO `room_seat` VALUES ('1082', '19', '8', '2', '8排2列');
INSERT INTO `room_seat` VALUES ('1083', '19', '8', '3', '8排3列');
INSERT INTO `room_seat` VALUES ('1084', '19', '8', '4', '8排4列');
INSERT INTO `room_seat` VALUES ('1085', '19', '8', '5', '8排5列');
INSERT INTO `room_seat` VALUES ('1086', '18', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('1087', '18', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('1088', '18', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('1089', '18', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('1090', '18', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('1091', '18', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('1092', '18', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('1093', '18', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('1094', '18', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('1095', '18', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('1096', '18', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('1097', '18', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('1098', '18', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('1099', '18', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('1100', '18', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('1101', '18', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('1102', '18', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('1103', '18', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('1104', '18', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('1105', '18', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('1106', '18', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('1107', '18', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('1108', '18', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('1109', '18', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('1110', '18', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('1111', '18', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('1112', '18', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('1113', '18', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('1114', '18', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('1115', '18', '5', '6', '5排6列');
INSERT INTO `room_seat` VALUES ('1116', '18', '6', '1', '6排1列');
INSERT INTO `room_seat` VALUES ('1117', '18', '6', '2', '6排2列');
INSERT INTO `room_seat` VALUES ('1118', '18', '6', '3', '6排3列');
INSERT INTO `room_seat` VALUES ('1119', '18', '6', '4', '6排4列');
INSERT INTO `room_seat` VALUES ('1120', '18', '6', '5', '6排5列');
INSERT INTO `room_seat` VALUES ('1121', '18', '6', '6', '6排6列');
INSERT INTO `room_seat` VALUES ('1122', '18', '7', '1', '7排1列');
INSERT INTO `room_seat` VALUES ('1123', '18', '7', '2', '7排2列');
INSERT INTO `room_seat` VALUES ('1124', '18', '7', '3', '7排3列');
INSERT INTO `room_seat` VALUES ('1125', '18', '7', '4', '7排4列');
INSERT INTO `room_seat` VALUES ('1126', '18', '7', '5', '7排5列');
INSERT INTO `room_seat` VALUES ('1127', '18', '7', '6', '7排6列');
INSERT INTO `room_seat` VALUES ('1128', '22', '1', '1', '1排1列');
INSERT INTO `room_seat` VALUES ('1129', '22', '1', '2', '1排2列');
INSERT INTO `room_seat` VALUES ('1130', '22', '1', '3', '1排3列');
INSERT INTO `room_seat` VALUES ('1131', '22', '1', '4', '1排4列');
INSERT INTO `room_seat` VALUES ('1132', '22', '1', '5', '1排5列');
INSERT INTO `room_seat` VALUES ('1133', '22', '1', '6', '1排6列');
INSERT INTO `room_seat` VALUES ('1134', '22', '1', '7', '1排7列');
INSERT INTO `room_seat` VALUES ('1135', '22', '1', '8', '1排8列');
INSERT INTO `room_seat` VALUES ('1136', '22', '2', '1', '2排1列');
INSERT INTO `room_seat` VALUES ('1137', '22', '2', '2', '2排2列');
INSERT INTO `room_seat` VALUES ('1138', '22', '2', '3', '2排3列');
INSERT INTO `room_seat` VALUES ('1139', '22', '2', '4', '2排4列');
INSERT INTO `room_seat` VALUES ('1140', '22', '2', '5', '2排5列');
INSERT INTO `room_seat` VALUES ('1141', '22', '2', '6', '2排6列');
INSERT INTO `room_seat` VALUES ('1142', '22', '2', '7', '2排7列');
INSERT INTO `room_seat` VALUES ('1143', '22', '2', '8', '2排8列');
INSERT INTO `room_seat` VALUES ('1144', '22', '3', '1', '3排1列');
INSERT INTO `room_seat` VALUES ('1145', '22', '3', '2', '3排2列');
INSERT INTO `room_seat` VALUES ('1146', '22', '3', '3', '3排3列');
INSERT INTO `room_seat` VALUES ('1147', '22', '3', '4', '3排4列');
INSERT INTO `room_seat` VALUES ('1148', '22', '3', '5', '3排5列');
INSERT INTO `room_seat` VALUES ('1149', '22', '3', '6', '3排6列');
INSERT INTO `room_seat` VALUES ('1150', '22', '3', '7', '3排7列');
INSERT INTO `room_seat` VALUES ('1151', '22', '3', '8', '3排8列');
INSERT INTO `room_seat` VALUES ('1152', '22', '4', '1', '4排1列');
INSERT INTO `room_seat` VALUES ('1153', '22', '4', '2', '4排2列');
INSERT INTO `room_seat` VALUES ('1154', '22', '4', '3', '4排3列');
INSERT INTO `room_seat` VALUES ('1155', '22', '4', '4', '4排4列');
INSERT INTO `room_seat` VALUES ('1156', '22', '4', '5', '4排5列');
INSERT INTO `room_seat` VALUES ('1157', '22', '4', '6', '4排6列');
INSERT INTO `room_seat` VALUES ('1158', '22', '4', '7', '4排7列');
INSERT INTO `room_seat` VALUES ('1159', '22', '4', '8', '4排8列');
INSERT INTO `room_seat` VALUES ('1160', '22', '5', '1', '5排1列');
INSERT INTO `room_seat` VALUES ('1161', '22', '5', '2', '5排2列');
INSERT INTO `room_seat` VALUES ('1162', '22', '5', '3', '5排3列');
INSERT INTO `room_seat` VALUES ('1163', '22', '5', '4', '5排4列');
INSERT INTO `room_seat` VALUES ('1164', '22', '5', '5', '5排5列');
INSERT INTO `room_seat` VALUES ('1165', '22', '5', '6', '5排6列');
INSERT INTO `room_seat` VALUES ('1166', '22', '5', '7', '5排7列');
INSERT INTO `room_seat` VALUES ('1167', '22', '5', '8', '5排8列');
INSERT INTO `room_seat` VALUES ('1168', '22', '6', '1', '6排1列');
INSERT INTO `room_seat` VALUES ('1169', '22', '6', '2', '6排2列');
INSERT INTO `room_seat` VALUES ('1170', '22', '6', '3', '6排3列');
INSERT INTO `room_seat` VALUES ('1171', '22', '6', '4', '6排4列');
INSERT INTO `room_seat` VALUES ('1172', '22', '6', '5', '6排5列');
INSERT INTO `room_seat` VALUES ('1173', '22', '6', '6', '6排6列');
INSERT INTO `room_seat` VALUES ('1174', '22', '6', '7', '6排7列');
INSERT INTO `room_seat` VALUES ('1175', '22', '6', '8', '6排8列');
INSERT INTO `room_seat` VALUES ('1176', '22', '7', '1', '7排1列');
INSERT INTO `room_seat` VALUES ('1177', '22', '7', '2', '7排2列');
INSERT INTO `room_seat` VALUES ('1178', '22', '7', '3', '7排3列');
INSERT INTO `room_seat` VALUES ('1179', '22', '7', '4', '7排4列');
INSERT INTO `room_seat` VALUES ('1180', '22', '7', '5', '7排5列');
INSERT INTO `room_seat` VALUES ('1181', '22', '7', '6', '7排6列');
INSERT INTO `room_seat` VALUES ('1182', '22', '7', '7', '7排7列');
INSERT INTO `room_seat` VALUES ('1183', '22', '7', '8', '7排8列');

-- ----------------------------
-- Table structure for select_seat
-- ----------------------------
DROP TABLE IF EXISTS `select_seat`;
CREATE TABLE `select_seat` (
  `select_id` int(11) NOT NULL AUTO_INCREMENT,
  `seat_id` int(11) DEFAULT NULL COMMENT '座位id',
  `status` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '状态: 1:已预约 2：已签到 3：已签退4：已取消',
  `room_name` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '预览室名称',
  `floor_name` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '楼层',
  `room_id` int(11) DEFAULT NULL COMMENT '预览室id',
  `seat_name` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '座位名称',
  `order_time` datetime DEFAULT NULL COMMENT '预约时间',
  `first_time` datetime DEFAULT NULL COMMENT '最早签到时间',
  `last_time` datetime DEFAULT NULL COMMENT '最迟签到时间',
  `use_status` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '使用状态 0：未使用 1：使用中',
  `create_time` datetime DEFAULT NULL COMMENT '签退时间',
  `stu_id` int(11) DEFAULT NULL COMMENT '学生id',
  PRIMARY KEY (`select_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of select_seat
-- ----------------------------
INSERT INTO `select_seat` VALUES ('1', '688', '4', '测试12', '图书馆4层', '21', '1排4列', '2023-10-29 10:00:00', '2023-10-29 09:30:00', '2023-10-29 10:30:00', '1', '2023-10-29 09:13:33', '1');
INSERT INTO `select_seat` VALUES ('2', '686', '3', '测试12', '图书馆4层', '21', '1排2列', '2023-10-29 11:00:00', '2023-10-29 10:30:00', '2023-10-29 11:30:00', '0', '2023-10-29 09:14:45', '1');
INSERT INTO `select_seat` VALUES ('3', '689', '3', '测试12', '图书馆4层', '21', '1排5列', '2024-01-13 08:00:00', '2024-01-13 07:30:00', '2024-01-13 08:30:00', '0', '2024-01-13 15:06:59', '1');
INSERT INTO `select_seat` VALUES ('4', '685', '3', '测试12', '图书馆4层', '21', '1排1列', '2024-01-13 10:00:00', '2024-01-13 09:30:00', '2024-01-13 10:30:00', '0', '2024-01-13 15:07:57', '1');
INSERT INTO `select_seat` VALUES ('5', '632', '4', '测试14', '图书馆3层', '22', '1排4列', '2024-01-13 07:00:00', '2024-01-13 06:30:00', '2024-01-13 07:30:00', '1', '2024-01-13 15:12:09', '1');
INSERT INTO `select_seat` VALUES ('6', '632', '4', '测试14', '图书馆3层', '22', '1排4列', '2024-01-13 07:00:00', '2024-01-13 06:30:00', '2024-01-13 07:30:00', '1', '2024-01-13 15:19:34', '1');
INSERT INTO `select_seat` VALUES ('7', '632', '3', '测试14', '图书馆3层', '22', '1排4列', '2024-01-13 07:00:00', '2024-01-13 06:30:00', '2024-01-13 07:30:00', '0', '2024-01-13 15:19:52', '1');
INSERT INTO `select_seat` VALUES ('8', '981', '4', '测试12', '图书馆4层', '21', '1排4列', '2024-01-22 09:00:00', '2024-01-22 08:30:00', '2024-01-22 09:30:00', '1', '2024-01-22 22:40:00', '1');
INSERT INTO `select_seat` VALUES ('9', '925', '4', '测试14', '图书馆3层', '22', '1排4列', '2024-01-23 21:19:00', '2024-01-23 20:49:00', '2024-01-23 21:49:00', '1', '2024-01-23 22:30:00', '1');
INSERT INTO `select_seat` VALUES ('10', '319', '3', '测试6', '图书馆2层', '15', '2排6列', '2024-01-30 09:00:00', '2024-01-30 08:30:00', '2024-01-30 09:30:00', '0', '2024-01-30 22:30:00', '1');
INSERT INTO `select_seat` VALUES ('11', '420', '3', '测试8', '图书馆4层', '17', '5排4列', '2024-01-30 21:00:00', '2024-01-30 20:30:00', '2024-01-30 21:30:00', '0', '2024-01-30 22:30:00', '1');

-- ----------------------------
-- Table structure for sys_class
-- ----------------------------
DROP TABLE IF EXISTS `sys_class`;
CREATE TABLE `sys_class` (
  `class_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '班级id',
  `major_id` int(11) DEFAULT NULL COMMENT '专业id',
  `class_name` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '班级名称',
  `calss_num` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '班级编号',
  `order_num` int(11) DEFAULT NULL COMMENT '序号',
  `years` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '年级',
  PRIMARY KEY (`class_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_class
-- ----------------------------
INSERT INTO `sys_class` VALUES ('1', '1', '软件工程1班', 'RJ001', '1', '2020');
INSERT INTO `sys_class` VALUES ('2', '2', '单片机技术1班', 'DA001', '2', '2022');

-- ----------------------------
-- Table structure for sys_lost
-- ----------------------------
DROP TABLE IF EXISTS `sys_lost`;
CREATE TABLE `sys_lost` (
  `lost_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(256) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '标题',
  `title_desc` text COLLATE utf8mb4_bin COMMENT '简介',
  `content` text COLLATE utf8mb4_bin COMMENT '内容',
  `cteate_time` datetime DEFAULT NULL COMMENT '创建时间',
  `status` char(10) COLLATE utf8mb4_bin DEFAULT '0' COMMENT '状态 0：未认证(未找回) 1：已认领 (已找回)',
  `type` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '0:失物 1：招领',
  `image` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '图片',
  `person` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '捡到/认领人',
  `phone` varchar(18) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '捡到/认领人电话',
  PRIMARY KEY (`lost_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_lost
-- ----------------------------
INSERT INTO `sys_lost` VALUES ('3', '图书馆丢失一部手机', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88AEFBC8CE68DA1E588B0E79A84E5B08FE4BC99E4BCB4E9BABBE783A6E5BD92E8BF98E4B880E4B88BEFBC8CE9878DE98791E985ACE8B0A2EFBC9BE88194E7B3BBE4BABA3A205858585858583C2F703E3C703E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F35663632333734662D363262332D343061642D626164312D3566376439323337336536312E6A70672220616C743D222220646174612D687265663D2222207374796C653D22222F3E3C2F703E, '2023-10-23 08:00:00', '1', '0', 'http://192.168.31.70:8089/images/904bd88f-0722-4f8f-bd0a-0034ff1a35a3.jpg', '张三', '****************');
INSERT INTO `sys_lost` VALUES ('4', '图书馆1楼遗忘钢笔一支', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68631E6A5BCE99B85E5B185E99881313032E5BAA7E4BD8DE98197E5BF98E992A2E7AC94E4B880E694AFEFBC8CE68DA1E588B0E79A84E5B08FE4BC99E4BCB4E9BABBE783A6E5BD92E8BF98E4B880E4B88B, 0x3C703EE69CACE4BABAE59CA8E59BBEE4B9A6E9A68631E6A5BCE99B85E5B185E99881313032E5BAA7E4BD8DE98197E5BF98E992A2E7AC94E4B880E694AFEFBC8CE68DA1E588B0E79A84E5B08FE4BC99E4BCB4E9BABBE783A6E5BD92E8BF98E4B880E4B88BEFBC8CE5BD92E8BF98E9878DE98791E985ACE8B0A2EFBC9BE88194E7B3BBE4BABAEFBC9A585858583C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F65313663366365652D376165652D346437642D383062342D3038613732323766666161302E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '0', 'http://192.168.31.70:8089/images/ddcbc149-7e60-42f5-93ef-48807a9026c2.jpeg', null, null);
INSERT INTO `sys_lost` VALUES ('5', '捡到水杯一个', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68632E6A5BCE9B1BCE8B7B3E6A5BCE68DA1E588B0E6B0B4E69DAFE4B880E4B8AA, 0x3C703EE69CACE4BABAE59CA8E59BBEE4B9A6E9A68632E6A5BCE9B1BCE8B7B3E6A5BCE68DA1E588B0E6B0B4E69DAFE4B880E4B8AAEFBC8CE4B8A2E5A4B1E79A84E5B08FE4BC99E4BCB4E69DA5E8AEA4E9A286E4B880E4B88B3C2F703E3C703EE88194E7B3BBE4BABAEFBC9AE5BCA0E6988E3C2F703E3C703EE794B5E8AF9DEFBC9A5858585858583C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F37633764616162392D323065362D346561622D623435652D3466333338306461323532302E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '1', '1', 'http://192.168.31.70:8089/images/9d062d0c-12ea-4db7-ae1e-6f092d37f950.jpg', '李四', '*********');
INSERT INTO `sys_lost` VALUES ('6', '捡到手表一块', 0xE887AAE4B9A0E5AEA431E5B182313035E5BAA7E4BD8DE68DA1E588B0E6898BE8A1A8E4B880E59D97, 0x3C703EE69CACE4BABAE4BA8E323032332D31302D32E697A5E59CA8E887AAE4B9A0E5AEA431E5B182313035E5BAA7E4BD8DE68DA1E588B0E6898BE8A1A8E4B880E59D97EFBC8CE4B8A2E5A4B1E79A84E5B08FE4BC99E4BCB4E69DA5E8AEA4E9A286E4B880E4B88BEFBC9B3C2F703E3C703EE88194E7B3BBE4BABAEFBC9AE5BCA0E4B8893C2F703E3C703EE794B5E8AF9DEFBC9A2A2A2A2A2A2A2A2A2A3C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F31326637346634632D323733652D343762662D613736622D3430633032303634316437352E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '1', '1', 'http://192.168.31.70:8089/images/e5f38b1b-82ea-49aa-800e-55171714a1b5.jpeg', '1', '1');
INSERT INTO `sys_lost` VALUES ('7', '测试', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE6B58BE8AF95E695B0E68DAE3C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F63303436656262302D316662652D343162322D623264372D3331636134326366316465322E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '0', 'http://192.168.31.70:8089/images/adb81baa-6bc4-4865-b4cf-89a184c1f8e3.jpeg', null, null);
INSERT INTO `sys_lost` VALUES ('8', '丢失一台笔记本电脑', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE6B58BE8AF953131313C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F64383965653430362D316337662D343539382D383962332D3435343661353364643164352E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '0', 'http://192.168.31.70:8089/images/1dec33cb-9da6-4abd-9ee3-5007cc44354f.jpg', null, null);
INSERT INTO `sys_lost` VALUES ('9', '丢失一台电脑', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE6B58BE8AF9531313131313131313C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F32393662656263662D353531652D343666392D396565352D3731623465633330373238352E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '0', 'http://192.168.31.70:8089/images/308deaa3-3eb0-432e-8638-f7021b118ae5.jpeg', null, null);
INSERT INTO `sys_lost` VALUES ('10', '丢失一个手机', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE6B58BE8AF9534343434343434343C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F62323530386432302D613735372D343535612D393430322D3333623362306165363430322E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '0', 'http://192.168.31.70:8089/images/d66e9fc4-92bd-4e89-988d-bb6305878fe6.jpeg', null, null);
INSERT INTO `sys_lost` VALUES ('11', '丢失一台电脑', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE6B58BE8AF95353535353C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F36373962363466302D396536662D346330352D383835622D3437393330323635613664642E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '0', 'http://192.168.31.70:8089/images/3cb630b4-0793-42b2-940f-e2786bbe5705.jpeg', null, null);
INSERT INTO `sys_lost` VALUES ('12', '笔记本电脑丢失', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE6B58BE8AF953636363C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F39303963323732352D623064302D343563662D393336342D6538396562656464353035642E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '0', 'http://192.168.31.70:8089/images/3dc89e4f-f197-432e-8a77-7697b47393cf.jpeg', null, null);
INSERT INTO `sys_lost` VALUES ('13', '招领测试11', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE68B9BE9A286E6B58BE8AF9531313C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F33656233393265652D336433642D343437352D383862342D6330613464376233626162632E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '1', 'http://192.168.31.70:8089/images/a7b50e56-9f88-4142-b466-7641d3cfc95e.jpg', null, null);
INSERT INTO `sys_lost` VALUES ('14', '招领测试11333', 0xE69CACE4BABAE59CA8E59BBEE4B9A6E9A68634E6A5BCE99B85E5B185E99885E79FA5E5BAA7E4BD8DE4B88AE4B8A2E5A4B1E4B880E983A8E6898BE69CBAEFBC8C323032332D392D3238E697A5E6999A392E3030E5BF98E8AEB0E5BAA7E4BD8DE4B88A, 0x3C703EE68B9BE9A286E6B58BE8AF9531313C2F703E3C70207374796C653D22746578742D616C69676E3A2063656E7465723B223E3C696D67207372633D22687474703A2F2F6C6F63616C686F73743A383038392F696D616765732F30663361363163622D636431662D343438352D616166632D6334613463353237666364632E706E672220616C743D222220646174612D687265663D2222207374796C653D22223E3C2F703E, '2023-10-23 08:00:00', '0', '1', 'http://192.168.31.70:8089/images/5b727a0f-4002-49c4-91e0-730be2b205af.jpg', null, null);

-- ----------------------------
-- Table structure for sys_major
-- ----------------------------
DROP TABLE IF EXISTS `sys_major`;
CREATE TABLE `sys_major` (
  `major_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '专业id',
  `major_name` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '专业名称',
  `major_num` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '专业编号',
  `order_num` int(11) DEFAULT NULL COMMENT '序号',
  PRIMARY KEY (`major_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_major
-- ----------------------------
INSERT INTO `sys_major` VALUES ('1', '软件工程', 'YR001', '1');
INSERT INTO `sys_major` VALUES ('2', '电子信息工程', 'DJ001', '2');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
  `menu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '菜单id',
  `parent_id` int(11) DEFAULT NULL COMMENT '上级id',
  `title` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '菜单名称',
  `code` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '权限字段',
  `name` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '路由名称',
  `path` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '路由地址',
  `url` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '组件路径',
  `type` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '菜单类型 0:目录 1：菜单 2：按钮',
  `icon` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '菜单图标',
  `parent_name` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '上级菜单名称',
  `order_num` int(11) DEFAULT NULL COMMENT '序号',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES ('1', '0', '系统管理', 'sys:manage', 'system', '/system', '', '0', 'Setting', '顶级菜单', '1', '2023-09-14 09:46:23', null);
INSERT INTO `sys_menu` VALUES ('2', '1', '用户管理', 'sys:user:index', 'userList', '/userList', 'views/system/User/UserList.vue', '1', 'UserFilled', '系统管理', '2', '2023-09-14 09:48:59', null);
INSERT INTO `sys_menu` VALUES ('3', '1', '角色管理', 'sys:role:index', 'roleList', '/roleList', 'views/system/Role/RoleList.vue', '1', 'Wallet', '系统管理', '3', '2023-09-14 09:52:40', null);
INSERT INTO `sys_menu` VALUES ('4', '1', '菜单管理', 'sys:menu:index', 'menuList', '/menuList', 'views/system/Menu/MenuList.vue', '1', 'Menu', '系统管理', '4', '2023-09-14 09:53:55', null);
INSERT INTO `sys_menu` VALUES ('5', '0', '班级管理', 'sys:classesRoot', 'classesRoot', '/classesRoot', '', '0', 'Setting', '顶级菜单', '5', '2023-09-14 09:55:02', '2023-10-07 16:13:22');
INSERT INTO `sys_menu` VALUES ('6', '5', '专业管理', 'sys:major:index', 'major', '/major', 'views/classes/MajorList.vue', '1', 'UserFilled', '班级管理', '6', '2023-09-14 09:56:15', '2023-10-07 16:14:12');
INSERT INTO `sys_menu` VALUES ('7', '5', '班级管理', 'sys:classList:index', 'classList', '/classList', 'views/classes/ClassList.vue', '1', 'Wallet', '班级管理', '7', '2023-09-14 09:57:15', '2023-10-07 16:16:10');
INSERT INTO `sys_menu` VALUES ('8', '2', '新增', 'sys:user:add', '', '', '', '2', '', '用户管理', '21', '2023-09-14 09:58:43', null);
INSERT INTO `sys_menu` VALUES ('11', '2', '编辑', 'sys:user:edit', '', '', '', '2', '', '用户管理', '22', '2023-09-15 16:42:54', '2023-09-27 19:19:22');
INSERT INTO `sys_menu` VALUES ('12', '2', '删除', 'sys:user:delete', '', '', '', '2', '', '用户管理', '23', '2023-09-15 16:43:17', null);
INSERT INTO `sys_menu` VALUES ('13', '3', '新增', 'sys:role:add', '', '', '', '2', '', '角色管理', '31', '2023-09-15 16:44:34', null);
INSERT INTO `sys_menu` VALUES ('14', '3', '编辑', 'sys:role:edit', '', '', '', '2', '', '角色管理', '32', '2023-09-15 16:44:56', null);
INSERT INTO `sys_menu` VALUES ('15', '3', '删除', 'sys:role:delete', '', '', '', '2', '', '角色管理', '33', '2023-09-15 16:45:17', null);
INSERT INTO `sys_menu` VALUES ('16', '4', '新增', 'sys:menu:add', '', '', '', '2', '', '菜单管理', '41', '2023-09-15 16:45:46', null);
INSERT INTO `sys_menu` VALUES ('17', '4', '编辑', 'sys:menu:edit', '', '', '', '2', '', '菜单管理', '42', '2023-09-15 16:46:08', null);
INSERT INTO `sys_menu` VALUES ('18', '4', '删除', 'sys:menu:delete', '', '', '', '2', '', '菜单管理', '43', '2023-09-15 16:46:28', null);
INSERT INTO `sys_menu` VALUES ('19', '3', '分配权限', 'sys:role:assign', '', '', '', '2', '', '角色管理', '34', '2023-09-27 19:17:40', null);
INSERT INTO `sys_menu` VALUES ('20', '2', '重置密码', 'sys:user:reset', '', '', '', '2', '', '用户管理', '24', '2023-09-27 19:20:06', null);
INSERT INTO `sys_menu` VALUES ('21', '0', '学生管理', 'sys:studentRoot', 'studentRoot', '/studentRoot', '', '0', 'User', '顶级菜单', '6', '2023-10-07 16:17:15', '2023-10-07 16:17:40');
INSERT INTO `sys_menu` VALUES ('22', '21', '学生列表', 'sys:student:index', 'student', '/student', 'views/student/stuList.vue', '1', 'User', '学生管理', '61', '2023-10-07 16:18:43', '2023-10-07 16:20:32');
INSERT INTO `sys_menu` VALUES ('23', '0', '阅览室管理', 'sys:roomRoot', 'roomRoot', '/roomRoot', '', '0', 'Histogram', '顶级菜单', '7', '2023-10-07 16:22:15', null);
INSERT INTO `sys_menu` VALUES ('24', '23', '类型管理', 'sys:category:index', 'category', '/category', 'views/room/Category.vue', '1', 'HelpFilled', '阅览室管理', '71', '2023-10-07 16:23:42', null);
INSERT INTO `sys_menu` VALUES ('25', '23', '楼层管理', 'sys:room:floor', 'floor', '/floor', 'views/room/floor.vue', '1', 'Operation', '阅览室管理', '72', '2023-10-07 16:25:38', null);
INSERT INTO `sys_menu` VALUES ('26', '23', '阅览室管理', 'sys:room:roomList', 'roomList', '/roomList', 'views/room/RoomList.vue', '1', 'Files', '阅览室管理', '73', '2023-10-07 16:27:16', null);
INSERT INTO `sys_menu` VALUES ('27', '0', '预约管理', 'sys:orderRoot', 'orderRoot', '/orderRoot', '', '0', 'Reading', '顶级菜单', '8', '2023-10-07 16:29:00', null);
INSERT INTO `sys_menu` VALUES ('28', '27', '预约列表', 'sys:order:orderList', 'orderList', '/orderList', 'views/order/OrderList.vue', '1', 'List', '预约管理', '81', '2023-10-07 16:30:09', null);
INSERT INTO `sys_menu` VALUES ('29', '0', '公告管理', 'sys:noticeRoot', 'noticeRoot', '/noticeRoot', '', '0', 'Cellphone', '顶级菜单', '10', '2023-10-07 16:31:40', '2023-10-21 20:08:43');
INSERT INTO `sys_menu` VALUES ('30', '29', '公告类型', 'sys:noticeCategore:index', 'noticeCategore', '/noticeCategore', 'views/notice/category.vue', '1', 'Suitcase', '公告管理', '101', '2023-10-07 16:33:05', '2023-10-21 20:09:16');
INSERT INTO `sys_menu` VALUES ('31', '29', '公告列表', 'sys:noticeList:index', 'noticeList', '/noticeList', 'views/notice/NoticeList.vue', '1', 'ShoppingBag', '公告管理', '102', '2023-10-07 16:34:53', '2023-10-21 20:09:24');
INSERT INTO `sys_menu` VALUES ('32', '0', '反馈管理', 'sys:suggestRoot', 'suggestRoot', '/suggestRoot', '', '0', 'GoodsFilled', '顶级菜单', '11', '2023-10-07 16:36:21', '2023-10-21 20:08:35');
INSERT INTO `sys_menu` VALUES ('33', '32', '反馈列表', 'sys:suggest', 'suggest', '/suggest', 'views/suggest/SuggestList.vue', '1', 'Goods', '反馈管理', '110', '2023-10-07 16:37:16', '2023-10-21 20:09:07');
INSERT INTO `sys_menu` VALUES ('36', '0', '失物招领', 'sys:lostRoot:index', 'lostRoot', '/lostRoot', '', '0', 'Edit', '顶级菜单', '9', '2023-10-23 08:20:57', null);
INSERT INTO `sys_menu` VALUES ('37', '36', '失物招领', 'sys:lost:index', 'lost', '/lost', 'views/lost/Lost.vue', '1', 'Plus', '失物招领', '91', '2023-10-23 08:22:14', null);

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '角色id',
  `role_name` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '角色名称',
  `type` varchar(4) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '类型',
  `remark` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '描述',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES ('10', '总裁', null, '总裁', '2023-09-09 08:00:00', '2023-09-11 15:55:47');
INSERT INTO `sys_role` VALUES ('11', '部门管理人员', null, '部门管理人员', '2023-09-10 08:00:00', '2023-09-11 15:55:15');
INSERT INTO `sys_role` VALUES ('12', '副总', null, '副总', '2023-09-10 08:00:00', '2023-09-11 15:55:32');
INSERT INTO `sys_role` VALUES ('13', '系统管理员', null, '系统管理员', '2023-09-10 08:00:00', '2023-09-11 15:54:48');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
  `role_menu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `role_id` int(11) DEFAULT NULL COMMENT '角色id',
  `menu_id` int(11) DEFAULT NULL COMMENT '菜单id',
  PRIMARY KEY (`role_menu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES ('17', '12', '5');
INSERT INTO `sys_role_menu` VALUES ('18', '12', '6');
INSERT INTO `sys_role_menu` VALUES ('19', '12', '7');
INSERT INTO `sys_role_menu` VALUES ('107', '11', '11');
INSERT INTO `sys_role_menu` VALUES ('108', '11', '12');
INSERT INTO `sys_role_menu` VALUES ('109', '11', '20');
INSERT INTO `sys_role_menu` VALUES ('110', '11', '13');
INSERT INTO `sys_role_menu` VALUES ('111', '11', '14');
INSERT INTO `sys_role_menu` VALUES ('112', '11', '16');
INSERT INTO `sys_role_menu` VALUES ('113', '11', '1');
INSERT INTO `sys_role_menu` VALUES ('114', '11', '2');
INSERT INTO `sys_role_menu` VALUES ('115', '11', '3');
INSERT INTO `sys_role_menu` VALUES ('116', '11', '4');

-- ----------------------------
-- Table structure for sys_student
-- ----------------------------
DROP TABLE IF EXISTS `sys_student`;
CREATE TABLE `sys_student` (
  `stu_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '学生id',
  `class_id` int(11) DEFAULT NULL COMMENT '班级id',
  `stu_name` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '学生姓名',
  `sex` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '性别',
  `phone` varchar(18) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '电话',
  `stu_num` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '学号',
  `password` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '密码',
  `status` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '状态: 0 启用 1：停用 ',
  `image` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '头像地址',
  `nick_name` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '昵称',
  PRIMARY KEY (`stu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_student
-- ----------------------------
INSERT INTO `sys_student` VALUES ('1', '1', '张三', '0', '*********', '001', '11', '0', 'http://localhost:8089/images/238531b3-6337-4e50-8047-d0d699968e97.png', '测试');
INSERT INTO `sys_student` VALUES ('2', '1', '李四', '0', '*********', '101', '', '0', null, null);
INSERT INTO `sys_student` VALUES ('3', '2', '王五', '0', '******', '102', '', '0', null, null);
INSERT INTO `sys_student` VALUES ('4', '2', '赵柳', '1', '*****', '103', '666666', '0', null, null);

-- ----------------------------
-- Table structure for sys_suggestion
-- ----------------------------
DROP TABLE IF EXISTS `sys_suggestion`;
CREATE TABLE `sys_suggestion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '意见标题',
  `content` text COLLATE utf8mb4_bin COMMENT '意见内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `status` varchar(2) COLLATE utf8mb4_bin DEFAULT '0' COMMENT '处理状态：0未处理 1：已处理',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_suggestion
-- ----------------------------
INSERT INTO `sys_suggestion` VALUES ('2', '测试', 0xE6B58BE8AF95E5958A, '2024-01-25 21:00:49', '0');
INSERT INTO `sys_suggestion` VALUES ('3', '桌子坏了', 0xE6A18CE5AD90E59D8FE4BA86EFBC8CE69DA5E4BFAEE4B880E4B88B, '2024-01-25 21:09:46', '0');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `username` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '登录账户',
  `password` varchar(128) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '登录密码',
  `phone` varchar(18) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '电话',
  `email` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '邮箱',
  `sex` varchar(4) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '性别',
  `is_admin` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '是否是超级管理员 1：是 0：否',
  `is_account_non_expired` tinyint(4) DEFAULT NULL COMMENT '账户是否过期 1 未过期，0已过期',
  `is_account_non_locked` tinyint(4) DEFAULT NULL COMMENT '帐户是否被锁定(1 未锁定，0已锁定)',
  `is_credentials_non_expired` tinyint(4) DEFAULT NULL COMMENT '密码是否过期(1 未过期，0已过期)',
  `is_enabled` tinyint(4) DEFAULT NULL COMMENT '帐户是否可用(1 可用，0 删除用户)',
  `nick_name` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '姓名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES ('1', 'admin', '$2a$10$CT4BnNNDyPg/10ddJORonuGLoLKwaRBumVK9GMRpU9oqRA5SV3V5m', '*************', '*************', '0', '1', '1', '1', '1', '1', '张三266', '2023-09-11 18:26:20', '2023-09-12 21:31:31');
INSERT INTO `sys_user` VALUES ('2', 'ls', '$2a$10$i1mY4uiXaT5BE1vjoSr/7.10sjIhciVcUd3gnxf5dftLHOhw2.pPG', '*************', '*************', '0', null, '1', '1', '1', '1', '李四', '2023-09-11 18:28:28', '2023-09-27 19:21:22');
INSERT INTO `sys_user` VALUES ('3', 'ww', '$2a$10$wKPaWMRJtl3A8Jdwmek.7eWuOPiWlaQv9PD5QrM2HvgeV2sDwxLK2', '*************', '*************', '0', null, '1', '1', '1', '1', '王五', '2023-09-11 18:30:46', null);
INSERT INTO `sys_user` VALUES ('4', 'system', '$2a$10$wKPaWMRJtl3A8Jdwmek.7eWuOPiWlaQv9PD5QrM2HvgeV2sDwxLK2', '*************', '*************', '1', null, '1', '1', '1', '1', '张三1', '2023-09-12 15:09:23', '2023-09-12 21:24:47');
INSERT INTO `sys_user` VALUES ('5', '1', '$2a$10$wKPaWMRJtl3A8Jdwmek.7eWuOPiWlaQv9PD5QrM2HvgeV2sDwxLK2', '1', '1', '0', null, '1', '1', '1', '1', '1', '2023-09-28 20:57:32', null);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `user_role_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int(11) DEFAULT NULL COMMENT '用户id',
  `role_id` int(11) DEFAULT NULL COMMENT '角色id',
  PRIMARY KEY (`user_role_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES ('5', '3', '11');
INSERT INTO `sys_user_role` VALUES ('20', '4', '13');
INSERT INTO `sys_user_role` VALUES ('21', '4', '11');
INSERT INTO `sys_user_role` VALUES ('28', '1', '13');
INSERT INTO `sys_user_role` VALUES ('29', '1', '12');
INSERT INTO `sys_user_role` VALUES ('30', '1', '11');
INSERT INTO `sys_user_role` VALUES ('37', '2', '11');
INSERT INTO `sys_user_role` VALUES ('38', '5', '11');
