import zipfile
from xml.etree import ElementTree as ET
import os

docx_path = r'C:\Users\WCH\Desktop\20260507130355356549\论文李惟一.docx'
out_dir = r'C:\Users\WCH\Desktop\20260507130355356549\thesis_unpacked2'

# Unzip
if not os.path.exists(out_dir):
    with zipfile.ZipFile(docx_path, 'r') as z:
        z.extractall(out_dir)
    print('Unzipped.')

# Parse document.xml
ns = {'w': 'http://schemas.openxmlformats.org/wordprocessingml/2006/main'}
tree = ET.parse(out_dir + '/word/document.xml')
root = tree.getroot()

paragraphs = []
for p in root.findall('.//w:p', ns):
    texts = []
    for t in p.findall('.//w:t', ns):
        if t.text:
            texts.append(t.text)
    full = ''.join(texts).strip()
    if full:
        paragraphs.append(full)

full_text = '\n'.join(paragraphs)

# Find section 3.3
idx = full_text.find('3.3')
if idx >= 0:
    section = full_text[idx:]
    idx_next = section.find('\n3.4')
    if idx_next >= 0:
        section = section[:idx_next]
    print(section[:8000])
else:
    print('3.3 not found')
    # Debug: print first 2000 chars
    print(repr(full_text[:2000]))
