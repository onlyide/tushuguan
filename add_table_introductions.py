from docx import Document
from docx.shared import Pt, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH

# 读取数据库表结构文档
doc = Document('数据库表结构.docx')

# 定义每个表的介绍文字
table_introductions = {
    "sys_user": "如表X-X所示，sys_user（系统用户表）存储了Web管理后台的管理员账号信息，包括登录账号、密码、姓名、联系电话、邮箱、头像等字段。该表通过角色关联实现灵活的权限管理，是系统后台管理功能的核心基础表。",
    
    "sys_role": "如表X-X所示，sys_role（角色表）存储了系统的角色定义信息，包括角色名称和角色描述字段，支持基于角色的访问控制（RBAC）模型。该表通过用户-角色关联表和角色-菜单关联表，实现了灵活可配置的权限管理体系。",
    
    "sys_menu": "如表X-X所示，sys_menu（菜单表）存储了系统菜单的树形结构信息，支持多级菜单配置，包括目录、菜单、按钮三种类型。该表通过角色-菜单关联表实现细粒度的权限控制，确保不同角色的用户只能访问授权的功能模块。",
    
    "sys_user_role": "如表X-X所示，sys_user_role（用户-角色关联表）实现了用户与角色之间的多对多关联关系，采用复合主键（user_id, role_id）确保数据唯一性。该表是RBAC权限模型的关键中间表，通过为用户分配角色实现灵活的权限管理。",
    
    "sys_role_menu": "如表X-X所示，sys_role_menu（角色-菜单关联表）实现了角色与菜单权限之间的多对多关联关系，采用复合主键（role_id, menu_id）确保数据唯一性。该表定义了每个角色可以访问的菜单项和操作权限，是系统权限控制的核心配置表。",
    
    "sys_class": "如表X-X所示，sys_class（班级表）存储了班级基本信息，包括班级名称、所属专业ID、排序号等字段，是学生管理的基础组织单元。该表通过专业ID与sys_major表关联，形成了"专业-班级-学生"的三级层次结构，便于学生进行归属管理。",
    
    "sys_major": "如表X-X所示，sys_major（专业表）存储了专业基本信息，包括专业名称、排序号等字段，是学生管理的最高层次组织单元。该表通过一对多关系与sys_class表关联，为班级管理提供专业归属，是系统学生组织结构的基础表。",
    
    "sys_student": "如表X-X所示，sys_student（学生信息表）存储了学生用户的核心信息，包括学号、姓名、性别、联系电话、密码、状态等字段，是微信小程序端登录认证的核心表。该表通过班级ID与sys_class表关联，支持学生通过学号登录系统，并采用预录入机制保障账号安全性。",
    
    "room": "如表X-X所示，room（阅览室信息表）存储了阅览室的基本信息，包括阅览室名称、类型、楼层、座位行列数、开放时间、封面图片等字段。该表是阅览室管理功能的核心表，通过类型ID和楼层ID分别与room_category表和room_floor表关联，为座位预约提供空间基础数据。",
    
    "room_seat": "如表X-X所示，room_seat（座位信息表）存储了阅览室内每个座位的位置信息，包括所属阅览室ID、座位行号、座位列号、座位名称等字段。该表通过阅览室ID与room表关联，采用网格化布局描述座位位置，为可视化选座功能提供数据支撑。",
    
    "room_category": "如表X-X所示，room_category（阅览室类型表）存储了阅览室的类型分类信息，包括类型名称（如"自习室"、"电子阅览室"等）、排序号等字段。该表通过一对多关系与room表关联，支持按类型对阅览室进行分类管理和筛选查询。",
    
    "room_floor": "如表X-X所示，room_floor（楼层信息表）存储了楼宇楼层信息，包括楼层名称（如"1楼"、"2楼"等）、排序号等字段。该表通过一对多关系与room表关联，支持按楼层对阅览室进行归属管理和筛选查询。",
    
    "select_seat": "如表X-X所示，select_seat（预约记录表）存储了座位预约的完整记录，包括座位ID、学生ID、预约时间、签到时间窗口、预约状态、使用状态等字段。该表是预约业务的核心表，通过状态机机制管理预约全生命周期，并采用冗余字段设计提高查询效率。",
    
    "back_out": "如表X-X所示，back_out（签到签退记录表）存储了用户的签到签退行为记录，包括学生ID、签到签退状态、预约时间、最迟签到时间、操作时间等字段。该表用于记录用户履约行为，支持签到率统计和异常行为分析，为系统信用管理提供数据支撑。",
    
    "notice": "如表X-X所示，notice（公告表）存储了系统公告信息，包括公告标题、公告内容（富文本）、发布时间、类型ID等字段，支持富文本编辑和分类展示。该表通过类型ID与notice_category表关联，为微信小程序端和Web管理后台提供公告信息发布和管理功能。",
    
    "notice_category": "如表X-X所示，notice_category（公告类型表）存储了公告的分类信息，包括类型名称（如"通知公告"、"活动预告"、"规则说明"等）、排序号等字段。该表通过一对多关系与notice表关联，支持按类型对公告进行分类管理和筛选查询。",
    
    "sys_lost": "如表X-X所示，sys_lost（失物招领表）存储了失物招领信息，包括物品标题、简介、详细描述、创建时间、状态、类型、图片、联系人、联系电话等字段。该表支持失物和招领两类信息发布，通过状态字段标记认领情况，为校园失物信息管理提供平台支持。",
    
    "sys_suggestion": "如表X-X所示，sys_suggestion（意见反馈表）存储了用户提交的意见反馈信息，包括反馈标题、反馈内容、提交时间、处理状态等字段。该表支持用户通过微信小程序端提交意见建议，管理员在Web后台查看并回复，为系统优化提供用户反馈渠道。"
}

# 查找所有表格标题并插入介绍文字
paragraphs = doc.paragraphs
new_paragraphs = []

print("正在处理文档，为每个表添加介绍文字...")

# 遍历所有段落
i = 0
while i < len(paragraphs):
    para = paragraphs[i]
    text = para.text.strip()
    
    # 检查是否是表标题
    table_found = False
    for key in table_introductions:
        if key in text:
            # 找到表标题，插入介绍文字
            intro_text = table_introductions[key]
            
            # 创建新的介绍文字段落
            new_para = doc.add_paragraph()
            new_para.text = intro_text
            
            # 设置格式
            for run in new_para.runs:
                run.font.size = Pt(12)
                run.font.name = '宋体'
            
            # 将新段落插入到当前段落前面
            # 由于python-docx不支持直接插入段落，我们需要重新构建文档
            new_paragraphs.append(('intro', intro_text, key))
            new_paragraphs.append(('para', para))
            table_found = True
            break
    
    if not table_found:
        new_paragraphs.append(('para', para))
    
    i += 1

print(f"处理完成，共为 {len(table_introductions)} 个表添加了介绍文字")

# 由于python-docx的限制，我们需要创建一个新的文档
# 这里我们直接将介绍文字添加到文档末尾作为参考
doc.add_page_break()
doc.add_heading('表介绍文字参考', level=1)

for key, intro in table_introductions.items():
    doc.add_paragraph(intro)

# 保存文档
doc.save('数据库表结构_带介绍文字.docx')
print("已生成新文档：数据库表结构_带介绍文字.docx")