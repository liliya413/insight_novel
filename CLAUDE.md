# 星见小说 - Claude Code 工作手册

> 本项目由 Claude Code 全面接管开发，本文件是 AI 进入项目的第一入口。
> 修改本文件等同修改项目"宪法"，必须经评审。

---

## 一、项目身份

- 名称：星见小说（storys_workshop）
- 业务：网络小说阅读平台（小程序阅读端 + Web 后台管理端 + Express 后端）
- 子系统构成：
  - 小程序前端（`client/`）：面向普通用户/作者
  - 后台管理前端（`admin/`）：面向平台管理员
  - 后端服务（`server/`）：双前端共用，通过 `/api` 与 `/api/admin` 路由前缀区分
- 小程序前端技术栈：UniApp (Vue3) + uView UI + Pinia + Sass (SCSS) + TypeScript
- 后台管理前端技术栈：Vue 3 + TypeScript + Ant Design Vue 4.x + Pinia + Vue Router (Hash) + Vite + Axios + ECharts
- 后端技术栈：Node.js 18+ + Express + MySQL 8.0 + JWT（双密钥：`JWT_SECRET` 用户 / `JWT_ADMIN_SECRET` 管理员）
- 构建工具：HBuilderX / Vite（小程序）、Vite（后台）、TypeScript + nodemon（后端）
- 目标平台：微信小程序 / Web 浏览器
- 端口：后端 3000、后台开发 5173
- 部署：Windows（本地开发）/ Linux（生产）

---

## 二、必读文档

接到任何任务前 AI 必须先读：

1. `CLAUDE.md`（本文件）
2. `docs/PRD.md`（整合版 PRD，**与 REQUIREMENTS / ADMIN_REQUIREMENTS 冲突时以本文件为准**）
3. 任务涉及小程序时：`docs/REQUIREMENTS.md`
4. 任务涉及后台管理时：`docs/ADMIN_REQUIREMENTS.md`
5. 与本次任务相关的源码文件（最少 3 个相邻文件）

---

## 三、目录结构

```
storys_workshop/
├── client/                  # 小程序前端项目（UniApp）
│   ├── pages/               # 页面目录（21 个页面）
│   ├── components/          # 公共组件
│   ├── store/               # Pinia 状态管理
│   ├── api/                 # API 请求封装
│   ├── utils/               # 工具函数
│   ├── static/              # 静态资源
│   ├── styles/              # 全局样式/变量
│   ├── pages.json           # 页面路由配置
│   ├── manifest.json        # 应用配置
│   ├── uni.scss             # 全局 SCSS 变量
│   ├── App.vue              # 应用入口
│   └── main.ts              # 入口文件
├── admin/                   # 后台管理前端项目（Vue3 + Ant Design Vue + Vite）
│   ├── src/
│   │   ├── api/             # Axios 封装与各模块接口
│   │   ├── assets/          # 静态资源（图片 / logo / 图标等）
│   │   │   ├── images/      # 通用图片
│   │   │   └── logo/        # 系统 Logo
│   │   ├── components/      # 通用组件（PageContainer / SearchForm / TableActions / ImageUpload / RichEditor / EmptyState）
│   │   ├── layouts/         # AdminLayout（侧边栏 + 顶栏 + 内容区）
│   │   ├── router/          # createWebHashHistory，按模块拆分
│   │   ├── store/           # Pinia（user / app / permission）
│   │   ├── styles/          # variables / reset / common
│   │   ├── utils/           # auth / permission / format / download
│   │   ├── views/           # 17 个页面（详见 docs/PRD.md §4.1）
│   │   ├── App.vue
│   │   └── main.ts
│   ├── public/
│   ├── index.html
│   ├── vite.config.ts
│   ├── tsconfig.json
│   ├── .env.development
│   ├── .env.production
│   └── package.json
├── server/                  # 后端项目（Express）
│   ├── src/
│   │   ├── config/          # 配置（数据库/环境变量）
│   │   ├── controllers/     # 控制器（用户端 + admin 前缀）
│   │   ├── models/          # 数据模型（含 admin / tag / bookTag / notice / vipPlan / adminLog / loginLog / systemSettings）
│   │   ├── routes/          # 路由定义
│   │   │   └── admin/       # 后台管理路由子目录（按模块聚合）
│   │   ├── middleware/      # auth / adminAuth / role / superAdmin / adminLog / upload / validator / logger / errorHandler
│   │   ├── utils/           # jwt / password / response / orderNo / upload / excel
│   │   ├── uploads/         # 本地静态文件存储（按月份子目录）
│   │   ├── app.ts           # Express 应用配置
│   │   └── server.ts        # 服务启动入口
│   ├── package.json
│   ├── tsconfig.json
│   └── .env
├── sql/                     # 数据库脚本
│   ├── init.sql             # 建表脚本
│   └── seed.sql             # 初始数据
├── docs/                    # 文档
│   ├── PRD.md               # 整合版 PRD（小程序 + 后台 + 后端 + 数据库）
│   ├── REQUIREMENTS.md      # 小程序需求
│   └── ADMIN_REQUIREMENTS.md # 后台管理需求
└── CLAUDE.md                # 本文件
```

---

## 四、强制规则（违反禁止合并）

### 4.1 分层架构

**小程序前端（`client/`）：**
1. 页面（pages）只做 UI 渲染 + 调用 store/api + 生命周期
2. 业务状态统一放 Pinia store
3. API 调用统一封装到 `api/` 目录，页面不直接调用 `uni.request`
4. 公共 UI 抽离为组件（components）
5. 工具函数放 `utils/`，禁止在页面中写重复逻辑

**后台管理前端（`admin/`）：**
1. 视图（views）只做 UI 渲染 + 调用 store/api + 生命周期；禁止在视图内直接 `axios()`
2. API 调用统一封装到 `api/` 目录，所有请求经 `api/request.ts` 拦截器（自动附加 `Authorization: Bearer <token>`）
3. Pinia 按业务域拆分：`user`（当前管理员）/ `app`（侧边栏折叠/主题）/ `permission`（角色路由过滤）
4. 通用组件（PageContainer / SearchForm / TableActions / ImageUpload / RichEditor）必须复用，禁止页面内重复实现
5. 路由使用 `createWebHashHistory`，路由表按模块拆分到 `router/modules/`，`meta.requiresAuth`、`meta.role` 控制鉴权与角色（`super` / `normal`）
6. 优先使用 Ant Design Vue 组件，减少自定义样式；图表统一用 `vue-echarts`

**后端（`server/`）：**
1. Controller 只做参数校验 + 调用 Model/Service + 响应
2. 业务逻辑放 Controller 或独立 Service（轻量项目允许 Controller 承载简单逻辑）
3. Model 层负责数据库操作（SQL 查询）
4. 路由定义与 Controller 分离；后台路由统一挂在 `routes/admin/` 子目录，并通过 `/api/admin` 前缀聚合
5. 中间件处理横切关注点：
   - 用户接口链路：`logger → cors → bodyParser → 路由 → auth → role → controller → errorHandler`
   - 管理接口链路：`logger → cors → bodyParser → 路由 → adminAuth → superAdmin? → adminLog → controller → errorHandler`
6. 用户与管理员是两套独立账号体系（`users` / `admins`），JWT 载荷必须包含 `subjectType: 'user' | 'admin'` 防止越权

### 4.2 SQL 规范

1. 禁止 `SELECT *`，必须指定字段
2. 禁止无 WHERE 的 UPDATE / DELETE
3. 所有查询必须能命中索引
4. 分页查询必须限制最大 pageSize（≤50）
5. 金额字段统一 `DECIMAL(10,2)`
6. 必须使用参数化查询（`?` 占位符），禁止拼接 SQL
7. 大批量操作分批处理（≤1000/批）

### 4.3 API 规范

1. 响应结构统一：`{ code, message, data }`
2. `code = 200` 表示成功
3. 错误码按模块划分（400参数错误/401未登录/403无权限/404不存在/409冲突/500服务器错误）
4. 时间统一 `YYYY-MM-DD HH:mm:ss` 字符串
5. 分页响应包含 `{ list, pagination: { current, pageSize, total } }`
6. 所有需登录接口必须校验 JWT Token；管理接口必须经 `adminAuth` 中间件 + `roleGuard` 二次校验
7. 路由前缀：用户端 `/api/*`、后台管理端 `/api/admin/*`，两者不得混用
8. 文件上传使用 `multipart/form-data`，单文件 ≤ 5MB，仅允许 `image/jpeg|png|webp|gif`

### 4.4 前端样式规范

**小程序前端（`client/`）：**
1. 尺寸单位统一使用 `rpx`
2. 命名方式：BEM（Block__Element--Modifier）
3. 颜色/字号/间距使用 SCSS 变量，禁止硬编码
4. 组件样式使用 `scoped`
5. 优先使用 uView 组件，减少自定义样式

**后台管理前端（`admin/`）：**
1. 尺寸单位使用 `px` / `rem`，禁止使用 `rpx`
2. 颜色/间距/字号使用 `styles/variables.scss` 中的 SCSS 变量（`$color-primary` / `$sidebar-width` / `$content-padding` 等），禁止硬编码
3. 组件样式使用 `scoped`，全局样式只允许进入 `styles/common.scss`
4. 优先使用 Ant Design Vue 组件 + 主题变量，减少自定义样式
5. 图表统一用 `vue-echarts`，禁止页面内手写 ECharts 初始化逻辑

### 4.5 安全规范

1. 禁止 SQL 拼接，必须参数化（`?` 占位符）
2. 禁止 `eval` / `exec`
3. JWT 密钥从 `.env` 读取，禁止硬编码；用户与管理员密钥分离（`JWT_SECRET` / `JWT_ADMIN_SECRET`）
4. 禁止在代码/日志/注释中出现密钥
5. 敏感字段（密码/token）禁止日志输出
6. 密码使用 bcrypt 加密存储（cost = 10）
7. 后台登录失败 5 次/小时锁账号 15 分钟
8. 列表接口最大 `pageSize = 50`
9. 后台管理操作必须经 `adminLog` 中间件异步写入 `admin_logs`，不阻塞响应

### 4.6 微信小程序规范

1. 常驻 TabBar 页面使用 `uni.switchTab` 跳转
2. 普通页面使用 `uni.navigateTo` 跳转
3. Token 存储使用 `uni.setStorageSync('token')`
4. 登录态检查封装为 `checkLogin()` 工具函数
5. 请求域名开发阶段勾选"不校验合法域名"
6. 分享功能使用 `onShareAppMessage()` / `onShareTimeline()`

### 4.7 后台管理规范

1. 后台 Token 存储使用 `localStorage('admin_token')`，与小程序 Token 隔离
2. 路由守卫必须校验 `meta.requiresAuth` 与 `meta.role`，超级管理员专属路由（管理员管理 / 操作日志）必须二次校验 `adminInfo.role === 'super'`
3. 超级管理员账号不可被删除/禁用，普通管理员不得操作超级管理员
4. 公告发布写入 `notices` 后，按 `target` 范围批量插入 `messages` 表（每批 ≤ 1000 条）
5. 文件上传只走 `/api/admin/upload/*`，返回完整 URL；图片裁剪通过 `vue-cropper` 在前端预处理
6. 富文本编辑统一使用 `wangeditor`，提交前需做 XSS 过滤
7. Excel 导出统一通过 `utils/download.ts` + `xlsx` 实现，避免页面内重复封装

---

## 五、AI 修改红线（禁止自动修改）

🔴 **以下 AI 不允许自动修改，必须用户明确指令 + 二次确认**：

1. `server/.env` 环境变量文件（含 `JWT_SECRET` / `JWT_ADMIN_SECRET` / `WX_*`）
2. `client/manifest.json` 中的 AppID 和域名配置
3. `admin/.env.production` 中的 `VITE_API_BASE_URL` 等部署变量
4. 数据库中已有数据的 `TRUNCATE` / `DROP` / 无 WHERE 操作
5. JWT 密钥生成逻辑（用户端与管理端均涉及）
6. 微信支付相关逻辑（`wx.requestPayment`）
7. 用户/管理员密码加密方式变更
8. 超级管理员账号（`admin`）的角色降级或删除逻辑
9. `package.json`（client / admin / server 任一）添加新依赖（需确认）

🟠 **以下属高风险，AI 修改前必须先输出方案 + 用户确认**：

- 用户认证中间件（`middleware/auth.ts`）逻辑变更
- 管理员认证中间件（`middleware/adminAuth.ts` / `superAdmin.ts` / `adminLog.ts`）逻辑变更
- 数据库表结构变更（新增/删除/修改字段）
- API 路由结构变更（含 `/api` 与 `/api/admin` 前缀划分）
- Pinia store 核心状态结构变更（小程序 user/book、后台 user/permission）
- `pages.json` TabBar 配置变更
- `admin/src/router/` 守卫逻辑或角色路由表变更
- 公告→消息批量推送逻辑变更（影响所有用户消息列表）

🟢 **以下可直接修改**：

- 新增页面（client pages / admin views） / 组件 / API 封装
- 新增 Controller / Model / Route（含 admin 子目录）
- 修复明确的 Bug / Typo
- 添加样式调整
- 新增工具函数
- 文档变更

---

## 六、提交规范

每次代码修改后 git commit：

- 中文 message
- 格式：`[模块] 功能说明`
- 示例：`[首页] 完成轮播图和分类入口`、`[后端] 新增小说列表接口`、`[阅读器] 修复翻页逻辑`、`[后台-小说] 新增推荐切换`、`[后台-公告] 实现批量推送`
- 单 commit 单个主题
- 小程序前端模块名参考：首页/分类/书架/阅读器/搜索/用户/VIP/消息/组件/样式
- 后台前端模块名参考：后台-登录/后台-概览/后台-报表/后台-小说/后台-章节/后台-分类/后台-标签/后台-用户/后台-作者/后台-订单/后台-VIP/后台-评论/后台-公告/后台-轮播/后台-管理员/后台-日志/后台-设置/后台-个人
- 后端模块名参考：认证/小说/章节/分类/评论/书架/搜索/VIP/消息/作者/管理/admin-认证/admin-概览/admin-报表/admin-小说/admin-章节/admin-分类/admin-标签/admin-用户/admin-作者/admin-订单/admin-VIP/admin-评论/admin-公告/admin-轮播/admin-管理员/admin-日志/admin-上传/admin-设置

---

## 七、运行命令

```bash
# === 后端 ===
cd server
npm install                    # 安装依赖
npm run dev                    # 启动开发服务器（nodemon 热更新，端口 3000）
npm run build                  # 构建 TypeScript
npm run start                  # 启动生产版本

# === 小程序前端 ===
cd client
npm install                    # 安装依赖
npx uni -p mp-weixin           # 编译为微信小程序（开发模式）
npx uni build -p mp-weixin     # 构建生产版本

# === 后台管理前端 ===
cd admin
npm install                    # 安装依赖
npm run dev                    # 启动开发服务器（Vite，端口 5173，已配 /api 代理至后端 3000）
npm run build                  # 构建生产版本（dist/）
npm run preview                # 本地预览生产构建

# === 数据库 ===
mysql -u root -p novel_db < sql/init.sql    # 初始化建表
mysql -u root -p novel_db < sql/seed.sql    # 导入种子数据

# === 推荐启动顺序 ===
# 1. 数据库 → 2. 后端 (3000) → 3. 后台 (5173) → 4. HBuilderX 打开 client/ 运行至微信开发者工具
```

---

## 八、环境变量

**后端 `server/.env`**（不入仓）：

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=novel_user
DB_PASSWORD=
DB_NAME=novel_db

JWT_SECRET=                    # 用户 JWT 密钥，强随机至少 32 字节
JWT_ADMIN_SECRET=              # 管理员 JWT 密钥，与 JWT_SECRET 必须不同
JWT_EXPIRES_IN=7d
JWT_ADMIN_EXPIRES_IN=2d

NODE_ENV=development
PORT=3060

WX_APPID=                      # 微信小程序 AppID
WX_SECRET=                     # 微信小程序 AppSecret

UPLOAD_DIR=./uploads           # 文件上传目录（按月份分子目录）
UPLOAD_MAX_SIZE=5242880        # 单文件最大字节数（5MB）
```

**后台前端 `admin/.env.development`**（开发环境）：

```env
VITE_API_BASE_URL=/api
VITE_APP_TITLE=星见小说后台管理系统
```

**后台前端 `admin/.env.production`**（生产环境，部署时按实际域名替换）：

```env
VITE_API_BASE_URL=https://your-domain.com/api
VITE_APP_TITLE=星见小说后台管理系统
```

---

## 九、AI 工作流程

收到任务后：

```
1. 阅读 CLAUDE.md + docs/PRD.md（按任务面再读 REQUIREMENTS.md / ADMIN_REQUIREMENTS.md）
2. 阅读相关源码：
   - 小程序任务：client/ 下相关页面/组件/store/api 至少 3 个
   - 后台任务：admin/ 下相关 view/api/router/store 至少 3 个
   - 后端任务：server/src/ 下相关 controller/route/model/middleware 至少 3 个
3. 分析修改范围 / 副作用 / 风险等级（注意是否跨子系统）
4. 风险等级 ≥ 🟠 → 输出方案，等待用户确认
5. 实施修改（完整路径 + 修改原因）
6. 校验：
   - 小程序：确认无语法错误
   - 后台：确认 TypeScript 编译通过 + 路由/权限守卫无破坏
   - 后端：确认 TypeScript 编译通过 + 双前缀路由无冲突
7. 给出影响范围说明（影响页面 / 影响接口 / 影响子系统）
8. 自动 git commit（中文 message，注意区分 [前端]/[后台]/[后端] 模块前缀）
```

---

## 十、开发阶段优先级

按阶段推进（详见 docs/PRD.md 第 10 节）：

🔴 Phase 1（基础设施）：
1. 数据库建表脚本（含全部业务表 + admins / tags / book_tags / notices / vip_plans / admin_logs / login_logs / system_settings）+ 种子数据
2. 后端 Express 项目初始化 + 中间件链（含 adminAuth / superAdmin / adminLog）
3. 小程序 UniApp 项目初始化 + pages.json + 全局样式
4. 后台 Vue3 + Ant Design Vue 项目初始化（Vite + Hash 路由）
5. 后台布局（侧边栏 + 顶栏） + 登录页

🟠 Phase 2（用户体系）：
6. 用户：微信登录 / 手机号登录 / JWT
7. 管理员：登录 / 修改密码 / 个人中心
8. 后台：管理员管理（仅超管）

🟡 Phase 3（核心阅读）：
9. 小程序：首页 / 分类 / 排行榜 / 搜索 / 书籍详情 / 阅读器
10. 后端：小说/章节/分类/标签 接口
11. 后台：小说管理 + 章节管理 + 分类管理 + 标签管理

🟢 Phase 4（用户功能）：
12. 小程序：书架 / 收藏 / 阅读历史 / 评论
13. 后台：用户管理 + 用户详情 + 作者管理 + 评论管理

🔵 Phase 5（VIP 与订单）：
14. 后台：VIP 套餐管理（替代硬编码套餐）
15. 小程序：会员中心 + 模拟支付
16. 后台：订单管理 + 订单详情 + 退款

🟣 Phase 6（运营功能）：
17. 后台：轮播图管理 / 公告管理（含批量推送至 messages）/ 系统设置
18. 小程序：消息中心

⚪ Phase 7（数据与日志）：
19. 后台：数据概览（图表 + 待办）
20. 后台：数据报表（用户/内容/收入 + Excel 导出）
21. 后端：操作日志中间件
22. 后台：操作日志 / 登录日志

⚫ Phase 8（联调与优化）：
23. 三端联调 + 接口与权限测试
24. 性能：索引优化 / 接口缓存
25. 部署文档

---

## 十一、默认账号

| 系统 | 用户名 | 默认密码 | 角色 | 备注 |
|------|--------|----------|------|------|
| 后台 | admin | admin123 | 超级管理员 | 首次登录强制修改密码，禁止删除/降级 |
| 后台 | operator | operator123 | 普通管理员 | 种子数据，可被超管管理 |
| 小程序 | （微信扫码） | - | 读者 | 通过 `/api/auth/wx-login` 创建 |

> 完整套餐 / 分类 / 标签 / 系统设置默认值见 docs/PRD.md 第十一节附录。

---

**最后**：本文件由项目负责人审定，AI 不得自行删改本文件。
