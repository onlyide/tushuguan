const {
  Document, Packer, Paragraph, TextRun, Table, TableRow, TableCell,
  AlignmentType, BorderStyle, WidthType, ShadingType, VerticalAlign,
  HeadingLevel
} = require('docx');
const fs = require('fs');

// ===== 用例规约表数据 =====
const useCaseTables = [
  {
    title: '表2-1 登录注册用例规约表',
    id: 'UC-S01',
    name: '登录注册',
    desc: '学生通过微信小程序进行账号注册或登录，获取系统访问权限。注册时填写班级、学号和密码；登录时输入学号和密码，系统验证通过后返回JWT Token并进入主页。',
    actor: '学生',
    pre: '学生已安装并打开图书馆座位预约小程序；网络连接正常。',
    post: '登录成功后，系统颁发JWT Token，学生进入小程序主页，可使用预约等功能；注册成功后，账号信息保存至数据库，学生可使用新账号登录。',
    stakeholder: '学生：希望快速完成身份验证，顺利进入系统使用各项功能。\n图书馆管理员：希望学生信息真实有效，便于管理预约记录。',
    basic: '1. 学生打开小程序，系统显示登录页面。\n2. 学生输入学号和密码，点击「登录」按钮。\n3. 系统校验学号与密码是否匹配。\n4. 系统生成JWT Token并返回，学生成功进入主页。',
    extend: '2a. 学生点击「注册」链接，跳转注册页面：\n  2a-1. 学生填写班级、学号、密码和确认密码。\n  2a-2. 系统校验两次密码是否一致，学号是否已注册。\n  2a-3. 校验通过后，注册成功并跳转登录页。\n3a. 学号或密码不匹配：系统提示「账号或密码错误」。\n3b. 账号被禁用：系统提示「账号已被禁用，请联系管理员」。',
    fields: '学号（stuNum，字符串，必填，唯一）\n密码（password，字符串，必填，MD5加密存储）\n班级（className，字符串，注册必填）\n确认密码（confirmPassword，字符串，注册必填）',
    rules: 'BR-S01-1：学号为系统唯一标识，同一学号不允许重复注册。\nBR-S01-2：密码在传输和存储时均进行加密处理。\nBR-S01-3：JWT Token有效期为24小时，过期需重新登录。',
    note: '登录接口：POST /stuUser/login；注册接口：POST /stuUser/register。Token存储于微信本地缓存，每次请求时附带于请求头Authorization字段。'
  },
  {
    title: '表2-2 座位预约用例规约表',
    id: 'UC-S02',
    name: '座位预约',
    desc: '学生在小程序中浏览阅览室及其座位信息，选择空闲座位并提交预约申请，系统记录预约信息。学生还可对已有预约执行签到、签退和取消操作。',
    actor: '学生',
    pre: '学生已登录系统（持有有效JWT Token）；至少存在一个开放状态的阅览室；目标座位处于空闲状态。',
    post: '预约成功后，系统创建预约记录（状态为「已预约」），对应座位状态变更为「已占用」；签到后座位状态变更为「使用中」；签退或取消后座位状态恢复为「空闲」。',
    stakeholder: '学生：希望便捷地找到并预约到合适的座位，按时到达使用，并能灵活取消。\n图书馆管理员：希望座位资源被合理分配，减少空预约浪费。',
    basic: '1. 学生进入小程序主页，系统显示阅览室列表（名称、开放时间、可用座位数）。\n2. 学生选择一个阅览室，系统跳转至座位详情页，以网格形式展示所有座位及其状态（空闲/占用）。\n3. 学生选择一个空闲座位，系统跳转至预约确认页。\n4. 学生选择预约时间段，点击「确认预约」。\n5. 系统校验预约条件，预约成功，创建预约记录。',
    extend: '3a. 所选座位已被他人预约：系统提示「该座位已被预约，请选择其他座位」，返回步骤2。\n5a. 时间段与已有预约冲突：系统提示「该时间段已有预约，请重新选择时间」。\n5b. 超出每日预约次数上限：系统提示「今日预约次数已达上限」。',
    fields: '阅览室ID（roomId，整数，必填）\n座位ID（seatId，整数，必填）\n学生ID（stuId，整数，系统自动填充）\n预约开始时间（startTime，日期时间，必填）\n预约结束时间（endTime，日期时间，必填）',
    rules: 'BR-S02-1：同一学生同一时间段只能预约一个座位。\nBR-S02-2：预约时间段须在阅览室开放时间范围内。\nBR-S02-3：学生须在预约开始时间15分钟内完成签到，否则系统自动取消预约。',
    note: '预约接口：POST /selectSeat/add；签到接口：PUT /selectSeat/signIn/{id}；签退接口：PUT /selectSeat/signOut/{id}；取消接口：PUT /selectSeat/cancel/{id}。'
  },
  {
    title: '表2-3 公告查询用例规约表',
    id: 'UC-S03',
    name: '公告查询',
    desc: '学生在小程序中查看图书馆发布的各类公告，包括规章制度、开放时间调整、活动通知等，获取图书馆最新动态。',
    actor: '学生',
    pre: '学生已登录系统；系统中存在已发布的公告。',
    post: '学生成功浏览到所需公告内容；系统记录公告查看行为（如有统计需求）。',
    stakeholder: '学生：希望及时获取图书馆最新通知，了解开放时间、规定等信息。\n图书馆管理员：希望发布的公告能被学生有效接收，减少重复咨询。',
    basic: '1. 学生进入小程序「公告」页面，系统向后端发起公告列表请求。\n2. 系统返回公告列表，按发布时间倒序排列，展示公告标题和发布日期。\n3. 学生浏览公告列表，点击感兴趣的公告标题。\n4. 系统跳转至公告详情页，展示公告完整内容。',
    extend: '2a. 暂无公告：系统显示「暂无公告信息」的空状态提示。\n2b. 网络请求失败：系统显示「加载失败，请检查网络后重试」提示，并提供刷新按钮。\n3a. 公告列表较长，学生可上拉加载更多公告。',
    fields: '公告ID（noticeId，整数，系统自动生成）\n公告标题（title，字符串，必填）\n公告内容（content，文本，必填）\n发布时间（createTime，日期时间，系统自动生成）\n公告类型（categoryId，整数，关联公告类型表）',
    rules: 'BR-S03-1：仅展示已发布状态的公告，草稿和已下架公告不对学生可见。\nBR-S03-2：公告列表默认按发布时间降序排列，最新公告展示在最前。',
    note: '公告列表接口：GET /notice/list；公告详情接口：GET /notice/{id}。'
  },
  {
    title: '表2-4 个人中心用例规约表',
    id: 'UC-S04',
    name: '个人中心',
    desc: '学生在小程序个人中心页面查看和管理个人信息，包括修改密码、查看预约历史记录、提交意见反馈及退出登录等功能。',
    actor: '学生',
    pre: '学生已登录系统，持有有效JWT Token。',
    post: '密码修改成功后，旧Token失效，学生需重新登录；历史记录加载完成后可供查阅；意见反馈提交成功后，记录保存至数据库供管理员查看。',
    stakeholder: '学生：希望能便捷地管理个人账号信息，查询自己的预约历史，反映问题和建议。\n图书馆管理员：希望收集学生的意见反馈，用于改进服务。',
    basic: '1. 学生点击小程序底部导航「我的」，进入个人中心页面。\n2. 系统显示学生姓名、学号、班级等基本信息，以及功能列表（修改密码、我的预约、意见反馈、退出登录）。\n3. 学生点击相应功能入口，执行对应操作。',
    extend: '3a. 学生点击「我的预约」：系统加载并展示该学生所有预约记录，按时间倒序排列。\n3b. 学生点击「意见反馈」：学生在输入框中填写反馈内容并提交，系统保存记录并提示「提交成功」。\n3c. 学生点击「退出登录」：系统清除本地缓存Token，跳转至登录页。',
    fields: '学生姓名（stuName，字符串）\n学号（stuNum，字符串）\n班级（className，字符串）\n原密码（oldPassword，字符串，修改密码时必填）\n新密码（newPassword，字符串，修改密码时必填）\n意见内容（content，文本，反馈时必填）',
    rules: 'BR-S04-1：修改密码成功后，原JWT Token立即失效，必须重新登录。\nBR-S04-2：新密码不能与原密码相同。\nBR-S04-3：密码长度不少于6位。',
    note: '修改密码接口：PUT /stuUser/updatePassword；意见反馈接口：POST /feedback/add。'
  },
  {
    title: '表2-5 失物招领管理（学生端）用例规约表',
    id: 'UC-S05',
    name: '失物招领管理（学生端）',
    desc: '学生可在小程序失物招领页面发布失物信息或查看已登记的失物招领列表，帮助找回丢失物品或归还捡到的物品。',
    actor: '学生',
    pre: '学生已登录系统；网络连接正常。',
    post: '失物信息成功发布后，记录保存至数据库，其他用户可在列表中查看；学生成功浏览到失物招领列表信息。',
    stakeholder: '学生：希望通过平台快速找到丢失物品，或登记捡到的物品帮助他人。\n图书馆管理员：希望统一管理失物信息，维护图书馆秩序。',
    basic: '1. 学生点击小程序底部导航「失物招领」，系统向后端请求失物招领列表。\n2. 系统返回失物招领列表，展示物品名称、描述、发布时间和联系方式。\n3. 学生浏览列表，可点击查看详情。\n4. 学生点击「发布」按钮，填写失物信息并提交。\n5. 系统校验必填项，保存成功后提示「发布成功」。',
    extend: '2a. 列表为空：系统显示「暂无失物招领信息」空状态提示。\n3a. 学生点击某条失物记录：系统跳转至详情页，展示完整描述和联系信息。\n6a. 必填项未填写：系统高亮缺失字段并提示「请填写完整信息」。',
    fields: '失物ID（lostId，整数，系统自动生成）\n物品名称（itemName，字符串，必填）\n物品描述（description，文本，必填）\n拾取地点（location，字符串，必填）\n联系方式（contact，字符串，必填）\n物品图片（imgUrl，字符串，选填）',
    rules: 'BR-S05-1：发布失物信息时，物品名称、描述、地点和联系方式为必填项。\nBR-S05-2：物品照片大小不超过5MB，支持JPG/PNG格式。\nBR-S05-3：学生仅可删除自己发布的失物信息。',
    note: '失物列表接口：GET /lost/list；发布接口：POST /lost/add；删除接口：DELETE /lost/{id}。'
  },
  {
    title: '表2-6 首页数据统计用例规约表',
    id: 'UC-A01',
    name: '首页数据统计',
    desc: '管理员登录Web后台后，在首页查看图书馆座位预约系统的综合数据统计报表，包括当日预约总数、当前在馆人数、座位使用率等关键指标，以及预约趋势折线图和阅览室使用占比图。',
    actor: '管理员',
    pre: '管理员已成功登录Web后台系统；系统中存在历史预约数据。',
    post: '管理员看到最新的数据统计信息，图表数据与数据库实时同步。',
    stakeholder: '图书馆管理员：希望直观了解图书馆使用情况，以便合理分配资源和制定管理策略。\n图书馆领导：希望通过数据报表评估服务效果和使用率。',
    basic: '1. 管理员登录后台，系统跳转至首页（Dashboard）。\n2. 系统向后端请求统计数据（当日预约数、当前在馆人数、座位总数、可用座位数）。\n3. 系统在首页以卡片形式展示关键指标数值。\n4. 系统以ECharts折线图展示最近7天预约趋势。\n5. 系统以饼图展示各阅览室使用占比。',
    extend: '2a. 数据加载中：系统在数字卡片和图表区域显示加载动画。\n2b. 数据请求失败：系统显示「数据加载失败，请刷新页面重试」提示。\n6a. 管理员点击页面刷新按钮：系统重新请求最新统计数据并更新展示。',
    fields: '当日预约总数（todayCount，整数）\n当前在馆人数（currentCount，整数）\n座位总数（totalSeats，整数）\n可用座位数（availableSeats，整数）\n最近7天日期（dateList，日期数组）\n最近7天预约数（countList，整数数组）',
    rules: 'BR-A01-1：统计数据须实时反映数据库最新状态，页面加载时自动刷新。\nBR-A01-2：趋势图默认展示最近7天数据。\nBR-A01-3：所有统计数据按自然日计算，跨日自动清零重计。',
    note: '统计接口：GET /dashboard/statistics；趋势数据接口：GET /dashboard/trend。前端图表库使用ECharts 5.x。'
  },
  {
    title: '表2-7 阅览室管理用例规约表',
    id: 'UC-A02',
    name: '阅览室管理',
    desc: '管理员在Web后台对阅览室信息进行全生命周期管理，包括新增阅览室、编辑阅览室基本信息（名称、容量、开放时间）、管理阅览室内的座位（新增、启用/禁用座位），以及开放/关闭阅览室等操作。',
    actor: '管理员',
    pre: '管理员已登录Web后台系统并拥有阅览室管理权限。',
    post: '阅览室信息变更（新增/修改/状态变更）成功后，数据持久化至数据库，变更结果实时反映在小程序端供学生查看。',
    stakeholder: '图书馆管理员：希望方便地维护阅览室基本信息，灵活控制阅览室开放状态。\n学生：希望小程序中展示准确的阅览室信息和可用座位。',
    basic: '1. 管理员进入「阅览室管理」页面，系统展示阅览室列表（编号、名称、容量、开放时间、状态）。\n2. 管理员点击「新增阅览室」按钮，系统弹出新增对话框。\n3. 管理员填写阅览室名称、容量、楼层、开放时间等信息。\n4. 点击「保存」，系统校验必填项，保存成功后列表刷新显示新阅览室。\n5. 管理员可点击「编辑」修改已有阅览室信息。\n6. 管理员可点击「座位管理」进入座位列表，新增或调整座位状态。',
    extend: '4a. 必填项为空：系统提示「请填写完整信息」并标红缺失字段。\n4b. 开放时间格式不合法：系统提示「时间格式不正确」。\n8a. 关闭阅览室时存在未完成的预约：系统提示「该阅览室存在进行中的预约，确认关闭将取消相关预约」，管理员二次确认后执行。',
    fields: '阅览室ID（roomId，整数，系统自动生成）\n阅览室名称（roomName，字符串，必填）\n座位容量（capacity，整数，必填）\n开放开始时间（openTime，时间，必填）\n关闭时间（closeTime，时间，必填）\n楼层（floorId，整数，必填）\n阅览室类型（categoryId，整数，必填）\n开放状态（status，枚举：0关闭/1开放）',
    rules: 'BR-A02-1：阅览室名称在系统内唯一，不允许重复。\nBR-A02-2：关闭状态的阅览室不对学生小程序端展示，也不接受预约。\nBR-A02-3：被禁用的座位不在小程序选座页面显示。',
    note: '阅览室接口：GET/POST/PUT /room；座位接口：GET/POST/PUT /seat。'
  },
  {
    title: '表2-8 失物招领管理（管理员端）用例规约表',
    id: 'UC-A03',
    name: '失物招领管理（管理员端）',
    desc: '管理员在Web后台查看、审核学生提交的失物招领信息，对不合规内容进行删除或下架处理，维护失物招领板块的内容质量和秩序。',
    actor: '管理员',
    pre: '管理员已登录Web后台系统；学生端已有失物招领记录提交。',
    post: '审核通过的记录继续对外展示；被删除的记录从数据库中移除或标记为不可见，学生端不再展示该条信息。',
    stakeholder: '图书馆管理员：希望维护失物招领信息的准确性和规范性，避免垃圾信息。\n学生：希望看到真实有效的失物信息，通过平台成功找回物品。',
    basic: '1. 管理员进入「失物招领管理」页面，系统展示所有失物招领记录列表（物品名称、描述、发布时间、发布人、状态）。\n2. 管理员可按关键词、发布时间、状态对列表进行筛选。\n3. 管理员点击某条记录查看详情。\n4. 管理员点击「删除」，系统弹出确认弹窗，确认后删除该记录。',
    extend: '2a. 无符合条件的记录：系统显示空状态提示「暂无相关失物招领记录」。\n4a. 管理员点击取消确认弹窗：记录保持原状态不变。',
    fields: '失物ID（lostId，整数）\n物品名称（itemName，字符串）\n物品描述（description，文本）\n拾取地点（location，字符串）\n联系方式（contact，字符串）\n发布时间（createTime，日期时间）\n发布学生（stuName，字符串）\n状态（status，枚举：0未认领/1已认领）',
    rules: 'BR-A03-1：管理员删除操作不可恢复，执行前须二次确认。\nBR-A03-2：同一学生重复发布相似内容超过3次，系统应提示管理员关注。',
    note: '失物列表接口（管理员）：GET /lost/adminList；删除接口：DELETE /lost/{id}。'
  },
  {
    title: '表2-9 班级与学生管理用例规约表',
    id: 'UC-A04',
    name: '班级与学生管理',
    desc: '管理员在Web后台维护班级信息和学生档案，包括新增/编辑/删除班级，新增/编辑/禁用/删除学生账号，并支持通过学号或班级对学生列表进行查询筛选。',
    actor: '管理员',
    pre: '管理员已登录Web后台系统并拥有学生管理权限。',
    post: '班级或学生信息的增删改操作成功后，数据持久化至数据库；被禁用的学生账号无法登录小程序；被删除的学生数据从系统中移除。',
    stakeholder: '图书馆管理员：希望准确维护学生信息，对异常账号及时处置。\n学生：希望个人信息准确，账号正常使用不受干扰。',
    basic: '1. 管理员进入「学生管理」页面，系统展示学生列表（学号、姓名、班级、注册时间、账号状态）。\n2. 管理员在搜索框中输入学号或选择班级进行筛选，系统实时刷新列表。\n3. 管理员点击「新增学生」，填写学生信息并保存。\n4. 管理员可点击「编辑」修改学生信息，点击「禁用」禁用账号，点击「删除」删除学生。',
    extend: '4a. 学号已存在：系统提示「该学号已被注册」，要求重新输入。\n6a. 管理员点击「启用」（对已禁用学生）：系统将账号状态恢复为正常，学生可重新登录。\n7a. 该学生存在未完成预约时执行删除：系统提示「该学生有进行中的预约，确认删除将取消相关预约」。',
    fields: '学生ID（stuId，整数，系统自动生成）\n学号（stuNum，字符串，必填，唯一）\n学生姓名（stuName，字符串，必填）\n班级ID（classId，整数，必填）\n性别（gender，枚举：0女/1男）\n联系电话（phone，字符串）\n账号状态（status，枚举：0禁用/1正常）',
    rules: 'BR-A04-1：学号全局唯一，删除学生后该学号可被重新注册。\nBR-A04-2：管理员新增学生时，系统自动设置初始密码（如学号后6位）。\nBR-A04-3：删除班级前需确认该班级下无学生，否则禁止删除。',
    note: '学生列表接口：GET /stuUser/list；新增/修改：POST/PUT /stuUser；禁用/启用：PUT /stuUser/status/{id}。'
  },
  {
    title: '表2-10 预约记录管理用例规约表',
    id: 'UC-A05',
    name: '预约记录管理',
    desc: '管理员在Web后台查看全量预约记录，支持按学号、阅览室、日期和状态多维度筛选，可查看每条预约的详细信息，并可对异常记录进行强制签退或取消操作。',
    actor: '管理员',
    pre: '管理员已登录Web后台系统；系统中存在预约记录。',
    post: '管理员强制签退操作执行后，对应预约状态更新为「已完成」，座位恢复空闲；管理员取消操作后，预约状态更新为「已取消」，座位恢复空闲。',
    stakeholder: '图书馆管理员：希望全面掌握预约情况，对违规或异常预约及时干预，确保座位资源合理使用。\n学生：希望管理员的干预操作不影响自己正常使用记录。',
    basic: '1. 管理员进入「预约记录」页面，系统展示分页的全量预约列表（学号、姓名、阅览室、座位号、预约时间、签到时间、签退时间、状态）。\n2. 管理员使用筛选条件（学号、阅览室、日期、状态）对列表进行筛选。\n3. 管理员点击某条记录查看详情。\n4. 对「使用中」状态的记录，管理员可点击「强制签退」，确认后更新状态。',
    extend: '2a. 无符合条件的记录：系统显示空状态提示。\n4a. 对于状态为「已预约」的记录，管理员可点击「取消预约」，确认后预约状态更新为「已取消」，座位恢复空闲。\n1a. 管理员点击「导出」：系统将当前筛选条件的记录导出为Excel文件。',
    fields: '预约ID（selectId，整数）\n学号（stuNum，字符串）\n学生姓名（stuName，字符串）\n阅览室名称（roomName，字符串）\n座位编号（seatNum，字符串）\n预约时间（bookTime，日期时间）\n签到时间（signInTime，日期时间）\n签退时间（signOutTime，日期时间）\n状态（status，枚举：1已预约/2已签到/3已签退/4已取消）',
    rules: 'BR-A05-1：管理员只能对「使用中」状态的记录执行强制签退操作。\nBR-A05-2：管理员只能对「已预约」状态的记录执行取消操作。\nBR-A05-3：所有管理员操作均记录操作日志，包含操作人、操作时间和操作内容。',
    note: '预约列表接口：GET /selectSeat/list；强制签退接口：PUT /selectSeat/adminSignOut/{id}；导出接口：GET /selectSeat/export。'
  },
  {
    title: '表2-11 公告与反馈管理用例规约表',
    id: 'UC-A06',
    name: '公告与反馈管理',
    desc: '管理员在Web后台发布、编辑和删除图书馆公告，同时查看和回复学生提交的意见反馈，实现图书馆与学生的双向信息沟通。',
    actor: '管理员',
    pre: '管理员已登录Web后台系统并拥有公告管理权限。',
    post: '公告发布成功后，学生小程序端公告列表实时显示新公告；公告删除后，小程序端对应内容不再可见；反馈回复保存后，学生可在小程序中查看回复内容。',
    stakeholder: '图书馆管理员：希望方便地向学生推送通知，并能及时处理学生反馈，提升服务质量。\n学生：希望收到及时的图书馆动态通知，并得到反馈的回复。',
    basic: '1. 管理员进入「公告管理」页面，系统展示已有公告列表（标题、发布时间、状态）。\n2. 管理员点击「新增公告」，系统弹出编辑对话框。\n3. 管理员填写公告标题和内容（富文本编辑器），选择公告类型，点击「发布」。\n4. 系统校验必填项，保存成功后公告出现在学生小程序端。\n5. 管理员进入「意见反馈」页面，查看学生提交的反馈列表。',
    extend: '3a. 标题或内容为空：系统提示「请填写完整的公告信息」，阻止提交。\n1a. 管理员点击已有公告的「编辑」：系统加载原有内容到编辑对话框，管理员修改后保存。\n1b. 管理员点击「删除」：确认后执行软删除，小程序端不再展示该公告。',
    fields: '公告ID（noticeId，整数）\n公告标题（title，字符串，必填）\n公告内容（content，文本，必填）\n发布时间（createTime，日期时间）\n公告类型（categoryId，整数，关联公告类型表）\n反馈ID（feedbackId，整数）\n反馈内容（content，文本）\n回复内容（reply，文本）',
    rules: 'BR-A06-1：公告标题和内容均为必填项，不允许发布空公告。\nBR-A06-2：删除公告为软删除操作，数据库记录保留，仅前端不再展示。\nBR-A06-3：同一公告不允许在24小时内重复发布相同标题。',
    note: '公告接口：GET/POST/PUT/DELETE /notice；反馈接口：GET /feedback/list；回复接口：PUT /feedback/reply/{id}。'
  },
  {
    title: '表2-12 系统管理用例规约表',
    id: 'UC-A07',
    name: '系统管理',
    desc: '管理员在Web后台进行系统级配置和账号管理，包括管理员账号的增删改、角色权限分配，以及系统参数配置（如预约提前时长、超时自动取消时长等），保障系统稳定运行。',
    actor: '管理员（超级管理员）',
    pre: '超级管理员已登录系统；操作人拥有系统管理权限（ROLE_ADMIN）。',
    post: '管理员账号变更成功后，相关账号的权限立即生效；系统参数修改后，后续业务逻辑按新参数执行。',
    stakeholder: '超级管理员：希望灵活管理系统账号和权限，对系统运行参数进行精细化配置。\n普通管理员：希望拥有恰当的操作权限，完成日常管理工作。',
    basic: '1. 超级管理员进入「系统管理」-「账号管理」页面，系统展示所有管理员账号列表（账号名、角色、状态、创建时间）。\n2. 超级管理员点击「新增管理员」，填写账号名、密码，选择角色，保存后新账号生效。\n3. 超级管理员进入「菜单管理」，可查看和调整系统菜单结构。\n4. 超级管理员进入「角色管理」，配置角色对应的菜单权限。',
    extend: '3a. 账号名已存在：系统提示「账号名已被使用，请重新输入」。\n1a. 超级管理员点击「编辑」修改账号信息或重置密码，保存后变更生效。\n1b. 超级管理员点击「禁用」：该管理员账号立即失效，无法登录后台。',
    fields: '管理员ID（adminId，整数）\n账号名（username，字符串，唯一，必填）\n密码（password，字符串，加密存储）\n角色（role，枚举：ROLE_ADMIN/ROLE_SUPER）\n状态（status，枚举：0禁用/1启用）\n菜单ID（menuId，整数）\n角色ID（roleId，整数）',
    rules: 'BR-A07-1：仅超级管理员（ROLE_SUPER）拥有账号管理和系统参数配置权限。\nBR-A07-2：系统至少保留一个可用的超级管理员账号，不允许删除或禁用最后一个超级管理员。\nBR-A07-3：角色权限变更后，对应账号的Token在下次请求时自动刷新权限。',
    note: '管理员账号接口：GET/POST/PUT /admin；菜单接口：GET/POST/PUT/DELETE /menu；角色接口：GET/POST/PUT/DELETE /role；权限控制基于Spring Security + JWT。'
  }
];

// ===== 颜色和样式配置 =====
// 参考图片：表头背景色为浅蓝灰色，左列标签列背景淡，右列白色
const HEADER_BG = 'D9E2F3';  // 表头标题行背景色（蓝灰）
const LABEL_BG = 'EEF3FB';   // 标签列背景色（淡蓝）
const WHITE = 'FFFFFF';
const BORDER_COLOR = '8EA8C3'; // 边框颜色（蓝色调）

// 页面尺寸（A4）
const PAGE_W = 11906;  // A4 宽度 DXA
const MARGIN_L = 1134; // ~2cm
const MARGIN_R = 1134;
const CONTENT_W = PAGE_W - MARGIN_L - MARGIN_R; // 可用宽度

// 列宽：左列标签1800 DXA，右列内容占剩余
const COL1 = 1800;
const COL2 = CONTENT_W - COL1;

function makeBorder(color) {
  return {
    style: BorderStyle.SINGLE,
    size: 6,
    color: color || BORDER_COLOR
  };
}

const cellBorders = {
  top: makeBorder(),
  bottom: makeBorder(),
  left: makeBorder(),
  right: makeBorder()
};

// 创建标签单元格（左列）
function labelCell(text) {
  return new TableCell({
    width: { size: COL1, type: WidthType.DXA },
    borders: cellBorders,
    shading: { fill: LABEL_BG, type: ShadingType.CLEAR },
    verticalAlign: VerticalAlign.CENTER,
    margins: { top: 80, bottom: 80, left: 140, right: 100 },
    children: [
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [new TextRun({ text, bold: true, size: 20, font: '宋体' })]
      })
    ]
  });
}

// 创建内容单元格（右列），支持多行（\n 分割）
function contentCell(text, opts = {}) {
  const lines = (text || '').split('\n');
  const paras = lines.map(line =>
    new Paragraph({
      children: [new TextRun({ text: line, size: 20, font: '宋体' })]
    })
  );
  return new TableCell({
    width: { size: COL2, type: WidthType.DXA },
    borders: cellBorders,
    shading: { fill: WHITE, type: ShadingType.CLEAR },
    verticalAlign: VerticalAlign.CENTER,
    margins: { top: 80, bottom: 80, left: 140, right: 100 },
    children: paras.length > 0 ? paras : [new Paragraph({ children: [new TextRun('')] })]
  });
}

// 创建跨列的表头行（合并左右两列）
function headerRow(text) {
  return new TableRow({
    children: [
      new TableCell({
        columnSpan: 2,
        width: { size: CONTENT_W, type: WidthType.DXA },
        borders: cellBorders,
        shading: { fill: HEADER_BG, type: ShadingType.CLEAR },
        verticalAlign: VerticalAlign.CENTER,
        margins: { top: 80, bottom: 80, left: 140, right: 100 },
        children: [
          new Paragraph({
            alignment: AlignmentType.CENTER,
            children: [new TextRun({ text, bold: true, size: 20, font: '宋体' })]
          })
        ]
      })
    ]
  });
}

// 创建「用例编号 + 用例名称」合并行
function idNameRow(id, name) {
  return new TableRow({
    children: [
      new TableCell({
        width: { size: COL1, type: WidthType.DXA },
        borders: cellBorders,
        shading: { fill: LABEL_BG, type: ShadingType.CLEAR },
        verticalAlign: VerticalAlign.CENTER,
        margins: { top: 80, bottom: 80, left: 140, right: 100 },
        children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '用例编号', bold: true, size: 20, font: '宋体' })] })]
      }),
      new TableCell({
        width: { size: Math.floor((COL2) / 3), type: WidthType.DXA },
        borders: cellBorders,
        shading: { fill: WHITE, type: ShadingType.CLEAR },
        verticalAlign: VerticalAlign.CENTER,
        margins: { top: 80, bottom: 80, left: 140, right: 100 },
        children: [new Paragraph({ children: [new TextRun({ text: id, size: 20, font: '宋体' })] })]
      }),
      new TableCell({
        width: { size: Math.floor((COL2) / 3), type: WidthType.DXA },
        borders: cellBorders,
        shading: { fill: LABEL_BG, type: ShadingType.CLEAR },
        verticalAlign: VerticalAlign.CENTER,
        margins: { top: 80, bottom: 80, left: 140, right: 100 },
        children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '用例名称', bold: true, size: 20, font: '宋体' })] })]
      }),
      new TableCell({
        width: { size: COL2 - Math.floor((COL2) / 3) * 2, type: WidthType.DXA },
        borders: cellBorders,
        shading: { fill: WHITE, type: ShadingType.CLEAR },
        verticalAlign: VerticalAlign.CENTER,
        margins: { top: 80, bottom: 80, left: 140, right: 100 },
        children: [new Paragraph({ children: [new TextRun({ text: name, size: 20, font: '宋体' })] })]
      })
    ]
  });
}

// 生成一个用例规约表
function buildTable(uc) {
  const tableTitle = new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 240, after: 80 },
    children: [new TextRun({ text: uc.title, bold: false, size: 20, font: '宋体' })]
  });

  const table = new Table({
    width: { size: CONTENT_W, type: WidthType.DXA },
    columnWidths: [COL1, Math.floor((COL2) / 3), Math.floor((COL2) / 3), COL2 - Math.floor((COL2) / 3) * 2],
    rows: [
      // 表头 - 合并行
      new TableRow({
        children: [
          new TableCell({
            columnSpan: 4,
            width: { size: CONTENT_W, type: WidthType.DXA },
            borders: cellBorders,
            shading: { fill: HEADER_BG, type: ShadingType.CLEAR },
            verticalAlign: VerticalAlign.CENTER,
            margins: { top: 80, bottom: 80, left: 140, right: 100 },
            children: [
              new Paragraph({
                alignment: AlignmentType.CENTER,
                children: [new TextRun({ text: `表 ${uc.id} ${uc.name}用例规约表`, bold: true, size: 20, font: '宋体' })]
              })
            ]
          })
        ]
      }),
      // 用例编号 + 用例名称（四列）
      idNameRow(uc.id, uc.name),
      // 以下为两列行（标签 + 内容，各跨2列）
      new TableRow({
        children: [
          new TableCell({
            columnSpan: 1,
            width: { size: COL1, type: WidthType.DXA },
            borders: cellBorders,
            shading: { fill: LABEL_BG, type: ShadingType.CLEAR },
            verticalAlign: VerticalAlign.CENTER,
            margins: { top: 80, bottom: 80, left: 140, right: 100 },
            children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '功能描述', bold: true, size: 20, font: '宋体' })] })]
          }),
          new TableCell({
            columnSpan: 3,
            width: { size: COL2, type: WidthType.DXA },
            borders: cellBorders,
            shading: { fill: WHITE, type: ShadingType.CLEAR },
            verticalAlign: VerticalAlign.CENTER,
            margins: { top: 80, bottom: 80, left: 140, right: 100 },
            children: [new Paragraph({ children: [new TextRun({ text: uc.desc, size: 20, font: '宋体' })] })]
          })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '执行者', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ children: [new TextRun({ text: uc.actor, size: 20, font: '宋体' })] })] })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '前置条件', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ children: [new TextRun({ text: uc.pre, size: 20, font: '宋体' })] })] })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '后置条件', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ children: [new TextRun({ text: uc.post, size: 20, font: '宋体' })] })] })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '涉众利益', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: uc.stakeholder.split('\n').map(l => new Paragraph({ children: [new TextRun({ text: l, size: 20, font: '宋体' })] })) })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '基本路径', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: uc.basic.split('\n').map(l => new Paragraph({ children: [new TextRun({ text: l, size: 20, font: '宋体' })] })) })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '扩展路径', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: uc.extend.split('\n').map(l => new Paragraph({ children: [new TextRun({ text: l, size: 20, font: '宋体' })] })) })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '字段列表', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: uc.fields.split('\n').map(l => new Paragraph({ children: [new TextRun({ text: l, size: 20, font: '宋体' })] })) })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '业务规则', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: uc.rules.split('\n').map(l => new Paragraph({ children: [new TextRun({ text: l, size: 20, font: '宋体' })] })) })
        ]
      }),
      new TableRow({
        children: [
          new TableCell({ columnSpan: 1, width: { size: COL1, type: WidthType.DXA }, borders: cellBorders, shading: { fill: LABEL_BG, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ alignment: AlignmentType.CENTER, children: [new TextRun({ text: '备注', bold: true, size: 20, font: '宋体' })] })] }),
          new TableCell({ columnSpan: 3, width: { size: COL2, type: WidthType.DXA }, borders: cellBorders, shading: { fill: WHITE, type: ShadingType.CLEAR }, verticalAlign: VerticalAlign.CENTER, margins: { top: 80, bottom: 80, left: 140, right: 100 }, children: [new Paragraph({ children: [new TextRun({ text: uc.note, size: 20, font: '宋体' })] })] })
        ]
      }),
    ]
  });

  return [tableTitle, table];
}

// ===== 生成文档 =====
const sectionChildren = [];

// 章节标题
sectionChildren.push(
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 0, after: 200 },
    children: [new TextRun({ text: '2.4 用例图规约表', bold: true, size: 28, font: '黑体' })]
  }),
  new Paragraph({
    spacing: { before: 0, after: 100 },
    children: [new TextRun({ text: '2.4.1 学生端用例规约表', bold: true, size: 24, font: '黑体' })]
  })
);

useCaseTables.slice(0, 5).forEach(uc => {
  buildTable(uc).forEach(el => sectionChildren.push(el));
  sectionChildren.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 160 } }));
});

sectionChildren.push(
  new Paragraph({
    spacing: { before: 200, after: 100 },
    children: [new TextRun({ text: '2.4.2 管理员端用例规约表', bold: true, size: 24, font: '黑体' })]
  })
);

useCaseTables.slice(5).forEach(uc => {
  buildTable(uc).forEach(el => sectionChildren.push(el));
  sectionChildren.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 160 } }));
});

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
  fs.writeFileSync('D:/00-code/code/用例规约表.docx', buffer);
  console.log('生成成功：D:/00-code/code/用例规约表.docx');
}).catch(err => {
  console.error('生成失败：', err);
});
