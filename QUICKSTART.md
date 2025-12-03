# 快速启动指南

## 第一步：安装依赖

在项目根目录运行：

```bash
npm run install:all
```

这会自动安装根目录、服务器和客户端的所有依赖。

## 第二步：启动开发服务器

```bash
npm run dev
```

这会同时启动：
- 后端服务器：http://localhost:5000
- 前端应用：http://localhost:3000

## 第三步：访问应用

打开浏览器访问：http://localhost:3000

## 默认登录账户

- **用户名**: `admin`
- **密码**: `admin123`

## 功能说明

### 1. 登录/注册
- 首次使用可以使用默认管理员账户登录
- 也可以注册新账户

### 2. 仪表板
- 查看系统统计数据
- 查看最近用户和热门内容

### 3. 用户管理
- 查看所有用户
- 创建、编辑、删除用户（需要管理员权限）
- 搜索用户

### 4. 内容管理
- 创建、编辑、删除内容
- 按分类和状态筛选
- 搜索内容

## 常见问题

### 端口被占用
如果5000或3000端口被占用，可以修改：
- 后端端口：编辑 `server/src/index.ts` 中的 `PORT`
- 前端端口：编辑 `client/vite.config.ts` 中的 `server.port`

### 数据库问题
数据库文件 `database.sqlite` 会在首次运行时自动创建。如果遇到问题，可以删除该文件重新运行。

### 依赖安装失败
如果遇到依赖安装问题，可以尝试：
```bash
# 清除缓存
npm cache clean --force

# 删除node_modules后重新安装
rm -rf node_modules */node_modules
npm run install:all
```

## 下一步

- 查看 `README.md` 了解更多详细信息
- 根据需要修改配置和功能
- 添加更多功能模块

