"""
生成图书馆座位预约系统的艺术字Logo
使用PIL绘制更现代、更精致的图标
"""
from PIL import Image, ImageDraw, ImageFont
import math

# 创建512x512的图像
width, height = 512, 512
img = Image.new('RGBA', (width, height), (43, 47, 58, 255))  # 背景色 #2b2f3a
draw = ImageDraw.Draw(img)

# 主色调
primary_color = (110, 206, 176, 255)  # #6ECEB0
light_color = (255, 255, 255, 255)   # 白色

# 绘制圆形背景
center_x, center_y = 256, 200
radius = 100
draw.ellipse(
    [center_x - radius, center_y - radius, center_x + radius, center_y + radius],
    fill=(60, 65, 80, 255)
)

# 绘制书架/书本图案
# 书本1（左侧）
draw.rectangle([200, 160, 240, 240], fill=primary_color)
draw.rectangle([205, 165, 235, 235], fill=(80, 85, 100, 255))

# 书本2（右侧）
draw.rectangle([272, 160, 312, 240], fill=primary_color)
draw.rectangle([277, 165, 307, 235], fill=(80, 85, 100, 255))

# 座位（底部）
seat_y = 270
draw.rectangle([200, seat_y, 312, seat_y + 30], fill=light_color)
# 座位靠背
draw.rectangle([200, seat_y - 20, 312, seat_y], fill=primary_color)

# 添加文字"图"和"座"（简化版）
try:
    # 尝试使用系统字体
    font = ImageFont.truetype("C:/Windows/Fonts/simhei.ttf", 40)
    draw.text((center_x - 30, center_y - 60), "图", fill=light_color, font=font)
    draw.text((center_x + 10, center_y - 60), "座", fill=light_color, font=font)
except:
    # 如果字体不存在，跳过文字
    pass

# 保存Logo
output_path = "D:/00-code/code/project-web/src/assets/MenuLogo.png"
img.save(output_path, "PNG")
print(f"✅ Logo已生成：{output_path}")
