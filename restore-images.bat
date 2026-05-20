@echo off
chcp 65001 >nul
echo ========================================
echo   图片存储迁移修改 - 一键恢复脚本
echo ========================================
echo.

echo [1/7] 恢复前端 UploadImage.vue ...
copy "project-web\src\components\UploadImage.vue.bak" "project-web\src\components\UploadImage.vue" /Y
if %errorlevel%==0 (echo   ✓ 恢复成功) else (echo   ✗ 恢复失败)

echo [2/7] 恢复前端 Lost.vue ...
copy "project-web\src\views\lost\Lost.vue.bak" "project-web\src\views\lost\Lost.vue" /Y
if %errorlevel%==0 (echo   ✓ 恢复成功) else (echo   ✗ 恢复失败)

echo [3/7] 恢复前端 RoomList.vue ...
copy "project-web\src\views\room\RoomList.vue.bak" "project-web\src\views\room\RoomList.vue" /Y
if %errorlevel%==0 (echo   ✓ 恢复成功) else (echo   ✗ 恢复失败)

echo [4/7] 恢复小程序 lost.vue ...
copy "seat-wx\src\pages\lost\lost.vue.bak" "seat-wx\src\pages\lost\lost.vue" /Y
if %errorlevel%==0 (echo   ✓ 恢复成功) else (echo   ✗ 恢复失败)

echo [5/7] 恢复小程序 find.vue ...
copy "seat-wx\src\pages\find\find.vue.bak" "seat-wx\src\pages\find\find.vue" /Y
if %errorlevel%==0 (echo   ✓ 恢复成功) else (echo   ✗ 恢复失败)

echo [6/7] 恢复小程序 index_detail.vue ...
copy "seat-wx\src\pages\index_detail\index_detail.vue.bak" "seat-wx\src\pages\index_detail\index_detail.vue" /Y
if %errorlevel%==0 (echo   ✓ 恢复成功) else (echo   ✗ 恢复失败)

echo [7/7] 恢复小程序 find_detail.vue ...
copy "seat-wx\src\pages\find_detail\find_detail.vue.bak" "seat-wx\src\pages\find_detail\find_detail.vue" /Y
if %errorlevel%==0 (echo   ✓ 恢复成功) else (echo   ✗ 恢复失败)

echo.
echo 删除新增的工具文件 ...
if exist "seat-wx\src\common\utils.js" (
    del "seat-wx\src\common\utils.js"
    echo   ✓ utils.js 已删除
) else (
    echo   - utils.js 不存在，跳过
)

echo.
echo ========================================
echo   恢复完成！
echo ========================================
echo.
pause
