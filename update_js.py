import re

with open(r'D:\00-code\code\gen_usecase_tables.js', 'r', encoding='utf-8') as f:
    content = f.read()

# Add intros array after the useCaseTables array ends
intros_array = """const intros = [
  '学生通过微信小程序完成账号注册与登录，是使用该系统的前提。登录注册功能采用JWT Token机制保障会话安全，详细规约如表2-1所示。',
  '座位预约是系统的核心功能，学生可浏览阅览室并选择合适的座位完成预约。系统支持预约、签到、签退和取消的完整生命周期管理，详细规约如表2-2所示。',
  '公告查询功能帮助学生及时获取图书馆发布的最新通知、规章制度及活动信息。该功能采用列表展示与详情查看相结合的方式，详细规约如表2-3所示。',
  '个人中心集中展示学生的基本信息，并提供修改密码、查看预约历史、提交意见反馈等功能入口。该模块增强了系统的互动性与个性化体验，详细规约如表2-4所示。',
  '失物招领功能为学生提供了发布和浏览失物信息的平台，促进学生之间的互助。学生可上传物品照片并填写详细描述，详细规约如表2-5所示。',
  '首页数据统计通过可视化图表展示图书馆座位使用情况，帮助管理员直观掌握运营态势。该功能集成关键指标卡片与趋势分析图表，详细规约如表2-6所示。',
  '阅览室管理功能支持管理员对阅览室及座位资源进行全生命周期管理。管理员可灵活配置阅览室基本信息、开放时间及各座位的状态，详细规约如表2-7所示。',
  '管理员端失物招领管理功能用于对学生发布的失物信息进行审核、编辑与删除操作。该功能确保失物招领板块内容的规范性与有效性，详细规约如表2-8所示。',
  '班级与学生管理功能支持管理员对班级信息和学生档案进行增删改查操作。该功能确保系统中学生身份的真实性与数据的完整性，详细规约如表2-9所示。',
  '预约记录管理功能支持管理员查看全量预约记录，并支持按多维度进行筛选查询。管理员可对异常预约执行强制签退或取消操作，详细规约如表2-10所示。',
  '公告与反馈管理功能支持管理员发布公告并处理学生提交的意见反馈。该功能实现了图书馆与师生之间的双向信息沟通，详细规约如表2-11所示。',
  '系统管理功能支持超级管理员对管理员账号、角色权限及系统参数进行配置。该功能保障了系统的安全性与可维护性，详细规约如表2-12所示。'
];
"""

# Find the end of useCaseTables and insert intros array
marker = "];\n\n// ===== 颜色和样式配置 ====="
replacement = "];\n\n" + intros_array + "\n// ===== 颜色和样式配置 ====="
content = content.replace(marker, replacement, 1)

# Update first forEach (student tables)
old_foreach1 = """useCaseTables.slice(0, 5).forEach(uc => {
  buildTable(uc).forEach(el => sectionChildren.push(el));
  sectionChildren.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 160 } }));
});"""

new_foreach1 = """useCaseTables.slice(0, 5).forEach((uc, i) => {
  sectionChildren.push(new Paragraph({
    spacing: { before: 120, after: 80 },
    children: [new TextRun({ text: intros[i], size: 20, font: '宋体' })]
  }));
  buildTable(uc).forEach(el => sectionChildren.push(el));
  sectionChildren.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 160 } }));
});"""

content = content.replace(old_foreach1, new_foreach1, 1)

# Update second forEach (admin tables)
old_foreach2 = """useCaseTables.slice(5).forEach(uc => {
  buildTable(uc).forEach(el => sectionChildren.push(el));
  sectionChildren.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 160 } }));
});"""

new_foreach2 = """useCaseTables.slice(5).forEach((uc, i) => {
  sectionChildren.push(new Paragraph({
    spacing: { before: 120, after: 80 },
    children: [new TextRun({ text: intros[i + 5], size: 20, font: '宋体' })]
  }));
  buildTable(uc).forEach(el => sectionChildren.push(el));
  sectionChildren.push(new Paragraph({ children: [new TextRun('')], spacing: { after: 160 } }));
});"""

content = content.replace(old_foreach2, new_foreach2, 1)

with open(r'D:\00-code\code\gen_usecase_tables.js', 'w', encoding='utf-8') as f:
    f.write(content)

print('File updated successfully')
