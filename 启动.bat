@echo off
chcp 65001 >nul
title 约克销售30天打卡系统

echo ========================================
echo   约克销售30天打卡系统
echo ========================================
echo.

cd /d "%~dp0"

echo [1/2] 检查Python环境...
"C:\Users\15497\.workbuddy\binaries\python\versions\3.13.12\python.exe" -c "import flask, PIL" 2>nul
if errorlevel 1 (
    echo 安装依赖...
    "C:\Users\15497\.workbuddy\binaries\python\versions\3.13.12\python.exe" -m pip install flask pillow
)

echo [2/2] 启动服务...
echo.
echo  服务地址 (本机访问):
echo    http://localhost:5000
echo.
echo  局域网访问 (同WiFi下的手机可用):
echo    http://本机IP:5000
echo.
echo  管理员邀请码: yorke2026
echo.
echo  按 Ctrl+C 退出
echo ========================================
echo.

"C:\Users\15497\.workbuddy\binaries\python\versions\3.13.12\python.exe" app.py

pause