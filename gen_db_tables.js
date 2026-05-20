const { Document, Packer, Paragraph, TextRun, Table, TableRow, TableCell,
  AlignmentType, BorderStyle, WidthType, ShadingType, VerticalAlign
} = require('docx');
const fs = require('fs');

const HEADER_BG = 'D9E2F3';
const LABEL_BG = 'EEF3FB';
const WHITE = 'FFFFFF';
const BORDER_COLOR = '8EA8C3';
const PAGE_W = 11906;
const MARGIN_L = 1134;
const MARGIN_R = 1134;
const CONTENT_W = PAGE_W - MARGIN_L - MARGIN_R;

function makeBorder() {
  return { style: BorderStyle.SINGLE, size: 6, color: BORDER_COLOR };
}
const cellBorders = {
  top: makeBorder(), bottom: makeBorder(), left: makeBorder(), right: makeBorder()
};

// 创建单元格
function mkCell(text, opts = {}) {
  const bg = opts.bg || WHITE;
  const bold = opts.bold || false;
  const align = opts.align || AlignmentType.LEFT;
  const w = opts.w || null;
  const colspan = opts.colspan || 1;

  const child = new Paragraph({
    alignment: align,
    children: [new TextRun({ text: text || '', size: 18, font: '宋体', bold })]
  });

  const cellOpts = {
    borders: cellBorders,
    shading: { fill: bg, type: ShadingType.CLEAR },
    verticalAlign: VerticalAlign.CENTER,
    margins: { top: 60, bottom: 60, left: 120, right: 80 },
    children: [child]
  };
  if (w) cellOpts.width = { size: w, type: WidthType.DXA };
  if (colspan > 1) cellOpts.columnSpan = colspan;
  return new TableCell(cellOpts);
}

// 表标题行（合并5列）
function titleRow(text) {
  return new TableRow({
    children: [
      mkCell(text, { bg: HEADER_BG, bold: true, align: AlignmentType.CENTER, w: CONTENT_W, colspan: 5 })
    ]
  });
}

// 表头行
function headerRow() {
  const cols = ['列名', '数据类型', '是否为空', '主外键', '描述'];
  const cw = Math.floor(CONTENT_W / 5);
  return new TableRow({
    children: cols.map(c => mkCell(c, { bg: LABEL_BG, bold: true, align: AlignmentType.CENTER, w: cw }))
  });
}

// 数据行
function dataRow(cells) {
  const cw = Math.floor(CONTENT_W / 5);
  return new TableRow({
    children: cells.map((c, i) => {
      const isKey = c.includes('主键') || c.includes('外键');
      return mkCell(c, { bold: isKey, align: i === 4 ? AlignmentType.LEFT : AlignmentType.CENTER, w: cw });
    })
  });
}

// 说明段落
function notePara(text) {
  return new Paragraph({
    spacing: { before: 40, after: 160 },
    children: [new TextRun({ text, size: 18, font: '宋体', italics: true })]
  });
}

// 介绍文字段落（表格上方两行）
function introPara(text) {
  return new Paragraph({
    spacing: { before: 160, after: 80 },
    children: [new TextRun({ text, size: 20, font: '宋体' })]
  });
}

// ===== 所有表定义 =====
const tables = [
  // 1
  {
    title: '表3-1 sys_student 学生信息表',
    intro: '如表3-1所示，sys_student（学生信息表）存储了学生用户的核心基本信息，包括学号、姓名、性别、联系电话、所属班级以及登录密码等字段。该表以学号作为唯一索引，是微信小程序端用户注册与登录认证的核心数据表。',
    note: '（sys_student 表主要属性说明：stu_id 为主键，class_id 为外键关联 sys_class 表，stu_num 为登录账号且具有唯一性）',
    rows: [
      ['stu_id', 'INT', 'NOT NULL', '主键，自增', '学生唯一标识'],
      ['class_id', 'INT', 'NOT NULL', '外键→sys_class.class_id', '所属班级ID'],
      ['stu_name', 'VARCHAR(50)', 'NOT NULL', '', '学生姓名'],
      ['sex', 'VARCHAR(10)', 'NULL', '', '性别'],
      ['phone', 'VARCHAR(20)', 'NULL', '', '联系电话'],
      ['stu_num', 'VARCHAR(50)', 'NOT NULL', '唯一索引', '学号，登录账号'],
      ['password', 'VARCHAR(100)', 'NOT NULL', '', '密码（MD5加密存储）'],
      ['status', 'VARCHAR(10)', 'NOT NULL', '', '状态：0启用 1停用'],
      ['image', 'VARCHAR(200)', 'NULL', '', '头像图片路径'],
      ['nick_name', 'VARCHAR(50)', 'NULL', '', '昵称'],
    ]
  },
  // 2
  {
    title: '表3-2 sys_user 管理员信息表',
    intro: '如表3-2所示，sys_user（管理员信息表）存储了Web管理后台的系统管理员账号信息，包括登录用户名、密码、联系方式、账户状态等字段。该表通过 is_admin 字段区分超级管理员与普通管理员，配合角色权限体系实现精细化的后台访问控制。',
    note: '（sys_user 表主要属性说明：user_id 为主键，is_admin 区分普通管理员与超级管理员，密码采用BCrypt加密）',
    rows: [
      ['user_id', 'BIGINT', 'NOT NULL', '主键，自增', '管理员唯一标识'],
      ['username', 'VARCHAR(50)', 'NOT NULL', '唯一索引', '登录用户名'],
      ['password', 'VARCHAR(100)', 'NOT NULL', '', '密码（BCrypt加密）'],
      ['phone', 'VARCHAR(20)', 'NULL', '', '联系电话'],
      ['email', 'VARCHAR(100)', 'NULL', '', '电子邮箱'],
      ['sex', 'VARCHAR(10)', 'NULL', '', '性别'],
      ['is_admin', 'VARCHAR(10)', 'NOT NULL', '', '是否超级管理员：0否 1是'],
      ['is_account_non_expired', 'TINYINT(1)', 'NOT NULL', '', '账户是否未过期：1未过期'],
      ['is_account_non_locked', 'TINYINT(1)', 'NOT NULL', '', '账户是否未锁定：1未锁定'],
      ['is_credentials_non_expired', 'TINYINT(1)', 'NOT NULL', '', '密码是否未过期：1未过期'],
      ['is_enabled', 'TINYINT(1)', 'NOT NULL', '', '是否启用：1启用 0禁用'],
      ['nick_name', 'VARCHAR(50)', 'NULL', '', '昵称/显示名'],
      ['create_time', 'DATETIME', 'NOT NULL', '', '创建时间'],
      ['update_time', 'DATETIME', 'NULL', '', '更新时间'],
    ]
  },
  // 3
  {
    title: '表3-3 sys_role 角色信息表',
    intro: '如表3-3所示，sys_role（角色信息表）存储了系统的角色定义数据，包括角色名称、角色类型标识和角色说明等字段。该表通过 sys_user_role 关联表与管理员用户建立多对多关系，是系统基于角色的访问控制（RBAC）模型的核心基础表。',
    note: '（sys_role 表主要属性说明：role_id 为主键，type 字段区分角色类型，关联 sys_user_role 表实现用户-角色映射）',
    rows: [
      ['role_id', 'BIGINT', 'NOT NULL', '主键，自增', '角色唯一标识'],
      ['role_name', 'VARCHAR(50)', 'NOT NULL', '', '角色名称'],
      ['type', 'VARCHAR(20)', 'NULL', '', '角色类型标识'],
      ['remark', 'VARCHAR(200)', 'NULL', '', '角色说明'],
      ['create_time', 'DATE', 'NOT NULL', '', '创建日期'],
      ['update_time', 'DATE', 'NULL', '', '更新日期'],
    ]
  },
  // 4
  {
    title: '表3-4 sys_menu 系统菜单表',
    intro: '如表3-4所示，sys_menu（系统菜单表）以树形结构存储了后台管理系统的所有菜单及按钮权限项，通过 parent_id 自关联字段支持多级菜单的灵活配置。该表通过 type 字段区分目录、菜单与按钮三种类型，配合角色菜单关联表实现按钮级别的细粒度权限控制。',
    note: '（sys_menu 表主要属性说明：menu_id 为主键，parent_id 为自关联外键指向父菜单，type 区分目录/菜单/按钮三种类型）',
    rows: [
      ['menu_id', 'BIGINT', 'NOT NULL', '主键，自增', '菜单唯一标识'],
      ['parent_id', 'BIGINT', 'NOT NULL', '外键→sys_menu.menu_id', '父菜单ID，顶级为0'],
      ['title', 'VARCHAR(50)', 'NOT NULL', '', '菜单标题'],
      ['code', 'VARCHAR(50)', 'NULL', '', '菜单编码/权限标识'],
      ['name', 'VARCHAR(50)', 'NULL', '', '路由名称'],
      ['path', 'VARCHAR(200)', 'NULL', '', '访问路径'],
      ['url', 'VARCHAR(200)', 'NULL', '', '组件路径'],
      ['type', 'VARCHAR(10)', 'NOT NULL', '', '类型：0目录 1菜单 2按钮'],
      ['icon', 'VARCHAR(50)', 'NULL', '', '图标标识'],
      ['order_num', 'INT', 'NULL', '', '排序号'],
      ['create_time', 'DATETIME', 'NOT NULL', '', '创建时间'],
      ['update_time', 'DATETIME', 'NULL', '', '更新时间'],
    ]
  },
  // 5
  {
    title: '表3-5 sys_user_role 用户角色关联表',
    intro: '如表3-5所示，sys_user_role（用户角色关联表）是管理员用户与角色之间多对多关系的中间表，仅包含 user_id 和 role_id 两个字段作为联合外键。该表通过记录用户与角色的对应关系，实现了系统权限的灵活分配与动态变更。',
    note: '（sys_user_role 表为中间表，user_id 和 role_id 组成联合外键，建立用户与角色的多对多关系）',
    rows: [
      ['user_id', 'BIGINT', 'NOT NULL', '外键→sys_user.user_id', '管理员用户ID'],
      ['role_id', 'BIGINT', 'NOT NULL', '外键→sys_role.role_id', '角色ID'],
    ]
  },
  // 6
  {
    title: '表3-6 sys_role_menu 角色菜单关联表',
    intro: '如表3-6所示，sys_role_menu（角色菜单关联表）是角色与菜单权限之间多对多关系的中间表，由 role_id 和 menu_id 两个字段组成联合外键。该表通过配置角色可访问的菜单项集合，实现了前端路由动态加载和后端接口权限校验的双重保障机制。',
    note: '（sys_role_menu 表为中间表，role_id 和 menu_id 组成联合外键，实现角色-菜单权限分配）',
    rows: [
      ['role_id', 'BIGINT', 'NOT NULL', '外键→sys_role.role_id', '角色ID'],
      ['menu_id', 'BIGINT', 'NOT NULL', '外键→sys_menu.menu_id', '菜单ID'],
    ]
  },
  // 7
  {
    title: '表3-7 sys_class 班级信息表',
    intro: '如表3-7所示，sys_class（班级信息表）存储了班级的基本信息，包括班级名称、年级、班级编号以及所属专业等字段，是学生归属管理的基础组织单元。该表通过 major_id 与 sys_major 表关联，构成"专业—班级—学生"的三级层次结构。',
    note: '（sys_class 表主要属性说明：class_id 为主键，major_id 为外键关联专业信息；建议将专业名称直接作为字段并入此表，以精简 sys_major 表）',
    rows: [
      ['class_id', 'INT', 'NOT NULL', '主键，自增', '班级唯一标识'],
      ['major_id', 'INT', 'NOT NULL', '外键→sys_major.major_id', '所属专业ID'],
      ['class_name', 'VARCHAR(50)', 'NOT NULL', '', '班级名称'],
      ['years', 'VARCHAR(20)', 'NULL', '', '年级'],
      ['class_num', 'VARCHAR(20)', 'NULL', '', '班级编号'],
      ['order_num', 'INT', 'NULL', '', '排序号'],
    ]
  },
  // 8（可精简）
  {
    title: '表3-8 sys_major 专业信息表（建议合并至班级表）',
    intro: '如表3-8所示，sys_major（专业信息表）存储了专业名称和专业编号等字段，作为班级的上级组织单元为学生学籍管理提供分类依据。该表字段较少，可考虑将 major_name 字段直接并入 sys_class 表，以精简数据库表结构，降低多表关联查询的复杂度。',
    note: '（sys_major 表仅含3个字段，建议将 major_name 作为 sys_class 表的字段，直接删除本表以减少表数量）',
    rows: [
      ['major_id', 'INT', 'NOT NULL', '主键，自增', '专业唯一标识'],
      ['major_name', 'VARCHAR(50)', 'NOT NULL', '', '专业名称'],
      ['major_num', 'VARCHAR(20)', 'NULL', '', '专业编号'],
      ['order_num', 'INT', 'NULL', '', '排序号'],
    ]
  },
  // 9
  {
    title: '表3-9 room 阅览室信息表',
    intro: '如表3-9所示，room（阅览室信息表）存储了阅览室的完整空间信息，包括名称、所属类型、楼层、座位行列数、开放时间和封面图片等字段，是阅览室管理的核心数据表。该表通过 category_id 和 floor_id 分别与类型表和楼层表关联，为座位可视化选座功能提供必要的空间基础数据支撑。',
    note: '（room 表主要属性说明：room_id 为主键，category_id 和 floor_id 为外键；建议将阅览室类型和楼层作为枚举字段直接存入本表，以精简 room_category 和 room_floor 两张表）',
    rows: [
      ['room_id', 'INT', 'NOT NULL', '主键，自增', '阅览室唯一标识'],
      ['category_id', 'INT', 'NOT NULL', '外键→room_category.category_id', '阅览室类型ID'],
      ['floor_id', 'INT', 'NOT NULL', '外键→room_floor.floor_id', '所属楼层ID'],
      ['room_name', 'VARCHAR(100)', 'NOT NULL', '', '阅览室名称'],
      ['image', 'VARCHAR(200)', 'NULL', '', '阅览室图片路径'],
      ['num_x', 'INT', 'NOT NULL', '', '座位行数'],
      ['num_y', 'INT', 'NOT NULL', '', '座位列数'],
      ['area', 'VARCHAR(50)', 'NULL', '', '区域位置描述'],
      ['order_num', 'INT', 'NULL', '', '排序号'],
      ['begin_time', 'TIME', 'NOT NULL', '', '开放开始时间'],
      ['end_time', 'TIME', 'NOT NULL', '', '关闭时间'],
    ]
  },
  // 10（可精简）
  {
    title: '表3-10 room_category 阅览室类型表（建议精简）',
    intro: '如表3-10所示，room_category（阅览室类型表）存储了阅览室的分类信息，包括类型名称（如"自习室"、"电子阅览室"）和排序号等字段。该表字段较少，建议将类型名称直接作为 room 表的枚举字段存储，以减少表数量并简化查询关联。',
    note: '（room_category 表仅含3个字段，建议将 category_name 作为 room 表的枚举字段，直接删除本表以减少表数量）',
    rows: [
      ['category_id', 'INT', 'NOT NULL', '主键，自增', '类型唯一标识'],
      ['category_name', 'VARCHAR(50)', 'NOT NULL', '', '类型名称（如：自习室、电子阅览室）'],
      ['order_num', 'INT', 'NULL', '', '排序号'],
    ]
  },
  // 11（可精简）
  {
    title: '表3-11 room_floor 楼层信息表（建议精简）',
    intro: '如表3-11所示，room_floor（楼层信息表）存储了楼宇的楼层信息，包括楼层名称（如"一楼"、"二楼"）、楼层数字和排序号等字段。该表字段较少，建议将楼层名称直接作为 room 表的枚举字段存储，以精简表结构并降低查询关联复杂度。',
    note: '（room_floor 表仅含3个字段，建议将 floor_name 作为 room 表的枚举字段，直接删除本表以减少表数量）',
    rows: [
      ['floor_id', 'INT', 'NOT NULL', '主键，自增', '楼层唯一标识'],
      ['floor_name', 'VARCHAR(50)', 'NOT NULL', '', '楼层名称（如：一楼、二楼）'],
      ['floor_num', 'INT', 'NULL', '', '楼层数字'],
      ['order_num', 'INT', 'NULL', '', '排序号'],
    ]
  },
  // 12
  {
    title: '表3-12 room_seat 座位信息表',
    intro: '如表3-12所示，room_seat（座位信息表）以行列坐标的形式存储了阅览室内每个座位的位置信息，包括所属阅览室ID、行号、列号及座位名称等字段。该表通过 room_id 与阅览室表关联，由系统在新增阅览室时依据行列数自动批量生成座位记录，是可视化选座功能的数据基础。',
    note: '（room_seat 表主要属性说明：seat_id 为主键，room_id 为外键关联阅览室；seat_row 和 seat_column 确定座位在网格中的坐标位置）',
    rows: [
      ['seat_id', 'INT', 'NOT NULL', '主键，自增', '座位唯一标识'],
      ['room_id', 'INT', 'NOT NULL', '外键→room.room_id', '所属阅览室ID'],
      ['seat_row', 'INT', 'NOT NULL', '', '座位行号'],
      ['seat_column', 'INT', 'NOT NULL', '', '座位列号'],
      ['seat_name', 'VARCHAR(20)', 'NOT NULL', '', '座位名称（如：A01）'],
    ]
  },
  // 13
  {
    title: '表3-13 select_seat 预约记录表',
    intro: '如表3-13所示，select_seat（预约记录表）是系统预约业务的核心数据表，完整记录了每次预约的座位信息、学生信息、预约时间、签到时间窗口及当前状态等字段。该表通过 status 字段管理预约的完整生命周期（已预约→已签到→已签退/已违约），并采用冗余字段存储阅览室名称和座位名称，以避免频繁联表查询。',
    note: '（select_seat 表主要属性说明：select_id 为主键，seat_id 和 stu_id 为外键；status 字段记录预约状态完整生命周期，use_status 标记座位实时占用状态）',
    rows: [
      ['select_id', 'INT', 'NOT NULL', '主键，自增', '预约记录唯一标识'],
      ['seat_id', 'INT', 'NOT NULL', '外键→room_seat.seat_id', '预约座位ID'],
      ['status', 'VARCHAR(10)', 'NOT NULL', '', '预约状态：1已预约 2已签到 3已签退 4已取消 5已违约'],
      ['room_name', 'VARCHAR(100)', 'NULL', '', '阅览室名称（冗余存储，便于查询）'],
      ['floor_name', 'VARCHAR(50)', 'NULL', '', '楼层名称（冗余存储）'],
      ['room_id', 'INT', 'NOT NULL', '外键→room.room_id', '阅览室ID'],
      ['stu_id', 'INT', 'NOT NULL', '外键→sys_student.stu_id', '学生ID'],
      ['seat_name', 'VARCHAR(20)', 'NULL', '', '座位名称（冗余存储）'],
      ['order_time', 'DATETIME', 'NOT NULL', '', '预约提交时间'],
      ['first_time', 'DATETIME', 'NOT NULL', '', '最早允许签到时间'],
      ['last_time', 'DATETIME', 'NOT NULL', '', '最迟签到时间（超时自动取消）'],
      ['use_status', 'VARCHAR(10)', 'NOT NULL', '', '座位使用状态：0未使用 1使用中'],
      ['create_time', 'DATETIME', 'NULL', '', '签退时间'],
      ['deleted', 'INT', 'NULL', '', '删除标记：0未删除 1已删除'],
    ]
  },
  // 14（可选精简）
  {
    title: '表3-14 back_out 签到签退记录表（可选精简）',
    intro: '如表3-14所示，back_out（签到签退记录表）详细记录了每次签到和签退操作的时间、状态及关联的阅览室与座位信息，用于统计用户履约情况和异常行为分析。该表信息在一定程度上可从 select_seat 表推导，如无专项统计需求可考虑合并，以进一步精简数据库表结构。',
    note: '（back_out 表记录签到签退详情，其信息可从 select_seat 表推导，属于冗余表；若需保留历史签到详情可继续使用，否则可删除本表）',
    rows: [
      ['back_id', 'INT', 'NOT NULL', '主键，自增', '记录唯一标识'],
      ['stu_id', 'INT', 'NOT NULL', '外键→sys_student.stu_id', '学生ID'],
      ['status', 'VARCHAR(10)', 'NOT NULL', '', '签到状态：1正常签到 2迟到签到 3正常签退 4漏签退'],
      ['room_name', 'VARCHAR(100)', 'NULL', '', '阅览室名称（冗余）'],
      ['floor_name', 'VARCHAR(50)', 'NULL', '', '楼层名称（冗余）'],
      ['seat_name', 'VARCHAR(20)', 'NULL', '', '座位名称（冗余）'],
      ['order_time', 'DATETIME', 'NOT NULL', '', '对应预约时间'],
      ['last_time', 'DATETIME', 'NOT NULL', '', '最迟签到时间'],
      ['create_time', 'DATETIME', 'NULL', '', '签到/签退实际操作时间'],
    ]
  },
  // 15
  {
    title: '表3-15 notice 公告信息表',
    intro: '如表3-15所示，notice（公告信息表）存储了系统公告的完整内容，包括公告标题、富文本正文、发布日期及所属类型ID等字段，支持管理员在后台发布通知、活动预告等各类公告。该表通过 category_id 与公告类型表关联，为微信小程序端和管理后台提供分类公告展示与管理功能。',
    note: '（notice 表主要属性说明：notice_id 为主键，category_id 为外键；建议将公告类型直接作为枚举字段存入本表，以精简 notice_category 表）',
    rows: [
      ['notice_id', 'INT', 'NOT NULL', '主键，自增', '公告唯一标识'],
      ['category_id', 'INT', 'NOT NULL', '外键→notice_category.category_id', '公告类型ID'],
      ['notice_title', 'VARCHAR(100)', 'NOT NULL', '', '公告标题'],
      ['notice_text', 'TEXT', 'NOT NULL', '', '公告正文内容'],
      ['create_time', 'DATE', 'NOT NULL', '', '发布日期'],
    ]
  },
  // 16（可精简）
  {
    title: '表3-16 notice_category 公告类型表（建议精简）',
    intro: '如表3-16所示，notice_category（公告类型表）存储了公告的分类名称（如"通知"、"活动"、"规则"）和排序号等字段，为公告管理提供分类依据。该表字段较少，建议将类型名称直接作为 notice 表的枚举字段存储，以简化表结构并减少关联查询操作。',
    note: '（notice_category 表仅含基础字段，建议将类型名称作为 notice 表的枚举字段，直接删除本表）',
    rows: [
      ['category_id', 'INT', 'NOT NULL', '主键，自增', '类型唯一标识'],
      ['category_name', 'VARCHAR(50)', 'NOT NULL', '', '类型名称（如：通知、活动、规则）'],
      ['order_num', 'INT', 'NULL', '', '排序号'],
    ]
  },
  // 17
  {
    title: '表3-17 sys_lost 失物招领信息表',
    intro: '如表3-17所示，sys_lost（失物招领信息表）存储了失物与招领信息，包括物品标题、详细描述、发布日期、认领状态、物品图片及联系人电话等字段。该表通过 type 字段区分失物（0）与招领（1）两类信息，通过 status 字段标记是否已完成认领，为校园失物招领信息的集中发布与管理提供数据支持。',
    note: '（sys_lost 表主要属性说明：lost_id 为主键，type 字段区分失物和招领，status 标记是否已认领；person 和 phone 为联系人信息）',
    rows: [
      ['lost_id', 'INT', 'NOT NULL', '主键，自增', '记录唯一标识'],
      ['title', 'VARCHAR(100)', 'NOT NULL', '', '物品标题'],
      ['title_desc', 'VARCHAR(200)', 'NULL', '', '简短描述'],
      ['content', 'TEXT', 'NOT NULL', '', '详细描述'],
      ['cteate_time', 'DATE', 'NOT NULL', '', '发布日期'],
      ['status', 'VARCHAR(10)', 'NOT NULL', '', '状态：0未认领 1已认领'],
      ['type', 'VARCHAR(10)', 'NOT NULL', '', '类型：0失物 1招领'],
      ['image', 'VARCHAR(200)', 'NULL', '', '物品图片路径'],
      ['person', 'VARCHAR(50)', 'NULL', '', '联系人姓名'],
      ['phone', 'VARCHAR(20)', 'NULL', '', '联系人电话'],
    ]
  },
  // 18
  {
    title: '表3-18 sys_suggestion 意见反馈表',
    intro: '如表3-18所示，sys_suggestion（意见反馈表）存储了用户通过微信小程序端提交的意见和建议，包括反馈标题、详细内容、提交时间及处理状态等字段。该表通过 status 字段标记管理员的处理进度，为系统持续优化提供用户反馈数据支撑。',
    note: '（sys_suggestion 表主要属性说明：id 为主键，status 标记管理员是否已处理反馈；建议增加 stu_id 外键关联学生表，以便管理员跟进回复）',
    rows: [
      ['id', 'INT', 'NOT NULL', '主键，自增', '反馈唯一标识'],
      ['title', 'VARCHAR(100)', 'NOT NULL', '', '反馈标题'],
      ['content', 'TEXT', 'NOT NULL', '', '反馈详细内容'],
      ['create_time', 'DATETIME', 'NOT NULL', '', '提交时间'],
      ['status', 'VARCHAR(10)', 'NOT NULL', '', '处理状态：0未处理 1已处理'],
    ]
  },
];

// ===== 构建文档 =====
function buildTable(t) {
  const rows = [titleRow(t.title), headerRow()];
  t.rows.forEach(r => rows.push(dataRow(r)));
  const table = new Table({
    width: { size: CONTENT_W, type: WidthType.DXA },
    columnWidths: [2200, 2200, 1600, 2800, 3106],
    rows
  });
  // intro 段落放在表格前面，note 放在表格后面
  const elements = [];
  if (t.intro) elements.push(introPara(t.intro));
  elements.push(table);
  elements.push(notePara(t.note));
  return elements;
}

const children = [
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 0, after: 200 },
    children: [new TextRun({ text: '3.3 数据库设计', bold: true, size: 28, font: '黑体' })]
  }),
  new Paragraph({
    spacing: { before: 0, after: 120 },
    children: [new TextRun({ text: '3.3.1 全局表结构概览', bold: true, size: 24, font: '黑体' })]
  }),
  new Paragraph({
    spacing: { before: 0, after: 200 },
    children: [new TextRun({ text: '系统数据库采用MySQL 8，共设计18张表，涵盖用户、角色权限、阅览室座位、预约记录、公告通知、失物招领及意见反馈等核心业务实体。其中部分字典表（如专业表、阅览室类型表、楼层表、公告类型表）建议合并或精简，以减少表数量并降低关联复杂度。各表结构详细说明如下。', size: 20, font: '宋体' })]
  }),
  new Paragraph({
    spacing: { before: 200, after: 120 },
    children: [new TextRun({ text: '3.3.2 用户与权限数据表', bold: true, size: 24, font: '黑体' })]
  }),
];

// 用户与权限（表1-6）
tables.slice(0, 6).forEach(t => {
  buildTable(t).forEach(el => children.push(el));
  children.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 80 } }));
});

// 班级与专业（表7-8）
children.push(
  new Paragraph({
    spacing: { before: 200, after: 120 },
    children: [new TextRun({ text: '3.3.3 班级、专业、阅览室与座位数据表', bold: true, size: 24, font: '黑体' })]
  })
);
tables.slice(6, 12).forEach(t => {
  buildTable(t).forEach(el => children.push(el));
  children.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 80 } }));
});

// 预约与互动（表13-18）
children.push(
  new Paragraph({
    spacing: { before: 200, after: 120 },
    children: [new TextRun({ text: '3.3.4 预约记录与互动信息数据表', bold: true, size: 24, font: '黑体' })]
  })
);
tables.slice(12).forEach(t => {
  buildTable(t).forEach(el => children.push(el));
  children.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 80 } }));
});

const doc = new Document({
  sections: [{
    properties: {
      page: {
        size: { width: PAGE_W, height: 16838 },
        margin: { top: 1440, bottom: 1440, left: MARGIN_L, right: MARGIN_R }
      }
    },
    children
  }]
});

Packer.toBuffer(doc).then(buffer => {
  fs.writeFileSync('D:/00-code/code/数据库表结构_新.docx', buffer);
  console.log('生成成功：D:/00-code/code/数据库表结构_新.docx');
}).catch(err => {
  console.error('生成失败：', err);
});
