# 🚀 快速启动指南

## 5分钟快速部署

### 1. 启动Docker Desktop
确保Docker Desktop已经启动并运行。

### 2. 一键部署
在项目目录中运行以下命令：

**Windows用户：**
```cmd
deploy.bat start
```

**Linux/Mac用户：**
```bash
./deploy.sh start
```

### 3. 访问网站
打开浏览器访问：`http://localhost:8080`

## 📋 常用命令

| 命令 | 说明 | Windows | Linux/Mac |
|------|------|---------|-----------|
| 启动服务 | 启动个人主页 | `deploy.bat start` | `./deploy.sh start` |
| 停止服务 | 停止个人主页 | `deploy.bat stop` | `./deploy.sh stop` |
| 重启服务 | 重启个人主页 | `deploy.bat restart` | `./deploy.sh restart` |
| 查看日志 | 显示运行日志 | `deploy.bat logs` | `./deploy.sh logs` |
| 查看状态 | 显示服务状态 | `deploy.bat status` | `./deploy.sh status` |
| 健康检查 | 检查服务健康 | `deploy.bat health` | `./deploy.sh health` |

## 🔧 自定义配置

### 修改个人信息
编辑 `index.html` 文件，找到以下部分并修改：

```html
<!-- 修改姓名 -->
<span class="highlight">你的姓名</span>

<!-- 修改职业描述 -->
<p class="hero-subtitle">你的职业描述</p>

<!-- 修改联系方式 -->
<p>your-email@example.com</p>
```

### 修改样式
编辑 `styles.css` 文件来自定义颜色和样式：

```css
/* 修改主题色彩 */
.highlight {
    background: linear-gradient(45deg, #your-color1, #your-color2);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}
```

## 🐛 故障排除

### Docker Desktop未启动
```
[ERROR] Docker 服务未运行，请启动 Docker Desktop
```
**解决方案：** 打开Docker Desktop应用程序

### 端口被占用
```
[ERROR] 端口8080已被占用
```
**解决方案：** 修改 `docker-compose.yml` 中的端口映射

### 构建失败
```
[ERROR] 构建失败
```
**解决方案：** 运行 `deploy.bat build` 重新构建

## 📞 获取帮助

- 查看完整文档：`README.md`
- 运行帮助命令：`deploy.bat help`
- 检查服务状态：`deploy.bat status`

## 🎉 恭喜！

你的个人主页已经成功部署！现在可以：
- 自定义内容和样式
- 添加你的项目
- 配置域名和HTTPS
- 分享给朋友访问 