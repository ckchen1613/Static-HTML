@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM 个人主页部署脚本 (Windows版本)
REM 使用方法: deploy.bat [start|stop|restart|build|logs|status]

set PROJECT_NAME=personal-website
set CONTAINER_NAME=personal-website
set PORT=8080

echo ================================
echo   个人主页 Docker 部署脚本
echo ================================

REM 检查Docker是否安装
docker --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker 未安装，请先安装 Docker
    pause
    exit /b 1
)

REM 检查Docker Compose是否安装
docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker Compose 未安装，请先安装 Docker Compose
    pause
    exit /b 1
)

REM 检查Docker服务是否运行
docker info >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker 服务未运行，请启动 Docker Desktop
    echo 请打开 Docker Desktop 应用程序，然后重试
    pause
    exit /b 1
)

REM 创建日志目录
if not exist "logs" (
    echo [INFO] 创建日志目录...
    mkdir logs
)

REM 解析命令参数
set COMMAND=%1
if "%COMMAND%"=="" set COMMAND=help

if "%COMMAND%"=="start" goto start_service
if "%COMMAND%"=="stop" goto stop_service
if "%COMMAND%"=="restart" goto restart_service
if "%COMMAND%"=="build" goto build_image
if "%COMMAND%"=="logs" goto show_logs
if "%COMMAND%"=="status" goto show_status
if "%COMMAND%"=="health" goto health_check
if "%COMMAND%"=="cleanup" goto cleanup
if "%COMMAND%"=="help" goto show_help
goto unknown_command

:start_service
echo [INFO] 启动个人主页服务...
docker-compose up -d
echo [INFO] 服务启动完成！
echo [INFO] 访问地址: http://localhost:%PORT%
goto end

:stop_service
echo [INFO] 停止个人主页服务...
docker-compose down
echo [INFO] 服务已停止
goto end

:restart_service
echo [INFO] 重启个人主页服务...
docker-compose down
docker-compose up -d
echo [INFO] 服务重启完成！
echo [INFO] 访问地址: http://localhost:%PORT%
goto end

:build_image
echo [INFO] 构建 Docker 镜像...
docker-compose build --no-cache
echo [INFO] 镜像构建完成！
goto end

:show_logs
echo [INFO] 显示服务日志...
docker-compose logs -f
goto end

:show_status
echo [INFO] 查看服务状态...
docker-compose ps
echo.
echo [INFO] 容器详细信息:
docker inspect %CONTAINER_NAME% --format="{{.State.Status}}" 2>nul
if errorlevel 1 echo [WARNING] 容器未运行
goto end

:health_check
echo [INFO] 执行健康检查...
curl -f http://localhost:%PORT%/health >nul 2>&1
if errorlevel 1 (
    echo [ERROR] 健康检查失败 ✗
) else (
    echo [INFO] 健康检查通过 ✓
)
goto end

:cleanup
echo [WARNING] 清理 Docker 资源...
docker-compose down --rmi all --volumes --remove-orphans
echo [INFO] 清理完成
goto end

:show_help
echo 使用方法: %0 [命令]
echo.
echo 可用命令:
echo   start     - 启动服务
echo   stop      - 停止服务
echo   restart   - 重启服务
echo   build     - 构建镜像
echo   logs      - 查看日志
echo   status    - 查看状态
echo   health    - 健康检查
echo   cleanup   - 清理资源
echo   help      - 显示帮助
echo.
echo 示例:
echo   %0 start    # 启动服务
echo   %0 logs     # 查看日志
echo   %0 status   # 查看状态
goto end

:unknown_command
echo [ERROR] 未知命令: %COMMAND%
goto show_help

:end
echo.
echo 按任意键退出...
pause >nul 