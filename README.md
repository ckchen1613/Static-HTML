# 个人主页 - Nginx Docker 部署

一个现代化的个人主页项目，使用 Nginx 作为 Web 服务器，通过 Docker 容器化部署。

## 🌟 功能特性

### 前端功能
- **响应式设计** - 完美适配桌面端和移动端
- **现代化UI** - 使用渐变色彩和动画效果
- **交互体验** - 平滑滚动、悬停效果、打字机动画
- **技能展示** - 动态进度条显示技术技能
- **项目展示** - 卡片式布局展示个人项目
- **联系表单** - 完整的联系表单功能
- **通知系统** - 实时反馈用户操作

### 技术栈
- **HTML5** - 语义化标签结构
- **CSS3** - 现代CSS特性（Grid、Flexbox、动画）
- **JavaScript** - ES6+ 语法，模块化开发
- **Font Awesome** - 图标库
- **Google Fonts** - 字体优化

### 后端服务
- **Nginx** - 高性能Web服务器
- **Docker** - 容器化部署
- **Docker Compose** - 服务编排

## 🚀 快速开始

### 前置要求
- Docker
- Docker Compose

### 部署步骤

1. **克隆项目**
```bash
git clone <your-repo-url>
cd Static-HTML
```

2. **构建并启动容器**
```bash
# 使用 Docker Compose（推荐）
docker-compose up -d

# 或者使用 Docker 命令
docker build -t personal-website .
docker run -d -p 8080:80 --name personal-website personal-website
```

3. **访问网站**
打开浏览器访问：`http://localhost:8080`

### 管理命令

```bash
# 查看容器状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 停止服务
docker-compose down

# 重新构建并启动
docker-compose up -d --build

# 进入容器
docker exec -it personal-website sh
```

## 📁 项目结构

```
Static-HTML/
├── index.html          # 主页面
├── styles.css          # 样式文件
├── script.js           # JavaScript 功能
├── Dockerfile          # Docker 构建文件
├── nginx.conf          # Nginx 配置文件
├── docker-compose.yml  # Docker Compose 配置
├── README.md           # 项目说明
└── logs/               # 日志目录（自动创建）
```

## ⚙️ 自定义配置

### 修改个人信息

编辑 `index.html` 文件中的个人信息：

```html
<!-- 修改姓名 -->
<span class="highlight">你的姓名</span>

<!-- 修改职业描述 -->
<p class="hero-subtitle">你的职业描述</p>

<!-- 修改关于我部分 -->
<div class="about-text">
    <p>你的个人介绍...</p>
</div>

<!-- 修改技能数据 -->
<div class="progress" style="width: 90%"></div>

<!-- 修改项目信息 -->
<div class="project-content">
    <h3>项目名称</h3>
    <p>项目描述...</p>
</div>

<!-- 修改联系方式 -->
<div class="contact-item">
    <i class="fas fa-envelope"></i>
    <div>
        <h3>邮箱</h3>
        <p>your-email@example.com</p>
    </div>
</div>
```

### 修改样式

编辑 `styles.css` 文件来自定义样式：

```css
/* 修改主题色彩 */
:root {
    --primary-color: #2563eb;
    --secondary-color: #667eea;
    --accent-color: #ff6b6b;
}

/* 修改字体 */
body {
    font-family: 'Your-Font', sans-serif;
}

/* 修改背景渐变 */
.hero {
    background: linear-gradient(135deg, #your-color1 0%, #your-color2 100%);
}
```

### 修改Nginx配置

编辑 `nginx.conf` 文件来自定义服务器配置：

```nginx
# 修改端口
listen 80;

# 修改域名
server_name your-domain.com;

# 添加SSL配置
listen 443 ssl;
ssl_certificate /path/to/cert.pem;
ssl_certificate_key /path/to/key.pem;
```

## 🔧 高级配置

### 使用HTTPS

1. 获取SSL证书
2. 修改 `nginx.conf` 添加SSL配置
3. 更新 `docker-compose.yml` 映射443端口

### 使用域名

1. 修改 `nginx.conf` 中的 `server_name`
2. 配置DNS解析
3. 重启容器

### 添加反向代理

在 `nginx.conf` 中添加：

```nginx
location /api/ {
    proxy_pass http://backend-service:3000/;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
}
```

## 📊 性能优化

### 已实现的优化
- **Gzip压缩** - 减少传输大小
- **静态资源缓存** - 提高加载速度
- **图片优化** - 长期缓存
- **CDN支持** - 外部资源使用CDN
- **懒加载** - 按需加载内容

### 进一步优化建议
- 使用WebP格式图片
- 实现Service Worker缓存
- 添加资源预加载
- 使用HTTP/2
- 配置CDN

## 🔒 安全配置

### 已实现的安全措施
- **安全头** - XSS保护、点击劫持防护
- **文件访问限制** - 防止访问敏感文件
- **版本信息隐藏** - 隐藏Nginx版本
- **非root用户** - 容器内使用非特权用户

### 额外安全建议
- 配置防火墙规则
- 定期更新基础镜像
- 使用安全扫描工具
- 实施访问日志监控

## 📈 监控和维护

### 健康检查
```bash
# 检查容器健康状态
docker-compose ps

# 查看健康检查日志
docker inspect personal-website | grep Health -A 10
```

### 日志管理
```bash
# 查看访问日志
docker exec personal-website tail -f /var/log/nginx/access.log

# 查看错误日志
docker exec personal-website tail -f /var/log/nginx/error.log
```

### 备份策略
```bash
# 备份网站文件
docker cp personal-website:/usr/share/nginx/html ./backup/

# 备份Nginx配置
docker cp personal-website:/etc/nginx/nginx.conf ./backup/
```

## 🤝 贡献指南

1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 打开 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙏 致谢

- [Nginx](https://nginx.org/) - 高性能Web服务器
- [Font Awesome](https://fontawesome.com/) - 图标库
- [Google Fonts](https://fonts.google.com/) - 字体服务
- [Docker](https://www.docker.com/) - 容器化平台

## 📞 联系信息

如有问题或建议，请通过以下方式联系：

- 邮箱：your-email@example.com
- GitHub：[your-github](https://github.com/your-username)
- 网站：[your-website](https://your-website.com)

---

⭐ 如果这个项目对你有帮助，请给它一个星标！ 