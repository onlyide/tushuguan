with open('D:/00-code/code/gen_db_tables.js', 'r', encoding='utf-8') as f:
    lines = f.readlines()

print(f"总行数: {len(lines)}")
print(f"第363行: {repr(lines[362])}")
print(f"第364行: {repr(lines[363])}")
print(f"第610行: {repr(lines[609])}")
print(f"第611行: {repr(lines[610])}")
print(f"第612行: {repr(lines[611])}")

# 删除行364到行610（索引363到609，共247行）
new_lines = lines[:363] + lines[610:]

with open('D:/00-code/code/gen_db_tables.js', 'w', encoding='utf-8') as f:
    f.writelines(new_lines)

print(f"修复完成，新总行数: {len(new_lines)}")
