# 管理系统

一个现代化的全栈管理网站系统，包含用户管理、内容管理和数据统计功能。

## 技术栈

### 前端
- **React 18** - UI框架
- **TypeScript** - 类型安全
- **Vite** - 构建工具
- **Tailwind CSS** - 样式框架
- **React Router** - 路由管理
- **Zustand** - 状态管理
- **Axios** - HTTP客户端
- **Lucide React** - 图标库

### 后端
- **Node.js** - 运行环境
- **Express** - Web框架
- **TypeScript** - 类型安全
- **SQLite** - 数据库
- **JWT** - 身份认证
- **bcryptjs** - 密码加密

## 功能特性

- ✅ 用户认证（登录/注册）
- ✅ 用户管理（增删改查）
- ✅ 内容管理（增删改查）
- ✅ 权限控制（管理员/普通用户）
- ✅ 数据统计仪表板
- ✅ 响应式设计
- ✅ 现代化UI界面

## 快速开始

### 安装依赖

```bash
# 安装所有依赖（根目录、服务器、客户端）
npm run install:all
```

或者分别安装：

```bash
# 根目录
npm install

# 服务器
cd server
npm install

# 客户端
cd client
npm install
```

### 运行开发服务器

```bash
# 同时启动前后端（推荐）
npm run dev

# 或者分别启动
npm run dev:server  # 后端：http://localhost:5000
npm run dev:client  # 前端：http://localhost:3000
```

### 默认账户

系统会自动创建默认管理员账户：
- **用户名**: `admin`
- **密码**: `admin123`

## 项目结构

```
.
├── client/                 # 前端应用
│   ├── src/
│   │   ├── api/           # API接口
│   │   ├── components/    # 组件
│   │   ├── pages/         # 页面
│   │   ├── store/         # 状态管理
│   │   └── App.tsx        # 主应用
│   └── package.json
├── server/                 # 后端服务
│   ├── src/
│   │   ├── db/            # 数据库
│   │   ├── middleware/    # 中间件
│   │   ├── routes/        # 路由
│   │   └── index.ts       # 入口文件
│   └── package.json
└── package.json           # 根配置
```

## API接口

### 认证接口
- `POST /api/auth/register` - 注册
- `POST /api/auth/login` - 登录
- `GET /api/auth/me` - 获取当前用户

### 用户接口
- `GET /api/users` - 获取所有用户（需管理员）
- `GET /api/users/:id` - 获取单个用户
- `POST /api/users` - 创建用户（需管理员）
- `PUT /api/users/:id` - 更新用户
- `DELETE /api/users/:id` - 删除用户（需管理员）

### 内容接口
- `GET /api/content` - 获取所有内容
- `GET /api/content/:id` - 获取单个内容
- `POST /api/content` - 创建内容
- `PUT /api/content/:id` - 更新内容
- `DELETE /api/content/:id` - 删除内容

### 仪表板接口
- `GET /api/dashboard/stats` - 获取统计数据

## 构建生产版本

```bash
npm run build
```

构建后的文件：
- 前端：`client/dist/`
- 后端：`server/dist/`

## 环境变量

创建 `server/.env` 文件（可选）：

```env
PORT=5000
JWT_SECRET=your-secret-key-change-in-production
```

## 注意事项

1. 数据库文件 `database.sqlite` 会在首次运行时自动创建
2. 默认管理员账户会在首次运行时自动创建
3. JWT token有效期为7天
4. 生产环境请修改JWT_SECRET

## 开发建议

- 使用TypeScript确保类型安全
- 遵循RESTful API设计规范
- 保持代码整洁和可维护性
- 添加适当的错误处理
- 考虑添加单元测试和集成测试

## 许可证

MIT

