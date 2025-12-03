@echo off
echo 正在安装依赖...
call npm install
if errorlevel 1 (
    echo 根目录依赖安装失败！
    pause
    exit /b 1
)

cd server
call npm install
if errorlevel 1 (
    echo 服务器依赖安装失败！
    cd ..
    pause
    exit /b 1
)

cd ../client
call npm install
if errorlevel 1 (
    echo 客户端依赖安装失败！
    cd ..
    pause
    exit /b 1
)

cd ..
echo.
echo 依赖安装完成！
echo.
echo 正在启动开发服务器...
echo.
start "后端服务器" cmd /k "cd server && npm run dev"
timeout /t 3 /nobreak >nul
start "前端应用" cmd /k "cd client && npm run dev"
echo.
echo 服务器已启动！
echo 前端: http://localhost:3000
echo 后端: http://localhost:5000
echo.
pause

