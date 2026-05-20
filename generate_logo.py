"""
生成图书馆座位预约系统的艺术字Logo
使用PIL绘制现代风格的艺术字
"""
from PIL import Image, ImageDraw, ImageFont
import os

# 创建512x512的图像（保证清晰度）
width, height = 512, 512
img = Image.new('RGBA', (width, height), (43, 47, 58, 255))  # 背景色 #2b2f3a
draw = ImageDraw.Draw(img)

# 绘制简单的图标：书本 + 座位
# 书本
draw.rectangle([100, 150, 250, 350], outline=(110, 206, 176, 255), width=8)
draw.line([175, 150, 175, 350], fill=(110, 206, 176, 255), width=4)

# 座位
draw.rectangle([280, 250, 420, 320], fill=(110, 206, 176, 255))
draw.rectangle([280, 200, 420, 250], outline=(110, 206, 176, 255), width=4)

# 保存Logo
output_path = "D:/00-code/code/project-web/src/assets/MenuLogo_new.png"
img.save(output_path, "PNG")
print(f"✅ Logo已生成：{output_path}")
