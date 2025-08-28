#!/bin/bash

# 个人主页部署脚本
# 使用方法: ./deploy.sh [start|stop|restart|build|logs|status]

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 项目信息
PROJECT_NAME="personal-website"
CONTAINER_NAME="personal-website"
PORT="8080"

# 打印带颜色的消息
print_message() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}================================${NC}"
    echo -e "${BLUE}  个人主页 Docker 部署脚本${NC}"
    echo -e "${BLUE}================================${NC}"
}

# 检查Docker是否安装
check_docker() {
    if ! command -v docker &> /dev/null; then
        print_error "Docker 未安装，请先安装 Docker"
        exit 1
    fi
    
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose 未安装，请先安装 Docker Compose"
        exit 1
    fi
}

# 检查Docker服务是否运行
check_docker_service() {
    if ! docker info &> /dev/null; then
        print_error "Docker 服务未运行，请启动 Docker 服务"
        exit 1
    fi
}

# 创建日志目录
create_logs_directory() {
    if [ ! -d "logs" ]; then
        print_message "创建日志目录..."
        mkdir -p logs
    fi
}

# 启动服务
start_service() {
    print_message "启动个人主页服务..."
    create_logs_directory
    docker-compose up -d
    print_message "服务启动完成！"
    print_message "访问地址: http://localhost:$PORT"
}

# 停止服务
stop_service() {
    print_message "停止个人主页服务..."
    docker-compose down
    print_message "服务已停止"
}

# 重启服务
restart_service() {
    print_message "重启个人主页服务..."
    docker-compose down
    docker-compose up -d
    print_message "服务重启完成！"
    print_message "访问地址: http://localhost:$PORT"
}

# 构建镜像
build_image() {
    print_message "构建 Docker 镜像..."
    docker-compose build --no-cache
    print_message "镜像构建完成！"
}

# 查看日志
show_logs() {
    print_message "显示服务日志..."
    docker-compose logs -f
}

# 查看状态
show_status() {
    print_message "查看服务状态..."
    docker-compose ps
    echo ""
    print_message "容器详细信息:"
    docker inspect $CONTAINER_NAME --format='{{.State.Status}}' 2>/dev/null || print_warning "容器未运行"
}

# 清理资源
cleanup() {
    print_warning "清理 Docker 资源..."
    docker-compose down --rmi all --volumes --remove-orphans
    print_message "清理完成"
}

# 健康检查
health_check() {
    print_message "执行健康检查..."
    if curl -f http://localhost:$PORT/health &> /dev/null; then
        print_message "健康检查通过 ✓"
    else
        print_error "健康检查失败 ✗"
        return 1
    fi
}

# 显示帮助信息
show_help() {
    echo "使用方法: $0 [命令]"
    echo ""
    echo "可用命令:"
    echo "  start     - 启动服务"
    echo "  stop      - 停止服务"
    echo "  restart   - 重启服务"
    echo "  build     - 构建镜像"
    echo "  logs      - 查看日志"
    echo "  status    - 查看状态"
    echo "  health    - 健康检查"
    echo "  cleanup   - 清理资源"
    echo "  help      - 显示帮助"
    echo ""
    echo "示例:"
    echo "  $0 start    # 启动服务"
    echo "  $0 logs     # 查看日志"
    echo "  $0 status   # 查看状态"
}

# 主函数
main() {
    print_header
    
    # 检查前置条件
    check_docker
    check_docker_service
    
    # 解析命令参数
    case "${1:-help}" in
        start)
            start_service
            ;;
        stop)
            stop_service
            ;;
        restart)
            restart_service
            ;;
        build)
            build_image
            ;;
        logs)
            show_logs
            ;;
        status)
            show_status
            ;;
        health)
            health_check
            ;;
        cleanup)
            cleanup
            ;;
        help|--help|-h)
            show_help
            ;;
        *)
            print_error "未知命令: $1"
            show_help
            exit 1
            ;;
    esac
}

# 执行主函数
main "$@" 