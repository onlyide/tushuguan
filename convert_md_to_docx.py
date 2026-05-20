#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
将第三章_系统设计_3.4节.md转换为Word文档
"""

from docx import Document
from docx.shared import Pt, RGBColor, Inches, Cm
from docx.enum.text import WD_PARAGRAPH_ALIGNMENT
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
import re
import os

def set_cell_border(cell, **kwargs):
    """设置单元格边框"""
    tc = cell._element
    tcPr = tc.get_or_add_tcPr()
    tcBorders = OxmlElement('w:tcBorders')
    for edge in ('top', 'start', 'bottom', 'end', 'left', 'right', 'insideH', 'insideV'):
        edge_data = kwargs.get(edge)
        if edge_data:
            tag = 'w:{}'.format(edge)
            element = OxmlElement(tag)
            for key in ['sz', 'val', 'color', 'space', 'shadow']:
                if key in edge_data:
                    element.set(qn('w:{}'.format(key)), edge_data[key])
            tcBorders.append(element)
    tcPr.append(tcBorders)

def add_custom_heading(doc, text, level):
    """添加自定义标题（避免自动编号）"""
    p = doc.add_paragraph()
    p.text = text
    p.style = 'Normal'
    p.alignment = WD_PARAGRAPH_ALIGNMENT.LEFT
    
    # 设置字体
    for run in p.runs:
        run.font.name = '黑体' if level <= 2 else '宋体'
        run.font.size = Pt({1: 16, 2: 14, 3: 12}.get(level, 12))
        run.font.bold = True
        run.font.color.rgb = RGBColor(0, 0, 0)
    
    # 设置段落间距
    p.paragraph_format.space_before = Pt({1: 12, 2: 8, 3: 4}.get(level, 4))
    p.paragraph_format.space_after = Pt(6)
    
    return p

def add_table_to_doc(doc, table_lines):
    """将Markdown表格添加到Word文档"""
    if not table_lines:
        return
    
    # 解析表格
    # 第一行是表头
    header_line = table_lines[0]
    headers = [h.strip() for h in header_line.split('|')[1:-1]]
    
    # 跳过分隔行
    # 数据行
    data_rows = []
    for line in table_lines[2:]:
        if line.strip() and '|' in line:
            cells = [c.strip() for c in line.split('|')[1:-1]]
            data_rows.append(cells)
    
    if not headers:
        return
    
    # 创建表格
    table = doc.add_table(rows=1 + len(data_rows), cols=len(headers))
    table.style = 'Table Grid'
    
    # 填充表头
    for i, header in enumerate(headers):
        cell = table.rows[0].cells[i]
        cell.text = header
        # 表头加粗、居中
        for paragraph in cell.paragraphs:
            paragraph.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
            for run in paragraph.runs:
                run.font.bold = True
                run.font.size = Pt(10)
                run.font.name = '宋体'
        # 设置表头背景色
        shading_elm = OxmlElement('w:shd')
        shading_elm.set(qn('w:val'), 'clear')
        shading_elm.set(qn('w:color'), 'auto')
        shading_elm.set(qn('w:fill'), 'D9E1F2')  # 浅蓝色背景
        cell._element.get_or_add_tcPr().append(shading_elm)
    
    # 填充数据行
    for r_idx, row_data in enumerate(data_rows):
        for c_idx, cell_data in enumerate(row_data):
            if c_idx < len(headers):
                cell = table.rows[r_idx + 1].cells[c_idx]
                cell.text = cell_data
                for paragraph in cell.paragraphs:
                    paragraph.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
                    for run in paragraph.runs:
                        run.font.size = Pt(9)
                        run.font.name = '宋体'
    
    # 设置表格边框
    for row in table.rows:
        for cell in row.cells:
            set_cell_border(cell,
                           top={'sz': '4', 'val': 'single', 'color': '000000'},
                           bottom={'sz': '4', 'val': 'single', 'color': '000000'},
                           left={'sz': '4', 'val': 'single', 'color': '000000'},
                           right={'sz': '4', 'val': 'single', 'color': '000000'})
    
    doc.add_paragraph()

def convert_md_to_docx(md_path, docx_path):
    """主转换函数"""
    doc = Document()
    
    # 设置文档默认字体
    style = doc.styles['Normal']
    style.font.name = '宋体'
    style.font.size = Pt(11)
    
    with open(md_path, 'r', encoding='utf-8') as f:
        lines = f.readlines()
    
    i = 0
    in_code_block = False
    code_block_lines = []
    in_table = False
    table_lines = []
    
    while i < len(lines):
        line = lines[i].rstrip('\n')
        
        # 代码块
        if line.startswith('```'):
            if not in_code_block:
                in_code_block = True
                code_block_lines = []
            else:
                in_code_block = False
                # 添加代码块内容
                if code_block_lines:
                    p = doc.add_paragraph()
                    p.style = 'Normal'
                    run = p.add_run('\n'.join(code_block_lines))
                    run.font.name = 'Consolas'
                    run.font.size = Pt(9)
                    p.paragraph_format.left_indent = Cm(0.5)
                    p.paragraph_format.space_before = Pt(6)
                    p.paragraph_format.space_after = Pt(6)
            i += 1
            continue
        
        if in_code_block:
            code_block_lines.append(line)
            i += 1
            continue
        
        # 表格
        if line.startswith('|') and '|' in line[1:]:
            if not in_table:
                in_table = True
                table_lines = []
            table_lines.append(line)
            i += 1
            continue
        else:
            if in_table:
                # 表格结束，添加表格
                add_table_to_doc(doc, table_lines)
                in_table = False
                table_lines = []
        
        # 分隔线
        if line.strip() == '---':
            p = doc.add_paragraph()
            p.text = '─' * 50
            p.alignment = WD_PARAGRAPH_ALIGNMENT.CENTER
            i += 1
            continue
        
        # 标题行
        if line.startswith('## '):
            text = line[3:].strip()
            add_custom_heading(doc, text, 1)
            i += 1
            continue
        
        if line.startswith('### '):
            text = line[4:].strip()
            add_custom_heading(doc, text, 2)
            i += 1
            continue
        
        if line.startswith('#### '):
            text = line[5:].strip()
            add_custom_heading(doc, text, 3)
            i += 1
            continue
        
        # 粗体文本（**text**）
        if line.strip():
            p = doc.add_paragraph()
            p.style = 'Normal'
            
            # 简单处理粗体
            parts = re.split(r'(\*\*.*?\*\*)', line)
            for part in parts:
                if part.startswith('**') and part.endswith('**'):
                    run = p.add_run(part[2:-2])
                    run.bold = True
                else:
                    run = p.add_run(part)
                run.font.name = '宋体'
                run.font.size = Pt(11)
            
            i += 1
            continue
        
        # 空行
        if not line.strip():
            doc.add_paragraph()
            i += 1
            continue
        
        i += 1
    
    # 处理文件末尾的表格
    if in_table:
        add_table_to_doc(doc, table_lines)
    
    # 保存文档
    doc.save(docx_path)
    print(f"成功生成Word文档：{docx_path}")

if __name__ == '__main__':
    md_file = r'D:\00-code\code\第三章_系统设计_3.4节.md'
    docx_file = r'D:\00-code\code\第三章_系统设计_3.4节_数据库设计.docx'
    
    convert_md_to_docx(md_file, docx_file)
