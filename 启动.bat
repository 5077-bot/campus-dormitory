@echo off
chcp 65001 >nul
title 校园宿舍管理系统

echo ============================================
echo        校园宿舍管理系统 - 一键启动
echo ============================================
echo.

:: 检查 Node.js 是否安装
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Node.js，请先安装：
    echo https://nodejs.org  下载 LTS 版本，安装后重试
    echo.
    pause
    exit
)

echo [1/4] 检查后端依赖...
if not exist "server\node_modules" (
    echo 正在安装后端依赖，请稍候...
    cd server
    call npm install
    cd ..
)
echo 后端依赖就绪

echo [2/4] 检查前端依赖...
if not exist "node_modules" (
    echo 正在安装前端依赖，请稍候...
    call npm install
)
echo 前端依赖就绪

echo [3/4] 启动后端服务...
start "后端服务" cmd /c "cd server && node index.js"

echo [4/4] 启动前端服务...
timeout /t 2 /nobreak >nul
start "前端服务" cmd /c "node node_modules/vite/bin/vite.js --port 3000 --open"

echo.
echo ============================================
echo  启动完成！浏览器将自动打开
echo  登录账号: admin    密码: admin123
echo  关闭此窗口不会影响系统运行
echo  如需停止，关闭"后端服务"和"前端服务"窗口即可
echo ============================================
echo.
pause
