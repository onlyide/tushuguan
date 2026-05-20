const {
  Document, Packer, Paragraph, TextRun, Table, TableRow, TableCell,
  AlignmentType, BorderStyle, WidthType, ShadingType, VerticalAlign
} = require('docx');
const fs = require('fs');

// ===== 颜色 & 布局 =====
const HEADER_BG   = 'D9E2F3';   // 表头行背景（蓝灰）
const LABEL_BG    = 'EEF3FB';   // 表头列/标签列背景（淡蓝）
const WHITE       = 'FFFFFF';
const BORDER_COLOR = '8EA8C3';

const PAGE_W    = 11906;
const MARGIN_L  = 1134;
const MARGIN_R  = 1134;
const CONTENT_W = PAGE_W - MARGIN_L - MARGIN_R;  // 9638 DXA

function makeBorder() {
  return { style: BorderStyle.SINGLE, size: 6, color: BORDER_COLOR };
}
const cellBorders = {
  top: makeBorder(), bottom: makeBorder(),
  left: makeBorder(), right: makeBorder()
};

// ===== 通用单元格 =====
function mkCell(text, opts = {}) {
  const bg    = opts.bg    || WHITE;
  const bold  = opts.bold  || false;
  const align = opts.align || AlignmentType.LEFT;
  const w     = opts.w     || null;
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

// ===== 表前介绍段落 =====
function introPara(text) {
  return new Paragraph({
    spacing: { before: 160, after: 80 },
    indent: { firstLine: 440 },
    children: [new TextRun({ text, size: 20, font: '宋体' })]
  });
}

// ===== 表标题段落（居中，表格上方） =====
function titlePara(text) {
  return new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 80, after: 80 },
    children: [new TextRun({ text, size: 20, font: '宋体', bold: false })]
  });
}

// ===== 表格后空行 =====
function blankPara() {
  return new Paragraph({ spacing: { after: 160 }, children: [new TextRun('')] });
}

// ===== 功能测试表（4列：用例编号|用例名称|测试目的|测试结果） =====
// 列宽分配（总 9638 DXA）
const FUNC_COLS = [1200, 2000, 3200, 3238]; // sum=9638
const FUNC_HEADERS = ['用例编号', '用例名称', '测试目的', '测试结果'];

function buildFuncTable(t) {
  // 标题行（合并4列）
  const titleRow = new TableRow({
    children: [mkCell(t.title, {
      bg: HEADER_BG, bold: true, align: AlignmentType.CENTER,
      w: CONTENT_W, colspan: 4
    })]
  });
  // 表头行
  const headerRow = new TableRow({
    children: FUNC_HEADERS.map((h, i) =>
      mkCell(h, { bg: LABEL_BG, bold: true, align: AlignmentType.CENTER, w: FUNC_COLS[i] })
    )
  });
  // 数据行
  const dataRows = t.rows.map(r =>
    new TableRow({
      children: r.map((c, i) =>
        mkCell(c, {
          align: i === 0 ? AlignmentType.CENTER : AlignmentType.LEFT,
          w: FUNC_COLS[i]
        })
      )
    })
  );

  const table = new Table({
    width: { size: CONTENT_W, type: WidthType.DXA },
    columnWidths: FUNC_COLS,
    rows: [titleRow, headerRow, ...dataRows]
  });

  const els = [];
  if (t.intro) els.push(introPara(t.intro));
  els.push(titlePara(t.tableTitle));
  els.push(table);
  els.push(blankPara());
  return els;
}

// ===== 性能测试表（7列：用例编号|接口名称|并发用户数|测试目的|平均响应时间|错误率|测试结论） =====
const PERF_COLS = [720, 2100, 900, 1560, 1200, 1440, 718];
const PERF_HEADERS = ['用例编号', '接口名称', '并发用户数', '测试目的', '平均响应时间', '错误率', '测试结论'];

function buildPerfTable(t) {
  const titleRow = new TableRow({
    children: [mkCell(t.title, {
      bg: HEADER_BG, bold: true, align: AlignmentType.CENTER,
      w: CONTENT_W, colspan: 7
    })]
  });
  const headerRow = new TableRow({
    children: PERF_HEADERS.map((h, i) =>
      mkCell(h, { bg: LABEL_BG, bold: true, align: AlignmentType.CENTER, w: PERF_COLS[i] })
    )
  });
  const dataRows = t.rows.map(r =>
    new TableRow({
      children: r.map((c, i) =>
        mkCell(c, {
          align: i === 0 || i === 2 || i === 6 ? AlignmentType.CENTER : AlignmentType.LEFT,
          w: PERF_COLS[i]
        })
      )
    })
  );

  const table = new Table({
    width: { size: CONTENT_W, type: WidthType.DXA },
    columnWidths: PERF_COLS,
    rows: [titleRow, headerRow, ...dataRows]
  });

  const els = [];
  if (t.intro) els.push(introPara(t.intro));
  els.push(titlePara(t.tableTitle));
  els.push(table);
  els.push(blankPara());
  return els;
}

// ===== 移动端兼容性表（6列：用例编号|测试设备|操作系统|微信版本|测试目的|测试结果） =====
const COMPAT_MOBILE_COLS = [720, 1500, 1200, 900, 2920, 2398];
const COMPAT_MOBILE_HEADERS = ['用例编号', '测试设备', '操作系统', '微信版本', '测试目的', '测试结果'];

// ===== 浏览器兼容性表（5列：用例编号|浏览器|版本|测试目的|测试结果） =====
const COMPAT_BROWSER_COLS = [720, 1200, 900, 3920, 2898];
const COMPAT_BROWSER_HEADERS = ['用例编号', '浏览器', '版本', '测试目的', '测试结果'];

function buildCompatTable(t) {
  const isMobile = t.type === 'mobile';
  const cols    = isMobile ? COMPAT_MOBILE_COLS    : COMPAT_BROWSER_COLS;
  const headers = isMobile ? COMPAT_MOBILE_HEADERS : COMPAT_BROWSER_HEADERS;
  const colCount = cols.length;

  const titleRow = new TableRow({
    children: [mkCell(t.title, {
      bg: HEADER_BG, bold: true, align: AlignmentType.CENTER,
      w: CONTENT_W, colspan: colCount
    })]
  });
  const headerRow = new TableRow({
    children: headers.map((h, i) =>
      mkCell(h, { bg: LABEL_BG, bold: true, align: AlignmentType.CENTER, w: cols[i] })
    )
  });
  const dataRows = t.rows.map(r =>
    new TableRow({
      children: r.map((c, i) =>
        mkCell(c, {
          align: i === 0 || i === (colCount - 1) ? AlignmentType.CENTER : AlignmentType.LEFT,
          w: cols[i]
        })
      )
    })
  );

  const table = new Table({
    width: { size: CONTENT_W, type: WidthType.DXA },
    columnWidths: cols,
    rows: [titleRow, headerRow, ...dataRows]
  });

  const els = [];
  if (t.intro) els.push(introPara(t.intro));
  els.push(titlePara(t.tableTitle));
  els.push(table);
  els.push(blankPara());
  return els;
}

// ===== 环境表（2列） =====
const ENV_COLS = [2400, CONTENT_W - 2400];
function buildEnvTable(t) {
  const headerRow = new TableRow({
    children: t.headers.map((h, i) =>
      mkCell(h, { bg: LABEL_BG, bold: true, align: AlignmentType.CENTER, w: ENV_COLS[i] })
    )
  });
  const dataRows = t.rows.map(r =>
    new TableRow({
      children: r.map((c, i) =>
        mkCell(c, { align: AlignmentType.LEFT, w: ENV_COLS[i] })
      )
    })
  );
  const table = new Table({
    width: { size: CONTENT_W, type: WidthType.DXA },
    columnWidths: ENV_COLS,
    rows: [headerRow, ...dataRows]
  });
  const els = [];
  if (t.intro) els.push(introPara(t.intro));
  els.push(titlePara(t.tableTitle));
  els.push(table);
  els.push(blankPara());
  return els;
}

// =====================================================================
// ===== 表数据定义 =====
// =====================================================================

// 表5-1 测试硬件环境
const t5_1 = {
  tableTitle: '表5-1 测试硬件环境配置',
  intro: '如表5-1所示，本次测试的硬件环境以普通开发机为基础，模拟实际部署场景，覆盖服务器端与客户端设备。测试环境涵盖 Android 与 iOS 两类移动终端及平板设备，以满足多端兼容性验证需求。',
  headers: ['设备类型', '硬件配置'],
  rows: [
    ['应用服务器', 'Intel Core i7-12700H / 16GB RAM / 512GB SSD'],
    ['数据库服务器', '本地 MySQL 8.0（与应用同机部署）'],
    ['测试手机（Android）', '小米11 / 8GB RAM / 2400×1080 分辨率'],
    ['测试手机（iOS）', 'iPhone 14 / 6GB RAM / 2556×1179 分辨率'],
    ['测试平板', 'iPad Air / 8GB RAM / 2360×1640 分辨率'],
  ]
};

// 表5-2 测试软件环境
const t5_2 = {
  tableTitle: '表5-2 测试软件环境配置',
  intro: '如表5-2所示，本次测试的软件环境与系统实际运行环境保持一致，涵盖操作系统、JDK、数据库、前后端框架及测试工具等核心组件。各组件版本均为系统开发阶段所选定的稳定版本，能够真实反映系统的生产运行状态。',
  headers: ['组件', '版本 / 说明'],
  rows: [
    ['操作系统', 'Windows 11 家庭版'],
    ['JDK', 'OpenJDK 11.0.21'],
    ['数据库', 'MySQL 8.0.35'],
    ['后端框架', 'Spring Boot2.4.4 / MyBatis-Plus 3.4.2'],
    ['前端框架（管理后台）', 'Vue 3.3 / Vite 4 / Element Plus 2.4'],
    ['小程序框架', 'uni-app 3.x（编译目标：微信小程序）'],
    ['微信开发者工具', '1.06.x（用于小程序预览与调试）'],
    ['接口测试工具', 'Postman v10.x / Apifox'],
    ['浏览器（后台测试）', 'Chrome 120 / Edge 120'],
  ]
};

// 表5-3 用户注册与登录
const t5_3 = {
  title: '表5-3 用户注册与登录功能测试用例',
  tableTitle: '表5-3 用户注册与登录功能测试用例',
  intro: '如表5-3所示，用户注册与登录模块测试覆盖了合法注册、学号重复注册、密码为空等边界情况，以及正常登录、密码错误、账号为空等多种登录场景。测试结果表明，前端表单校验与后端接口均能有效拦截非法请求，保障账号安全。',
  rows: [
    ['M-01', '学生注册成功', '验证合法学号与密码能正常注册', '通过'],
    ['M-02', '学号重复注册', '验证重复学号无法注册', '通过'],
    ['M-03', '密码为空注册', '验证密码为空时注册被拦截', '通过'],
    ['M-04', '学生登录成功', '验证合法账号能正常登录', '通过'],
    ['M-05', '密码错误登录', '验证错误密码无法登录', '通过'],
    ['M-06', '账号为空登录', '验证空账号无法提交', '通过'],
  ]
};

// 表5-4 阅览室与座位预约
const t5_4 = {
  title: '表5-4 阅览室列表与座位预约功能测试用例',
  tableTitle: '表5-4 阅览室列表与座位预约功能测试用例',
  intro: '如表5-4所示，阅览室与座位预约模块测试包含了正常预约、违约拦截、重复预约、跨门禁时间及座位已占用等多个典型场景。测试结果表明，系统的预约校验逻辑完整，能有效保障座位资源的合理分配与数据一致性。',
  rows: [
    ['M-07', '阅览室列表正常加载', '验证首页能正确展示阅览室', '通过'],
    ['M-08', '阅览室详情与座位展示', '验证点击阅览室后正确展示座位矩阵', '通过'],
    ['M-09', '正常预约座位', '验证合法条件下能成功预约', '通过'],
    ['M-10', '违约3次后预约被拒', '验证信用积分机制生效', '通过'],
    ['M-11', '重复预约同一座位', '验证同一学生不能重复预约同一时段', '通过'],
    ['M-12', '跨门禁时间预约', '验证预约时间必须在阅览室开放时间内', '通过'],
    ['M-13', '座位已被占用时预约', '验证已被预约的座位无法再次预约', '通过'],
  ]
};

// 表5-5 签到与签退
const t5_5 = {
  title: '表5-5 签到与签退功能测试用例',
  tableTitle: '表5-5 签到与签退功能测试用例',
  intro: '如表5-5所示，签到与签退模块测试覆盖了准时签到、迟到签到、提前签到拦截、正常签退及漏签退自动处理等场景。测试结果表明，系统的三段式时间判断逻辑与定时任务均能正确执行，违约记录准确写入数据库。',
  rows: [
    ['M-14', '正常签到（准时）', '验证在允许签到时间范围内正常签到', '通过'],
    ['M-15', '迟到签到', '验证超过最晚签到时间标记为迟到', '通过'],
    ['M-16', '未到签到时间尝试签到', '验证过早签到被拦截', '通过'],
    ['M-17', '正常签退', '验证座位使用完毕后正常签退', '通过'],
    ['M-18', '漏签退自动处理', '验证未签退记录在定时任务中标记为违约', '通过'],
  ]
};

// 表5-6 我的预约
const t5_6 = {
  title: '表5-6 我的预约功能测试用例',
  tableTitle: '表5-6 我的预约功能测试用例',
  intro: '如表5-6所示，我的预约模块测试验证了预约列表查看、预约取消及已签到状态下取消拦截等核心功能。测试结果表明，系统能根据预约状态准确控制操作权限，保障数据一致性。',
  rows: [
    ['M-19', '查看我的预约列表', '验证能正确展示当前学生的所有预约', '通过'],
    ['M-20', '取消预约', '验证在签到前可以取消预约', '通过'],
    ['M-21', '已签到后取消预约', '验证已签到状态不允许取消', '通过'],
  ]
};

// 表5-7 失物招领
const t5_7 = {
  title: '表5-7 失物招领功能测试用例',
  tableTitle: '表5-7 失物招领功能测试用例',
  intro: '如表5-7所示，失物招领模块测试涵盖了失物发布、招领发布、详情查看、认领操作及空内容拦截等场景。测试结果表明，小程序端失物招领功能运行正常，数据写入与状态流转均符合设计预期。',
  rows: [
    ['M-22', '发布失物信息', '验证可以正常发布失物信息', '通过'],
    ['M-23', '发布招领信息', '验证可以正常发布招领信息', '通过'],
    ['M-24', '查看失物详情', '验证点击失物列表项能进入详情页', '通过'],
    ['M-25', '认领失物', '验证失主可以认领自己的失物', '通过'],
    ['M-26', '空内容发布失物', '验证空内容被拦截', '通过'],
  ]
};

// 表5-8 公告与意见反馈
const t5_8 = {
  title: '表5-8 公告与意见反馈功能测试用例',
  tableTitle: '表5-8 公告与意见反馈功能测试用例',
  intro: '如表5-8所示，公告与意见反馈模块测试涵盖了公告列表加载、公告详情查看、意见反馈提交及空内容拦截等场景。测试结果表明，富文本公告内容能够正确渲染，反馈提交逻辑完整有效。',
  rows: [
    ['M-27', '公告列表加载', '验证首页能正常加载公告列表', '通过'],
    ['M-28', '公告详情查看', '验证点击公告能查看完整内容', '通过'],
    ['M-29', '提交意见反馈', '验证用户可以正常提交反馈', '通过'],
    ['M-30', '空内容提交反馈', '验证空反馈内容被拦截', '通过'],
  ]
};

// 表5-9 管理后台登录与系统管理
const t5_9 = {
  title: '表5-9 管理后台登录与系统管理测试用例',
  tableTitle: '表5-9 管理后台登录与系统管理测试用例',
  intro: '如表5-9所示，管理后台登录与系统管理测试涵盖了正常登录、验证码错误、Token 过期拦截、菜单新增及角色权限分配等场景。测试结果表明，Spring Security 鉴权体系运行正常，角色权限控制效果符合预期。',
  rows: [
    ['W-01', '管理员登录成功', '验证合法管理员账号能正常登录', '通过'],
    ['W-02', '验证码错误登录', '验证错误验证码无法登录', '通过'],
    ['W-03', 'Token过期后访问接口', '验证过期 Token 被拦截', '通过'],
    ['W-04', '菜单管理新增菜单', '验证管理员可以新增菜单项', '通过'],
    ['W-05', '角色权限分配', '验证可以为角色分配菜单权限', '通过'],
  ]
};

// 表5-10 学生与阅览室管理
const t5_10 = {
  title: '表5-10 学生与阅览室管理测试用例',
  tableTitle: '表5-10 学生与阅览室管理测试用例',
  intro: '如表5-10所示，学生与阅览室管理测试验证了学生信息的新增、编辑、停用操作，以及阅览室新增（含自动批量生成座位）、座位布局修改和阅览室停用等场景。测试结果表明，各管理操作均能正确执行，数据库写入与前端展示保持一致。',
  rows: [
    ['W-06', '新增学生', '验证管理员可以新增学生信息', '通过'],
    ['W-07', '编辑学生信息', '验证可以修改学生信息', '通过'],
    ['W-08', '停用学生账号', '验证可以停用学生账号', '通过'],
    ['W-09', '新增阅览室', '验证管理员可以新增阅览室', '通过'],
    ['W-10', '编辑阅览室座位布局', '验证可以修改座位行列数', '通过'],
    ['W-11', '停用阅览室', '验证停用后小程序端不可见', '通过'],
  ]
};

// 表5-11 预约管理与公告管理
const t5_11 = {
  title: '表5-11 预约管理与公告管理测试用例',
  tableTitle: '表5-11 预约管理与公告管理测试用例',
  intro: '如表5-11所示，预约管理与公告管理测试验证了管理员对预约记录的多维度查询与强制取消操作，以及富文本公告的新增、编辑和删除功能。测试结果表明，管理后台的数据管理功能完整，后端动态查询与数据更新均符合预期。',
  rows: [
    ['W-12', '预约记录查询与筛选', '验证可以按学生姓名、日期筛选预约记录', '通过'],
    ['W-13', '管理员强制取消预约', '验证管理员可以代为取消预约', '通过'],
    ['W-14', '新增公告（富文本）', '验证可以发布图文混排公告', '通过'],
    ['W-15', '编辑公告', '验证可以修改已发布公告', '通过'],
    ['W-16', '删除公告', '验证可以删除公告', '通过'],
  ]
};

// 表5-12 接口性能测试
const t5_12 = {
  title: '表5-12 接口性能测试用例及结果',
  tableTitle: '表5-12 接口性能测试用例及结果',
  intro: '如表5-12所示，本次使用 Apifox 对系统7个核心接口进行并发压力测试，并发用户数设置在30至100之间，模拟真实使用场景。测试结果表明，各接口平均响应时间均低于200ms，错误率为0%，系统并发性能满足预期需求。',
  rows: [
    ['P-01', '/wxapi/allApi/wxLogin', '50', '测试登录接口并发能力', '120ms', '0%', '通过'],
    ['P-02', '/wxapi/allApi/getRoomList', '100', '测试阅览室列表查询性能', '85ms', '0%', '通过'],
    ['P-03', '/wxapi/allApi/getSeatList', '100', '测试座位矩阵查询性能', '95ms', '0%', '通过'],
    ['P-04', '/wxapi/allApi/addSelectSeat', '50', '测试预约接口并发安全性', '180ms', '0%', '通过'],
    ['P-05', '/wxapi/allApi/addSelectSeat（并发冲突）', '20（同一座位）', '测试并发预约同一座位的原子性', '—', '仅1人成功，其余返回"座位已被预约"', '通过'],
    ['P-06', '/wxapi/allApi/getNoticeList', '100', '测试公告列表查询性能', '75ms', '0%', '通过'],
    ['P-07', '管理后台 /sysNotice/getList', '30', '测试后台分页查询性能', '110ms', '0%', '通过'],
  ]
};

// 表5-13 移动端兼容性
const t5_13 = {
  title: '表5-13 小程序端兼容性测试用例及结果',
  tableTitle: '表5-13 小程序端兼容性测试用例及结果',
  type: 'mobile',
  intro: '如表5-13所示，小程序端兼容性测试覆盖了 iOS 高版本与低版本、Android 主流机型、鸿蒙系统、平板及小屏设备等6种典型终端场景。测试结果表明，基于 rpx 自适应单位的 uni-app 框架能够在各类设备上正确渲染界面，功能完整无异常。',
  rows: [
    ['C-01', 'iPhone 14', 'iOS 17.0', '8.0.50', '验证小程序在 iOS 高版本下的 UI 适配与功能完整性', '正常'],
    ['C-02', 'iPhone 11', 'iOS 15.0', '8.0.50', '验证小程序在 iOS 低版本的兼容性', '正常'],
    ['C-03', '小米11（Android）', 'Android 13', '8.0.50', '验证小程序在 Android 主流机型上的表现', '正常'],
    ['C-04', '华为 Mate 50（Android）', 'HarmonyOS 4.0', '8.0.50', '验证小程序在鸿蒙系统下的兼容性', '正常'],
    ['C-05', 'iPad Air（平板）', 'iPadOS 17.0', '8.0.50', '验证小程序在平板大屏下的布局适配', '正常（有留白，功能完整）'],
    ['C-06', '红米 Note 12（小屏）', 'Android 13', '8.0.50', '验证小程序在小屏设备下的布局是否错位', '正常（rpx 自适应）'],
  ]
};

// 表5-14 浏览器兼容性
const t5_14 = {
  title: '表5-14 管理后台浏览器兼容性测试用例及结果',
  tableTitle: '表5-14 管理后台浏览器兼容性测试用例及结果',
  type: 'browser',
  intro: '如表5-14所示，管理后台浏览器兼容性测试覆盖了 Chrome、Edge、Firefox 和 Safari 四款主流浏览器。测试结果表明，基于 Vue 3 + Vite 构建的管理后台在各浏览器下功能均正常运行，无样式错乱或功能缺失问题。',
  rows: [
    ['C-07', 'Chrome', '120+', '验证管理后台在 Chrome 下的功能完整性', '正常'],
    ['C-08', 'Edge', '120+', '验证管理后台在 Edge 下的功能完整性', '正常'],
    ['C-09', 'Firefox', '115+', '验证管理后台在 Firefox 下的兼容性', '正常'],
    ['C-10', 'Safari', '17+', '验证管理后台在 Safari 下的兼容性', '正常'],
  ]
};

// =====================================================================
// ===== 生成文档 =====
// =====================================================================
const sectionChildren = [];

// 环境表（表5-1、5-2）
buildEnvTable(t5_1).forEach(el => sectionChildren.push(el));
buildEnvTable(t5_2).forEach(el => sectionChildren.push(el));

// 功能测试表（表5-3 ~ 5-11）
[t5_3, t5_4, t5_5, t5_6, t5_7, t5_8, t5_9, t5_10, t5_11].forEach(t => {
  buildFuncTable(t).forEach(el => sectionChildren.push(el));
});

// 性能测试表（表5-12）
buildPerfTable(t5_12).forEach(el => sectionChildren.push(el));

// 兼容性表（表5-13、5-14）
buildCompatTable(t5_13).forEach(el => sectionChildren.push(el));
buildCompatTable(t5_14).forEach(el => sectionChildren.push(el));

const doc = new Document({
  sections: [{
    properties: {
      page: {
        size: { width: PAGE_W, height: 16838 },
        margin: { top: 1440, bottom: 1440, left: MARGIN_L, right: MARGIN_R }
      }
    },
    children: sectionChildren
  }]
});

Packer.toBuffer(doc).then(buffer => {
  fs.writeFileSync('D:/00-code/code/第五章_测试表_4列.docx', buffer);
  console.log('生成成功：D:/00-code/code/第五章_测试表_4列.docx');
  console.log('文件大小：' + buffer.length + ' 字节');
}).catch(err => {
  console.error('生成失败：', err);
});
