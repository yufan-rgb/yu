@echo off
echo ====================================
echo 安装所有依赖
echo ====================================
echo.

echo [1/3] 安装根目录依赖...
call npm install
if errorlevel 1 (
    echo 根目录依赖安装失败！
    pause
    exit /b 1
)
echo ✓ 根目录依赖安装完成
echo.

echo [2/3] 安装服务器依赖...
cd server
call npm install
if errorlevel 1 (
    echo 服务器依赖安装失败！
    cd ..
    pause
    exit /b 1
)
cd ..
echo ✓ 服务器依赖安装完成
echo.

echo [3/3] 安装客户端依赖...
cd client
call npm install
if errorlevel 1 (
    echo 客户端依赖安装失败！
    cd ..
    pause
    exit /b 1
)
cd ..
echo ✓ 客户端依赖安装完成
echo.

echo ====================================
echo 所有依赖安装完成！
echo ====================================
echo.
echo 现在可以运行 start.bat 启动项目
echo 或者运行: npm run dev
echo.
pause

