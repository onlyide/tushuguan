"""
从解压的论文XML中提取所有用例规约表内容
"""
import re
import xml.etree.ElementTree as ET

# 解析XML
tree = ET.parse('D:/00-code/code/thesis_unpacked/word/document.xml')
root = tree.getroot()

# 定义命名空间
ns = {
    'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main',
    'r': 'http://schemas.openxmlformats.org/officeDocument/2006/relationships'
}

def get_para_text(para):
    """获取段落的纯文本"""
    texts = []
    for t in para.findall('.//w:t', ns):
        texts.append(t.text or '')
    return ''.join(texts)

def get_cell_text(cell):
    """获取单元格的纯文本"""
    texts = []
    for para in cell.findall('.//w:p', ns):
        para_text = get_para_text(para)
        if para_text:
            texts.append(para_text)
    return '\n'.join(texts)

# 找所有body元素
body = root.find('.//w:body', ns)

tables_data = []
current_title = None

# 遍历body的直接子元素
elements = list(body)
for i, elem in enumerate(elements):
    tag = elem.tag.split('}')[-1] if '}' in elem.tag else elem.tag
    
    if tag == 'p':
        text = get_para_text(elem)
        # 检测表名（如 "表2-1登录注册用例规约表"）
        if re.search(r'表\s*2-\d+.*用例规约表', text):
            current_title = text.strip()
    
    elif tag == 'tbl':
        # 提取表格数据
        rows_data = []
        rows = elem.findall('.//w:tr', ns)
        for row in rows:
            cells = row.findall('.//w:tc', ns)
            row_data = [get_cell_text(cell) for cell in cells]
            rows_data.append(row_data)
        
        # 判断是否为用例规约表（检查是否含有"用例编号"字段）
        flat_text = ' '.join([' '.join(r) for r in rows_data])
        if '用例编号' in flat_text and '基本路径' in flat_text:
            tables_data.append({
                'title': current_title or '未知用例规约表',
                'rows': rows_data
            })

print(f"找到 {len(tables_data)} 个用例规约表")
for t in tables_data:
    print(f"\n{'='*60}")
    print(f"标题: {t['title']}")
    for row in t['rows']:
        if len(row) >= 2:
            print(f"  [{row[0]}] -> [{row[1][:80] if len(row) > 1 else ''}]")
        else:
            print(f"  {row}")
