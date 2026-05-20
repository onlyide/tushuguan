# MEMORY.md - 项目长期记忆

## 用户偏好
- **重要原则**：修改任何文件前，必须先列举出所有将要改动的内容，等待用户确认后才能操作。

---

## 项目档案：图书馆座位预约与管理系统

### 项目简介
基于微信小程序的图书馆座位预约与管理系统，分为三端：管理后台（Web前端）、后端服务、微信小程序端。

---

### 后端 `itmk-base-parent/`
- **技术栈**：Spring Boot 2.4.4 + MyBatis-Plus 3.4.2 + Spring Security + JWT + Druid + MySQL 8 + Swagger3 + FastJSON + Kaptcha（验证码）
- **端口**：8089
- **数据库**：`self_study_room`
- **子模块**：
  - `itmk-base-common`：公共工具（ResultUtils、ResultVo、StatusCode）
  - `itmk-base-web`：主业务模块
- **业务模块**（`com.itmk.web.*`）：
  | 包名 | 说明 |
  |---|---|
  | `back_out` | 签到/签退记录 |
  | `notice` | 公告 |
  | `notice_category` | 公告类型 |
  | `room` | 阅览室管理 |
  | `room_category` | 阅览室类型 |
  | `room_floor` | 楼层管理 |
  | `room_seat` | 座位管理 |
  | `select_seat` | 座位预约 |
  | `sys_class` | 班级管理 |
  | `sys_lost` | 失物招领 |
  | `sys_major` | 专业管理 |
  | `sys_menu` | 菜单管理 |
  | `sys_role` | 角色管理 |
  | `sys_role_menu` | 角色菜单 |
  | `sys_student` | 学生管理 |
  | `sys_suggestion` | 意见反馈 |
  | `sys_user` | 系统用户 |
  | `sys_user_role` | 用户角色 |
  | `wxapi` | 微信小程序专用API |
- **图片上传路径**：`D:/images/`，访问路径：`file:D://images/`

---

### 数据库表结构（`self_study_room`）
| 表名 | 说明 |
|---|---|
| `back_out` | 签到签退记录（状态：1正常签到 2迟到 3正常签退 4漏签退） |
| `notice` | 公告（标题、内容、类型、发布时间） |
| `notice_category` | 公告类型 |
| `room` | 阅览室（类型、楼层、名称、图片、行列数、区域、开关门时间） |
| `room_category` | 阅览室类型 |
| `room_floor` | 楼层 |
| `room_seat` | 座位（行列信息） |
| `select_seat` | 预约记录（状态：1已预约 2已签到 3已签退 4已取消） |
| `sys_class` | 班级 |
| `sys_lost` | 失物招领（type：0失物 1招领；status：0未认领 1已认领） |
| `sys_major` | 专业 |
| `sys_menu` | 系统菜单（type：0目录 1菜单 2按钮） |
| `sys_role` | 角色 |
| `sys_role_menu` | 角色-菜单关联 |
| `sys_student` | 学生（学号、班级、姓名、性别、电话、密码、状态） |
| `sys_suggestion` | 意见反馈 |
| `sys_user` | 系统管理员 |
| `sys_user_role` | 用户-角色关联 |

---

### 前端管理后台 `project-web/`
- **技术栈**：Vue 3.3 + TypeScript + Vite 4 + Element Plus + Pinia + Vue Router + Axios + ECharts + wangEditor（富文本）+ SCSS
- **主要视图目录**（`src/views/`）：
  - `dashboard`：仪表盘/首页
  - `system`：系统管理（用户、角色、菜单）
  - `classes`：班级/专业管理
  - `student`：学生管理
  - `room`：阅览室管理（类型、楼层、阅览室列表）
  - `order`：预约管理
  - `notice`：公告管理
  - `lost`：失物招领
  - `suggest`：意见反馈

---

### 小程序端 `seat-wx/`
- **技术栈**：uni-app（Vue3）+ Vite + SCSS，目标平台：微信小程序（`mp-weixin`）
- **页面目录**（`src/pages/`）：
  | 页面 | 说明 |
  |---|---|
  | `login` | 登录 |
  | `register` | 注册 |
  | `index` | 首页（阅览室列表） |
  | `index_detail` | 阅览室详情/选座 |
  | `confirm` | 预约确认 |
  | `order` | 我的预约 |
  | `back_out` | 签到/签退 |
  | `find` | 失物招领列表 |
  | `find_detail` | 失物详情 |
  | `notice` | 公告列表 |
  | `lost` | 发布失物/招领 |
  | `lost_detail` | 失物详情 |
  | `mine` | 个人中心 |
  | `my_info` | 个人信息 |
  | `suggestion` | 意见反馈 |
  | `update_password` | 修改密码 |
