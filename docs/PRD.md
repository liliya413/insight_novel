# 星见小说 - 产品需求文档 (PRD)

> 版本: v3.0
> 更新日期: 2026-06-18
> 状态: 整合版（小程序 + 后台 + 后端 + 数据库）
> 关联文档: [REQUIREMENTS.md](REQUIREMENTS.md) | [ADMIN_REQUIREMENTS.md](ADMIN_REQUIREMENTS.md)

---

## 一、项目概述

### 1.1 项目简介

星见小说是一个网络小说阅读平台，由三部分组成：

| 子系统 | 形态 | 面向 | 工程目录 |
|--------|------|------|----------|
| 小程序前端 | 微信小程序 | 普通用户/作者 | `client/` |
| 后台管理前端 | Web 单页应用 | 平台管理员 | `admin/` |
| 后端服务 | Express API | 双前端共用 | `server/` |

三端共用一套 MySQL 数据库与 Express 后端，前后端分离，通过 `/api` 与 `/api/admin` 路由前缀区分用户接口与管理接口。

### 1.2 整体技术栈

| 层级 | 小程序前端 | 后台管理前端 | 后端 |
|------|------------|--------------|------|
| 框架 | UniApp (Vue3) | Vue 3 + TypeScript | Express.js |
| UI 组件 | uView UI | Ant Design Vue 4.x | - |
| 状态管理 | Pinia | Pinia | - |
| 样式 | SCSS + rpx | SCSS | - |
| 构建 | HBuilderX / Vite | Vite | tsc + nodemon |
| HTTP | uni.request 封装 | Axios 封装 | - |
| 路由 | pages.json | Vue Router (Hash) | Express Router |
| 运行环境 | 微信小程序 | Web 浏览器 | Node.js 18+ |
| 数据库 | - | - | MySQL 8.0 |
| 鉴权 | JWT (Token) | JWT (Token) | JWT |
| 端口 | - | 5173 (dev) | 3000 |

### 1.3 项目目录

```
storys_workshop/
├── client/             # 微信小程序 (UniApp + Vue3 + uView)
├── admin/              # 后台管理 (Vue3 + Ant Design + Vite)
├── server/             # 后端服务 (Express + MySQL)
├── sql/                # 数据库脚本 (init.sql / seed.sql)
├── docs/               # 文档
│   ├── REQUIREMENTS.md       # 小程序需求
│   ├── ADMIN_REQUIREMENTS.md # 后台管理需求
│   └── PRD.md                # 整合版 PRD（本文件）
└── CLAUDE.md
```

---

## 二、角色与权限模型

| 角色 | 来源系统 | 默认权限 |
|------|----------|----------|
| 游客 | 小程序 | 浏览首页/分类/排行/搜索/详情 |
| 读者 | 小程序 | 阅读、收藏、书架、评论、VIP 购买、消息 |
| 作者 | 小程序 | 读者权限 + 作品管理 + 数据统计 |
| 普通管理员 | 后台 | 后台除管理员管理、系统级配置外的全部功能 |
| 超级管理员 | 后台 | 后台全部功能 + 管理员管理 + 操作日志 |

**鉴权说明:**
- 小程序用户与后台管理员是两套独立账号体系，分别存于 `users` 与 `admins` 表
- JWT 载荷区分 `subjectType: 'user' | 'admin'`，避免越权
- 后台接口必须经过 `adminAuth` 中间件 + `roleGuard` 二次校验

---

## 三、微信小程序需求 (Client)

> 完整内容见 [REQUIREMENTS.md](REQUIREMENTS.md)，本节仅汇总并指出与后台/后端的对接点。

### 3.1 页面清单 (21 页)

**TabBar (5 页):** 首页 / 分类 / 书架 / 消息 / 我的

**普通页面 (16 页):** 登录 / 排行榜 / 搜索 / 书籍详情 / 阅读器 / 作者主页 / 会员中心 / 阅读记录 / 我的收藏 / 设置 / 个人资料 / 书单推荐 / 热门标签 / 新书速递 / 分类筛选 / 支付页面

### 3.2 关键交互与后端对接

| 功能 | 小程序入口 | 调用接口 | 备注 |
|------|------------|----------|------|
| 微信登录 | 登录页 | `POST /api/auth/wx-login` | wx.login → code 换 token |
| 手机号登录 | 登录页 | `POST /api/auth/sms` + `POST /api/auth/phone-login` | 验证码登录 |
| 首页聚合数据 | 首页 | `GET /api/book/home` | 单接口聚合 banner / 推荐 / 排行 |
| 阅读章节 | 阅读器 | `GET /api/book/:id/chapters/:chapterId` | 付费章节校验 VIP |
| 加入书架 | 详情/阅读器 | `POST /api/bookshelf` | 同步阅读进度 |
| VIP 开通 | 会员中心 | `POST /api/vip/order` + `POST /api/vip/pay` | 模拟支付，预留 wx.requestPayment |
| 公告/消息 | 消息中心 | `GET /api/message/list` | 后台公告推送来源 |

---

## 四、后台管理系统需求 (Admin) ⭐重点

### 4.1 侧边栏菜单结构 (优化后 17 页)

> 标 ★ 的为本次新增项

| 一级菜单 | 二级菜单 | 路由 | 图标 | 权限 |
|---------|----------|------|------|------|
| 登录 ★ | - | `#/login` | - | 游客 |
| 数据概览 | - | `#/dashboard` | DashboardOutlined | 管理员 |
| 数据报表 ★ | - | `#/report` | LineChartOutlined | 管理员 |
| 内容管理 | 小说管理 | `#/book/list` | BookOutlined | 管理员 |
| | 小说编辑 | `#/book/edit/:id?` | - | 管理员 |
| | 章节管理 | `#/chapter/list` | FileTextOutlined | 管理员 |
| | 章节编辑 ★ | `#/chapter/edit/:id?` | - | 管理员 |
| | 分类管理 ★ | `#/category/list` | AppstoreOutlined | 管理员 |
| | 标签管理 ★ | `#/tag/list` | TagsOutlined | 管理员 |
| 用户中心 | 用户管理 | `#/user/list` | UserOutlined | 管理员 |
| | 用户详情 ★ | `#/user/detail/:id` | - | 管理员 |
| | 作者管理 ★ | `#/author/list` | EditOutlined | 管理员 |
| 订单中心 | 订单管理 | `#/order/list` | ShoppingOutlined | 管理员 |
| | 订单详情 ★ | `#/order/detail/:id` | - | 管理员 |
| | VIP 套餐 ★ | `#/vip/plans` | CrownOutlined | 管理员 |
| 互动管理 | 评论管理 | `#/comment/list` | MessageOutlined | 管理员 |
| | 公告管理 ★ | `#/notice/list` | NotificationOutlined | 管理员 |
| 资源管理 | 轮播图管理 | `#/banner/list` | PictureOutlined | 管理员 |
| 系统管理 | 管理员管理 ★ | `#/admin/list` | TeamOutlined | 超级管理员 |
| | 操作日志 ★ | `#/admin/log` | FileSearchOutlined | 超级管理员 |
| | 系统设置 | `#/settings` | SettingOutlined | 管理员 |
| | 个人中心 ★ | `#/profile` | UserOutlined | 管理员 |

### 4.2 页面详细设计

#### 4.2.1 登录页 (`#/login`) ★

**布局:**
- 居中卡片：站点 Logo + "星见小说后台管理系统" 标题
- 表单：用户名 / 密码 / 验证码（图形验证码可选）
- 按钮：登录
- 底部：版权信息 + ICP 备案号

**逻辑:**
- 登录成功保存 `admin_token` 至 localStorage
- 写入 `admin_info`（角色、昵称、头像）到 Pinia
- 跳转至 `#/dashboard`

#### 4.2.2 数据概览 (`#/dashboard`)

**统计卡片 (4 张):** 总用户数 / 总作品数 / 总收入 / 总评论数（带 7 日环比趋势）

**图表区:**
- 阅读趋势折线图（近 30 天）
- 作品分类占比饼图
- 收入趋势柱状图（按月）★ 新增
- 用户增长折线图 ★ 新增

**列表区:**
- 热门小说 TOP5
- 最新注册用户 TOP5
- 待审核评论数量提醒 ★ 新增
- 待处理订单提醒 ★ 新增

#### 4.2.3 数据报表 (`#/report`) ★

**报表分类（Tab 切换）:**
- 用户报表：注册量 / 活跃量 / VIP 转化率（按日/周/月）
- 内容报表：小说阅读量 TOP / 章节阅读时长 / 分类阅读分布
- 收入报表：订单数 / 支付金额 / 退款率（按时间维度）

**操作:**
- 时间范围筛选（今日 / 7 日 / 30 日 / 自定义）
- 导出 Excel ★ 新增

#### 4.2.4 小说管理列表 (`#/book/list`)

**筛选区:** 书名 / 作者 / 分类 / 状态 / 是否推荐 ★

**表格列:** 封面 / 书名 / 作者 / 分类 / 标签 ★ / 字数 / 章节数 / 状态 / 推荐 ★ / 阅读量 ★ / 更新时间 / 操作

**操作:** 编辑 / 推荐 / 章节 / 删除

#### 4.2.5 小说新增/编辑 (`#/book/edit/:id?`)

**表单:**
- 封面（图片上传，支持裁剪）
- 书名 *
- 分类 *
- 作者 * （搜索关联 users 表 role=author 的用户）
- 标签（多选，关联 tags 表）★
- 简介（富文本编辑器）★
- 连载状态 *
- 是否 VIP 章节默认 ★
- 是否首页推荐 ★
- 排序权重 ★

#### 4.2.6 章节管理列表 (`#/chapter/list`)

**筛选:** 所属小说（必选下拉） / 章节名

**表格列:** 序号 / 章节名 / 字数 / 是否免费 / 发布时间 / 操作

**操作:** 新增章节 ★ / 编辑 / 删除 / 批量上下架 ★

#### 4.2.7 章节新增/编辑 (`#/chapter/edit/:id?`) ★

**表单:**
- 所属小说（不可编辑，仅显示）
- 章节标题 *
- 章节序号
- 是否免费
- 章节内容（富文本编辑器，自动统计字数）

#### 4.2.8 分类管理 (`#/category/list`) ★

**表格列:** 排序 / 图标 / 分类名 / 关联小说数 / 创建时间 / 操作

**操作:** 新增 / 编辑 / 删除 / 拖拽排序

**编辑弹窗:** 分类名 / 图标上传 / 排序

#### 4.2.9 标签管理 (`#/tag/list`) ★

**表格列:** 标签名 / 颜色 / 关联小说数 / 是否热门 / 创建时间 / 操作

**操作:** 新增 / 编辑 / 删除 / 设为热门（前端"热门标签"页展示）

#### 4.2.10 用户管理 (`#/user/list`)

**统计:** 总用户 / VIP 用户 / 今日新增 / 今日活跃 ★

**筛选:** 用户名 / 手机号 / 角色（读者/作者）★ / VIP 状态 ★ / 注册时间范围 ★

**表格列:** 头像 / 用户名 / 手机号 / 角色 / 累计消费 / VIP 状态 / 注册时间 / 最后登录 / 操作

**操作:** 详情 ★ / 禁用/启用 / 重置密码 ★ / 调整角色 / 删除

#### 4.2.11 用户详情 (`#/user/detail/:id`) ★

**信息卡:** 头像 / 昵称 / 手机号 / 注册时间 / VIP 状态 / 角色

**Tab 切换:**
- 基本信息（可编辑）
- 订单记录（关联表格）
- 阅读历史
- 评论记录
- 收藏列表

#### 4.2.12 作者管理 (`#/author/list`) ★

**筛选:** 作者名 / 状态

**表格列:** 头像 / 笔名 / 真实姓名 / 作品数 / 总字数 / 总粉丝数 / 状态 / 操作

**操作:** 详情 / 转普通用户 / 禁用 / 删除

#### 4.2.13 订单管理 (`#/order/list`)

**统计:** 今日订单数 / 今日金额 / 退款数 ★

**筛选:** 订单号 / 用户 / 套餐类型 / 状态 / 日期范围

**表格列:** 订单号 / 用户 / 套餐 / 金额 / 状态 / 支付方式 ★ / 支付时间 / 操作

**操作:** 详情 ★ / 退款

#### 4.2.14 订单详情 (`#/order/detail/:id`) ★

- 订单基础信息
- 用户信息
- 套餐信息
- 支付流水（与微信支付预留字段对应）
- 退款记录

#### 4.2.15 VIP 套餐管理 (`#/vip/plans`) ★

**表格列:** 套餐名 / 时长（天） / 价格 / 原价 / 折扣 / 排序 / 状态 / 操作

**操作:** 新增 / 编辑 / 上架/下架 / 排序

> 注：本页打通后，小程序 `/api/vip/plans` 直接读取数据库，不再硬编码。

#### 4.2.16 评论管理 (`#/comment/list`)

**统计:** 待审核数 / 已通过数 / 已拒绝数 ★

**筛选:** 小说 / 用户 / 状态 / 日期

**表格列:** 评论内容 / 关联小说 / 用户 / 评分 ★ / 时间 / 状态 / 操作

**操作:** 通过 / 拒绝 / 删除 / 批量审核 ★

#### 4.2.17 公告管理 (`#/notice/list`) ★

**表格列:** 标题 / 类型（系统/活动/更新） / 推送范围（全部/VIP/读者/作者）/ 状态 / 发布时间 / 操作

**操作:** 新增 / 编辑 / 发布 / 撤回 / 删除

**编辑表单:** 标题 / 类型 / 推送范围 / 内容（富文本） / 是否定时发送 / 定时时间

> 公告发布后写入 `messages` 表，向用户范围内插入消息记录。

#### 4.2.18 轮播图管理 (`#/banner/list`)

**表格列:** 封面图 / 标题 ★ / 跳转类型 ★（小说/外链/无）/ 排序 / 状态 / 操作

**编辑弹窗:** 封面 / 标题 / 跳转类型（小说时关联 `book_id`，外链时填 URL）/ 排序 / 起止时间 ★ / 状态

#### 4.2.19 管理员管理 (`#/admin/list`) ★ 仅超级管理员

**表格列:** 用户名 / 昵称 / 头像 / 角色 / 状态 / 最后登录时间 / 操作

**操作:** 新增 / 编辑 / 重置密码 / 禁用 / 删除

> 安全：超级管理员账号不可被删除，不可被普通管理员操作。

#### 4.2.20 操作日志 (`#/admin/log`) ★ 仅超级管理员

**筛选:** 操作人 / 操作类型 / 模块 / 日期范围

**表格列:** 操作人 / IP / 操作类型 / 模块 / 描述 / 操作时间

**操作类型枚举:** login / logout / create / update / delete / audit / refund / push

#### 4.2.21 个人中心 (`#/profile`) ★

- 基本信息：头像 / 昵称（可编辑）
- 安全设置：修改密码（旧密码 + 新密码 + 确认密码）
- 登录记录（最近 10 条）

#### 4.2.22 系统设置 (`#/settings`)

**Tab 切换:**
- **基本信息:** 站点名称 / Logo / 站点描述 / ICP 备案号 / 客服电话
- **业务配置 ★:** 默认每页字符数 / 试读章节数 / 评论审核开关 / 注册开关
- **支付配置 ★:** 微信支付 AppId / 商户号（仅显示是否配置，编辑需在 .env）
- **缓存管理 ★:** 一键清理首页缓存 / 排行榜缓存

---

## 五、API 接口设计

### 5.1 基础规范

**请求格式:**
- Content-Type: `application/json`
- 鉴权: `Authorization: Bearer <token>`
- 文件上传: `multipart/form-data`

**响应格式:**
```json
{ "code": 200, "message": "success", "data": {} }
```

**分页响应:**
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "list": [],
    "pagination": { "current": 1, "pageSize": 20, "total": 100 }
  }
}
```

**错误码:**

| Code | 含义 |
|------|------|
| 200 | 成功 |
| 400 | 参数错误 |
| 401 | 未登录/Token 失效 |
| 403 | 无权限 |
| 404 | 资源不存在 |
| 409 | 资源冲突（如重复创建） |
| 500 | 服务端错误 |

### 5.2 用户端接口 `/api/*`

> 详细列表见 [REQUIREMENTS.md §4](REQUIREMENTS.md)，下方列出聚合：

| 模块 | 前缀 | 主要接口 |
|------|------|----------|
| 认证 | `/api/auth` | wx-login / phone-login / sms / refresh / logout |
| 用户 | `/api/user` | profile / avatar / password |
| 小说 | `/api/book` | list / detail / chapters / home / rank / recommend |
| 章节 | `/api/chapter` | CRUD（作者权限） |
| 分类 | `/api/category` | list |
| 评论 | `/api/comment` | list / create / delete / like |
| 书架 | `/api/bookshelf` | list / add / remove / progress |
| 搜索 | `/api/search` | search / hot / history |
| VIP | `/api/vip` | plans / status / order / pay / orders |
| 消息 | `/api/message` | list / unread / read / read-all |
| 作者 | `/api/author` | info / books / stats |
| 标签 ★ | `/api/tag` | list / hot |
| 公告 ★ | `/api/notice` | list / detail |
| 文件上传 ★ | `/api/upload` | image / avatar |

### 5.3 后台管理接口 `/api/admin/*` ⭐ 完整版

#### 5.3.1 管理员认证

| 方法 | 路径 | 说明 |
|------|------|------|
| POST | `/api/admin/auth/login` | 登录 |
| POST | `/api/admin/auth/logout` | 登出 |
| GET | `/api/admin/auth/info` | 当前管理员信息 |
| PUT | `/api/admin/auth/password` ★ | 修改密码 |
| GET | `/api/admin/auth/login-logs` ★ | 自己的登录记录 |

#### 5.3.2 数据统计与报表

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/dashboard/stats` | 总览统计 |
| GET | `/api/admin/dashboard/trend` | 阅读趋势 |
| GET | `/api/admin/dashboard/category-stats` | 分类占比 |
| GET | `/api/admin/dashboard/hot-books` | 热门小说 TOP5 |
| GET | `/api/admin/dashboard/latest-users` | 最新用户 |
| GET | `/api/admin/dashboard/income-trend` ★ | 收入趋势 |
| GET | `/api/admin/dashboard/user-growth` ★ | 用户增长 |
| GET | `/api/admin/dashboard/pending-summary` ★ | 待办汇总（待审核评论/待处理订单） |
| GET | `/api/admin/report/users` ★ | 用户报表 |
| GET | `/api/admin/report/content` ★ | 内容报表 |
| GET | `/api/admin/report/income` ★ | 收入报表 |
| GET | `/api/admin/report/export` ★ | 导出 Excel |

#### 5.3.3 小说管理

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/books` | 列表 |
| GET | `/api/admin/books/:id` | 详情 ★ |
| POST | `/api/admin/books` | 新增 |
| PUT | `/api/admin/books/:id` | 更新 |
| DELETE | `/api/admin/books/:id` | 删除 |
| PUT | `/api/admin/books/:id/status` | 状态 |
| PUT | `/api/admin/books/:id/recommend` | 推荐切换 |

#### 5.3.4 章节管理

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/chapters` | 列表 |
| GET | `/api/admin/chapters/:id` | 详情 |
| POST | `/api/admin/chapters` ★ | 新增 |
| PUT | `/api/admin/chapters/:id` | 更新 |
| DELETE | `/api/admin/chapters/:id` | 删除 |
| PUT | `/api/admin/chapters/batch/status` ★ | 批量上下架 |

#### 5.3.5 分类管理 ★

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/categories` | 列表 |
| POST | `/api/admin/categories` | 新增 |
| PUT | `/api/admin/categories/:id` | 更新 |
| DELETE | `/api/admin/categories/:id` | 删除 |
| PUT | `/api/admin/categories/sort` | 批量排序 |

#### 5.3.6 标签管理 ★

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/tags` | 列表 |
| POST | `/api/admin/tags` | 新增 |
| PUT | `/api/admin/tags/:id` | 更新 |
| DELETE | `/api/admin/tags/:id` | 删除 |
| PUT | `/api/admin/tags/:id/hot` | 热门切换 |

#### 5.3.7 用户管理

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/users` | 列表 |
| GET | `/api/admin/users/:id` | 详情 ★ |
| GET | `/api/admin/users/:id/orders` ★ | 用户订单 |
| GET | `/api/admin/users/:id/history` ★ | 阅读历史 |
| GET | `/api/admin/users/:id/comments` ★ | 评论记录 |
| PUT | `/api/admin/users/:id/status` | 启用/禁用 |
| PUT | `/api/admin/users/:id/role` | 调整角色 |
| PUT | `/api/admin/users/:id/reset-password` ★ | 重置密码 |
| DELETE | `/api/admin/users/:id` ★ | 删除 |

#### 5.3.8 作者管理 ★

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/authors` | 列表（仅 role=author） |
| GET | `/api/admin/authors/:id` | 详情 |
| PUT | `/api/admin/authors/:id/demote` | 降级为读者 |

#### 5.3.9 订单管理

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/orders` | 列表 |
| GET | `/api/admin/orders/:id` ★ | 详情 |
| PUT | `/api/admin/orders/:id/refund` | 退款 |

#### 5.3.10 VIP 套餐管理 ★

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/vip-plans` | 列表 |
| POST | `/api/admin/vip-plans` | 新增 |
| PUT | `/api/admin/vip-plans/:id` | 更新 |
| DELETE | `/api/admin/vip-plans/:id` | 删除 |
| PUT | `/api/admin/vip-plans/:id/status` | 上下架 |

#### 5.3.11 评论管理

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/comments` | 列表 |
| PUT | `/api/admin/comments/:id/audit` | 审核 |
| PUT | `/api/admin/comments/batch/audit` ★ | 批量审核 |
| DELETE | `/api/admin/comments/:id` | 删除 |

#### 5.3.12 公告/消息推送 ★

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/notices` | 列表 |
| GET | `/api/admin/notices/:id` | 详情 |
| POST | `/api/admin/notices` | 新增 |
| PUT | `/api/admin/notices/:id` | 更新 |
| DELETE | `/api/admin/notices/:id` | 删除 |
| POST | `/api/admin/notices/:id/publish` | 发布（写入消息表） |
| POST | `/api/admin/notices/:id/recall` | 撤回 |

#### 5.3.13 轮播图管理

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/banners` | 列表 |
| POST | `/api/admin/banners` | 新增 |
| PUT | `/api/admin/banners/:id` | 更新 |
| DELETE | `/api/admin/banners/:id` | 删除 |
| PUT | `/api/admin/banners/:id/status` | 状态切换 |
| PUT | `/api/admin/banners/sort` | 批量排序 |

#### 5.3.14 管理员管理 ★ 仅超级管理员

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/admins` | 列表 |
| POST | `/api/admin/admins` | 新增 |
| PUT | `/api/admin/admins/:id` | 更新 |
| PUT | `/api/admin/admins/:id/status` | 启用/禁用 |
| PUT | `/api/admin/admins/:id/reset-password` | 重置密码 |
| DELETE | `/api/admin/admins/:id` | 删除 |

#### 5.3.15 操作日志 ★ 仅超级管理员

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/logs/operation` | 操作日志列表 |
| GET | `/api/admin/logs/login` | 登录日志列表 |

#### 5.3.16 文件上传 ★

| 方法 | 路径 | 说明 |
|------|------|------|
| POST | `/api/admin/upload/image` | 通用图片上传（封面/Banner/图标） |
| POST | `/api/admin/upload/avatar` | 头像上传 |

#### 5.3.17 系统设置

| 方法 | 路径 | 说明 |
|------|------|------|
| GET | `/api/admin/settings` | 获取所有设置 |
| PUT | `/api/admin/settings` | 批量更新 |
| POST | `/api/admin/settings/cache/clear` ★ | 清理缓存 |

---

## 六、数据库设计 ⭐ 完整版

### 6.1 ER 关系概览

```mermaid
erDiagram
    users ||--o{ books : "创作"
    users ||--o{ bookshelves : "收藏"
    users ||--o{ comments : "评论"
    users ||--o{ vip_orders : "购买"
    users ||--o{ messages : "接收"
    users ||--o{ read_history : "阅读"
    admins ||--o{ admin_logs : "操作"
    admins ||--o{ login_logs : "登录"
    admins ||--o{ notices : "发布"
    notices ||--o{ messages : "推送至"
    books ||--o{ chapters : "包含"
    books ||--o{ comments : "被评论"
    books ||--o{ bookshelves : "被收藏"
    books ||--o{ read_history : "被阅读"
    books ||--o{ book_tags : "拥有"
    tags ||--o{ book_tags : "归属"
    categories ||--o{ books : "归类"
    vip_plans ||--o{ vip_orders : "对应"
    banners ||--o| books : "关联"
```

### 6.2 数据表结构

#### 6.2.1 users 用户表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 用户 ID |
| wx_openid | VARCHAR(100) UNIQUE | 微信 openid |
| wx_unionid | VARCHAR(100) | unionid |
| username | VARCHAR(50) UNIQUE | 用户名 |
| nickname | VARCHAR(50) | 昵称 |
| phone | VARCHAR(20) UNIQUE | 手机号 |
| email | VARCHAR(100) | 邮箱 |
| password | VARCHAR(255) | 密码（bcrypt） |
| avatar | VARCHAR(500) | 头像 |
| gender | TINYINT | 性别（0未知/1男/2女） ★ |
| signature | VARCHAR(255) | 签名 ★ |
| role | ENUM('reader','author') | 角色 |
| status | TINYINT DEFAULT 1 | 状态 |
| vip_expire_time | DATETIME | VIP 过期时间 |
| total_consumption | DECIMAL(10,2) DEFAULT 0 | 累计消费 ★ |
| last_login_at | DATETIME | 最后登录 ★ |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

> 索引：`wx_openid`, `phone`, `role`, `status`, `created_at`

#### 6.2.2 admins 管理员表 ✏️ 修订

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 管理员 ID |
| username | VARCHAR(50) UNIQUE | 用户名 |
| password | VARCHAR(255) | 密码（bcrypt） |
| nickname | VARCHAR(50) | 昵称 |
| avatar | VARCHAR(500) | 头像 |
| role | ENUM('super','normal') DEFAULT 'normal' ★ | 角色 |
| status | TINYINT DEFAULT 1 | 状态 |
| last_login_at | DATETIME | 最后登录 |
| last_login_ip | VARCHAR(50) ★ | 最后登录 IP |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

#### 6.2.3 books 小说表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 小说 ID |
| title | VARCHAR(100) | 书名 |
| author_id | INT | 作者 ID |
| category_id | INT | 分类 ID |
| cover_image | VARCHAR(500) | 封面 |
| description | TEXT | 简介 |
| word_count | INT | 总字数 |
| chapter_count | INT | 章节数 |
| status | ENUM('serializing','completed','paused') | 状态 |
| is_recommended | TINYINT DEFAULT 0 | 推荐 |
| is_vip | TINYINT DEFAULT 0 ★ | 是否 VIP 默认付费 |
| sort_weight | INT DEFAULT 0 ★ | 排序权重 |
| rating | DECIMAL(2,1) | 评分 |
| view_count | INT | 阅读量 |
| like_count | INT | 点赞数 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

#### 6.2.4 chapters 章节表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 章节 ID |
| book_id | INT | 小说 ID |
| title | VARCHAR(100) | 标题 |
| content | LONGTEXT | 内容 |
| word_count | INT | 字数 |
| is_free | TINYINT | 免费 |
| is_published | TINYINT DEFAULT 1 ★ | 是否上架 |
| sort_order | INT | 排序 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME ★ | 更新时间 |

#### 6.2.5 categories 分类表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 分类 ID |
| name | VARCHAR(50) | 分类名 |
| icon | VARCHAR(200) | 图标 |
| book_count | INT | 小说数 |
| sort_order | INT | 排序 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME ★ | 更新时间 |

#### 6.2.6 tags 标签表 ★

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 标签 ID |
| name | VARCHAR(30) UNIQUE | 标签名 |
| color | VARCHAR(20) | 标签色 |
| is_hot | TINYINT DEFAULT 0 | 是否热门 |
| book_count | INT DEFAULT 0 | 关联小说数 |
| sort_order | INT | 排序 |
| created_at | DATETIME | 创建时间 |

#### 6.2.7 book_tags 小说-标签关联表 ★

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| book_id | INT | 小说 ID |
| tag_id | INT | 标签 ID |
| created_at | DATETIME | 创建时间 |

> 联合唯一索引：`(book_id, tag_id)`

#### 6.2.8 bookshelves 书架表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| user_id | INT | 用户 ID |
| book_id | INT | 小说 ID |
| chapter_id | INT | 最近章节 |
| read_progress | INT | 阅读进度（字数） |
| created_at | DATETIME | 加入时间 |
| updated_at | DATETIME | 更新时间 |

#### 6.2.9 comments 评论表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 评论 ID |
| user_id | INT | 用户 ID |
| book_id | INT | 小说 ID |
| content | TEXT | 内容 |
| rating | TINYINT | 评分（1-10） |
| status | TINYINT DEFAULT 0 | 状态 |
| audit_admin_id | INT ★ | 审核管理员 |
| audit_at | DATETIME ★ | 审核时间 |
| like_count | INT | 点赞数 |
| created_at | DATETIME | 创建时间 |

#### 6.2.10 vip_plans VIP 套餐表 ★

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| name | VARCHAR(50) | 套餐名 |
| code | ENUM('monthly','quarterly','yearly','permanent') UNIQUE | 编码 |
| duration_days | INT | 时长（天）/-1 永久 |
| price | DECIMAL(10,2) | 现价 |
| original_price | DECIMAL(10,2) | 原价 |
| benefits | TEXT | 权益描述 |
| is_active | TINYINT DEFAULT 1 | 是否上架 |
| sort_order | INT | 排序 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

#### 6.2.11 vip_orders VIP 订单表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 订单 ID |
| order_no | VARCHAR(50) UNIQUE | 订单号 |
| user_id | INT | 用户 ID |
| plan_id | INT ★ | 套餐 ID |
| plan_type | ENUM(...) | 套餐类型（冗余字段） |
| amount | DECIMAL(10,2) | 金额 |
| pay_method | VARCHAR(20) DEFAULT 'mock' ★ | 支付方式 |
| transaction_no | VARCHAR(100) ★ | 第三方流水号 |
| status | TINYINT | 状态 |
| paid_at | DATETIME | 支付时间 |
| expire_at | DATETIME | VIP 过期时间 |
| refund_at | DATETIME ★ | 退款时间 |
| refund_admin_id | INT ★ | 操作退款的管理员 |
| created_at | DATETIME | 创建时间 |

#### 6.2.12 messages 消息表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 消息 ID |
| user_id | INT | 接收者 |
| notice_id | INT ★ | 关联公告 ID（系统类） |
| type | ENUM('system','interaction','subscription') | 类型 |
| title | VARCHAR(100) | 标题 |
| content | TEXT | 内容 |
| is_read | TINYINT | 已读 |
| created_at | DATETIME | 创建时间 |

#### 6.2.13 notices 公告表 ★

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | 公告 ID |
| title | VARCHAR(100) | 标题 |
| content | TEXT | 内容（富文本） |
| type | ENUM('system','activity','update') | 类型 |
| target | ENUM('all','vip','reader','author') | 推送范围 |
| status | ENUM('draft','published','recalled') | 状态 |
| publish_at | DATETIME | 发布时间 |
| publisher_admin_id | INT | 发布人 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

#### 6.2.14 banners 轮播图表 ✏️ 修订

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| title | VARCHAR(100) ★ | 标题 |
| image_url | VARCHAR(500) | 图片 URL |
| link_type | ENUM('book','external','none') ★ | 跳转类型 |
| link_target | VARCHAR(500) ★ | 跳转目标（书 ID 或 URL） |
| book_id | INT | 关联小说（兼容字段） |
| sort_order | INT | 排序 |
| start_time | DATETIME ★ | 生效起 |
| end_time | DATETIME ★ | 生效止 |
| is_active | TINYINT | 启用 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME ★ | 更新时间 |

#### 6.2.15 read_history 阅读历史表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| user_id | INT | 用户 ID |
| book_id | INT | 小说 ID |
| chapter_id | INT | 章节 ID |
| read_time | INT | 时长（秒） |
| created_at | DATETIME | 阅读时间 |

> 联合索引：`(user_id, book_id)` 取最近一条作"最近阅读"

#### 6.2.16 admin_logs 操作日志表 ★

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| admin_id | INT | 管理员 ID |
| action | VARCHAR(50) | 操作类型 |
| module | VARCHAR(50) | 模块 |
| description | VARCHAR(500) | 描述 |
| target_type | VARCHAR(50) | 目标类型 |
| target_id | INT | 目标 ID |
| ip | VARCHAR(50) | 操作 IP |
| user_agent | VARCHAR(500) | UA |
| created_at | DATETIME | 操作时间 |

#### 6.2.17 login_logs 登录日志表 ★

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| admin_id | INT | 管理员 ID |
| ip | VARCHAR(50) | IP |
| user_agent | VARCHAR(500) | UA |
| status | TINYINT | 1 成功 / 0 失败 |
| fail_reason | VARCHAR(255) | 失败原因 |
| created_at | DATETIME | 时间 |

#### 6.2.18 system_settings 系统设置表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PK AI | ID |
| key | VARCHAR(100) UNIQUE | 设置键 |
| value | TEXT | 设置值（JSON 字符串可） |
| group | VARCHAR(50) ★ | 分组（basic/business/payment） |
| description | VARCHAR(255) | 描述 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

---

## 七、前端工程规范

### 7.1 小程序前端 (`client/`)

> 详见 [REQUIREMENTS.md §6](REQUIREMENTS.md)。核心约束：

- 页面只做 UI + 调用 store/api + 生命周期
- API 统一封装到 `api/`，禁止页面内直接 `uni.request`
- Pinia 按业务域拆分：user / book / bookshelf / message / vip
- 所有尺寸单位 `rpx`；样式用 SCSS 变量 + BEM
- TabBar 跳转用 `uni.switchTab`，普通页面用 `uni.navigateTo`

### 7.2 后台管理前端 (`admin/`)

#### 7.2.1 项目结构

```
admin/
├── src/
│   ├── api/                    # Axios 封装与各模块接口
│   │   ├── request.ts          # 拦截器/Token/错误处理
│   │   ├── auth.ts
│   │   ├── dashboard.ts
│   │   ├── report.ts           ★
│   │   ├── book.ts
│   │   ├── chapter.ts
│   │   ├── category.ts         ★
│   │   ├── tag.ts              ★
│   │   ├── user.ts
│   │   ├── author.ts           ★
│   │   ├── order.ts
│   │   ├── vipPlan.ts          ★
│   │   ├── comment.ts
│   │   ├── notice.ts           ★
│   │   ├── banner.ts
│   │   ├── admin.ts            ★
│   │   ├── log.ts              ★
│   │   ├── upload.ts           ★
│   │   └── settings.ts
│   ├── components/
│   │   ├── PageContainer.vue   # 统一页面容器
│   │   ├── SearchForm.vue      # 通用筛选表单
│   │   ├── TableActions.vue    # 表格操作列
│   │   ├── ImageUpload.vue     # 图片上传（裁剪）
│   │   ├── RichEditor.vue      # 富文本编辑器
│   │   └── EmptyState.vue
│   ├── layouts/
│   │   └── AdminLayout.vue     # 侧边栏 + 顶栏 + 内容区
│   ├── router/
│   │   ├── index.ts            # createWebHashHistory
│   │   └── modules/            # 按模块拆分路由
│   ├── store/
│   │   ├── index.ts
│   │   ├── user.ts             # 当前管理员
│   │   ├── app.ts              # 侧边栏折叠/主题
│   │   └── permission.ts       # 角色权限路由过滤
│   ├── styles/
│   │   ├── variables.scss
│   │   ├── reset.scss
│   │   └── common.scss
│   ├── utils/
│   │   ├── auth.ts             # token 存取
│   │   ├── permission.ts       # 角色判断
│   │   ├── format.ts           # 时间/金额/手机号脱敏
│   │   └── download.ts         ★ # Excel 导出
│   ├── views/                  # 17 个页面（见 §4.1）
│   ├── App.vue
│   └── main.ts
├── public/
├── index.html
├── vite.config.ts
├── tsconfig.json
├── .env.development
├── .env.production
└── package.json
```

#### 7.2.2 核心依赖

```json
{
  "vue": "^3.4.0",
  "vue-router": "^4.3.0",
  "pinia": "^2.1.0",
  "ant-design-vue": "^4.1.0",
  "@ant-design/icons-vue": "^7.0.0",
  "axios": "^1.6.0",
  "echarts": "^5.5.0",
  "vue-echarts": "^7.0.0",
  "dayjs": "^1.11.0",
  "vue-cropper": "^1.1.0",
  "wangeditor": "^5.1.0",
  "xlsx": "^0.18.0"
}
```

#### 7.2.3 Axios 拦截器

- 请求拦截：自动附加 `Authorization: Bearer <token>`
- 响应拦截：
  - `code === 200` → 透传 `data`
  - `code === 401` → 清 token + 跳 `/login`
  - `code === 403` → `message.error('无权限')`
  - 其他 → `message.error(msg)`
- baseURL 取自 `import.meta.env.VITE_API_BASE_URL`

#### 7.2.4 路由守卫

```typescript
router.beforeEach(async (to) => {
  const userStore = useUserStore()
  if (to.meta.requiresAuth === false) return true
  if (!userStore.token) return '/login'
  if (!userStore.adminInfo) await userStore.fetchInfo()
  // 超级管理员专属路由
  if (to.meta.role === 'super' && userStore.adminInfo?.role !== 'super') {
    message.error('需要超级管理员权限')
    return '/dashboard'
  }
  return true
})
```

#### 7.2.5 SCSS 变量

```scss
// styles/variables.scss
$color-primary: #1890ff;
$color-success: #52c41a;
$color-warning: #faad14;
$color-error: #f5222d;

$sidebar-width: 220px;
$sidebar-collapsed-width: 64px;
$header-height: 56px;
$content-padding: 24px;

$font-size-base: 14px;
$border-radius-base: 4px;
```

#### 7.2.6 Vite 配置

```typescript
// vite.config.ts
export default defineConfig({
  plugins: [vue()],
  resolve: { alias: { '@': '/src' } },
  server: {
    port: 5173,
    proxy: {
      '/api': { target: 'http://localhost:3060', changeOrigin: true }
    }
  }
})
```

---

## 八、后端工程规范

### 8.1 项目结构（在原有基础上扩展）

```
server/src/
├── config/
├── controllers/
│   ├── (原有 11 个)
│   ├── adminAuthController.ts        ★
│   ├── adminDashboardController.ts   ★
│   ├── adminReportController.ts      ★
│   ├── adminBookController.ts        ★
│   ├── adminChapterController.ts     ★
│   ├── adminCategoryController.ts    ★
│   ├── adminTagController.ts         ★
│   ├── adminUserController.ts        ★
│   ├── adminAuthorController.ts      ★
│   ├── adminOrderController.ts       ★
│   ├── adminVipPlanController.ts     ★
│   ├── adminCommentController.ts     ★
│   ├── adminNoticeController.ts      ★
│   ├── adminBannerController.ts      ★
│   ├── adminAdminController.ts       ★
│   ├── adminLogController.ts         ★
│   ├── adminUploadController.ts      ★
│   └── adminSettingsController.ts    ★
├── models/
│   ├── (原有 10 个)
│   ├── admin.ts                      ★
│   ├── tag.ts                        ★
│   ├── bookTag.ts                    ★
│   ├── notice.ts                     ★
│   ├── vipPlan.ts                    ★
│   ├── adminLog.ts                   ★
│   ├── loginLog.ts                   ★
│   └── systemSettings.ts             ★
├── routes/
│   ├── (原有 11 个)
│   └── admin/                        ★ 子目录划分
│       ├── index.ts                  # 聚合 admin 路由
│       ├── auth.ts
│       ├── dashboard.ts
│       ├── ...（按 §5.3 模块）
│       └── upload.ts
├── middleware/
│   ├── auth.ts                       # 用户 JWT
│   ├── adminAuth.ts                  ★ # 管理员 JWT
│   ├── role.ts                       # 角色校验
│   ├── superAdmin.ts                 ★ # 超管校验
│   ├── adminLog.ts                   ★ # 操作日志记录
│   ├── upload.ts                     ★ # multer 上传
│   ├── validator.ts
│   ├── logger.ts
│   └── errorHandler.ts
├── utils/
│   ├── jwt.ts
│   ├── password.ts
│   ├── response.ts
│   ├── orderNo.ts
│   ├── upload.ts                     ★ # 文件存储
│   └── excel.ts                      ★ # 报表导出
├── app.ts
└── server.ts
```

### 8.2 中间件链

| 链路 | 顺序 |
|------|------|
| 用户接口 | logger → cors → bodyParser → 路由 → auth → role → controller → errorHandler |
| 管理接口 | logger → cors → bodyParser → 路由 → adminAuth → superAdmin? → adminLog → controller → errorHandler |

### 8.3 文件上传

- 使用 `multer` 接收 `multipart/form-data`
- 本地存储：`server/uploads/{yyyyMM}/`
- 静态访问：`app.use('/uploads', express.static('uploads'))`
- 限制：单文件 ≤ 5MB，仅 `image/jpeg|png|webp|gif`
- 返回：`{ url: 'http://host:3000/uploads/202606/xxx.jpg' }`

### 8.4 操作日志中间件

`adminLog` 中间件在路由匹配后挂载，根据 `req.method` + `req.path` 解析 `action`/`module`/`description`，写入 `admin_logs`，**异步写入不阻塞响应**。

### 8.5 公告发布逻辑

发布公告时：
1. 更新 `notices.status = 'published'`、`publish_at = NOW()`
2. 按 `target` 字段查询匹配用户 ID 列表
3. 批量插入 `messages` 表（每批 1000 条，遵循 CLAUDE.md §4.2 规则）
4. 撤回时删除关联 `messages` 记录（`notice_id = ?`）

### 8.6 安全加固

- bcrypt cost = 10
- JWT 密钥从 `.env` 读取，且区分 `JWT_SECRET`（用户）与 `JWT_ADMIN_SECRET`（管理员）
- 登录失败 5 次/小时锁账号 15 分钟（写 Redis 或内存计数）
- 所有 SQL 查询参数化（`?` 占位）
- 列表接口最大 `pageSize = 50`

---

## 九、开发环境

### 9.1 环境要求

| 工具 | 版本 |
|------|------|
| Node.js | ≥ 18.x |
| npm / pnpm | ≥ 8.x |
| MySQL | ≥ 8.0 |
| HBuilderX | ≥ 4.x（小程序开发） |
| 微信开发者工具 | 最新 |
| Git | ≥ 2.x |

### 9.2 启动顺序

```bash
# 1. 数据库
mysql -u root -p novel_db < sql/init.sql
mysql -u root -p novel_db < sql/seed.sql

# 2. 后端
cd server && npm install && npm run dev      # http://localhost:3060

# 3. 后台管理
cd admin && npm install && npm run dev       # http://localhost:5173

# 4. 小程序：HBuilderX 打开 client/，运行到微信开发者工具
```

### 9.3 环境变量

**`server/.env`**

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=novel_user
DB_PASSWORD=
DB_NAME=novel_db

JWT_SECRET=                        # 用户 JWT
JWT_ADMIN_SECRET=                  # 管理员 JWT
JWT_EXPIRES_IN=7d
JWT_ADMIN_EXPIRES_IN=2d

NODE_ENV=development
PORT=3060

WX_APPID=
WX_SECRET=

UPLOAD_DIR=./uploads
UPLOAD_MAX_SIZE=5242880
```

**`admin/.env.development`**

```env
VITE_API_BASE_URL=/api
VITE_APP_TITLE=星见小说后台管理系统
```

---

## 十、开发阶段规划（统一版）

### Phase 1 - 基础设施（第 1-2 周）
- [ ] 数据库建表脚本（含 §6.2 全部表）+ 种子数据
- [ ] 后端 Express 项目初始化 + 中间件链
- [ ] 小程序 UniApp 项目初始化
- [ ] 后台 Vue3 + Ant Design 项目初始化（Vite + Hash 路由）
- [ ] 后台布局（侧边栏 + 顶栏） + 登录页

### Phase 2 - 用户体系（第 3 周）
- [ ] 用户：微信登录 / 手机号登录 / JWT
- [ ] 管理员：登录 / 修改密码 / 个人中心
- [ ] 小程序：登录页 + 用户中心
- [ ] 后台：管理员管理（仅超管）

### Phase 3 - 核心阅读（第 4-5 周）
- [ ] 小程序：首页 / 分类 / 排行榜 / 搜索 / 书籍详情 / 阅读器
- [ ] 后端：小说/章节/分类/标签 接口
- [ ] 后台：小说管理 + 章节管理 + 分类管理 + 标签管理

### Phase 4 - 用户功能（第 6 周）
- [ ] 小程序：书架 / 收藏 / 阅读历史 / 评论
- [ ] 后台：用户管理 + 用户详情 + 作者管理 + 评论管理

### Phase 5 - VIP 与订单（第 7 周）
- [ ] 后台：VIP 套餐管理（替代硬编码套餐）
- [ ] 小程序：会员中心 + 模拟支付
- [ ] 后台：订单管理 + 订单详情 + 退款

### Phase 6 - 运营功能（第 8 周）
- [ ] 后台：轮播图管理
- [ ] 后台：公告管理（含批量推送至 messages）
- [ ] 小程序：消息中心
- [ ] 后台：系统设置

### Phase 7 - 数据与日志（第 9 周）
- [ ] 后台：数据概览（图表 + 待办）
- [ ] 后台：数据报表（用户/内容/收入 + Excel 导出）
- [ ] 后端：操作日志中间件
- [ ] 后台：操作日志 / 登录日志

### Phase 8 - 联调与优化（第 10-11 周）
- [ ] 三端联调
- [ ] 接口与权限测试
- [ ] 性能：索引优化 / 接口缓存
- [ ] 部署文档

---

## 十一、附录

### 11.1 默认账号

| 系统 | 用户名 | 密码 | 角色 |
|------|--------|------|------|
| 后台 | admin | 123456 | 超级管理员（首次登录强制修改） |
| 后台 | operator | operator123 | 普通管理员（种子数据） |
| 小程序 | （微信扫码） | - | 读者 |

### 11.2 系统设置默认值

| 分组 | 键 | 默认值 | 说明 |
|------|-----|-------|------|
| basic | site_name | 星见小说 | 站点名称 |
| basic | site_logo | /uploads/logo.png | 站点 Logo |
| basic | site_description | 网络小说阅读平台 | 描述 |
| basic | icp_no | - | ICP 备案号 |
| basic | service_phone | - | 客服电话 |
| business | free_chapter_count | 5 | 默认免费章节数 |
| business | comment_audit | 1 | 评论先审后发 |
| business | register_open | 1 | 是否开放注册 |
| payment | wx_pay_enabled | 0 | 微信支付是否启用 |

### 11.3 VIP 套餐种子数据

| 套餐名 | code | 时长(天) | 价格 | 原价 |
|--------|------|----------|------|------|
| 月度会员 | monthly | 30 | 18.00 | 28.00 |
| 季度会员 | quarterly | 90 | 45.00 | 84.00 |
| 年度会员 | yearly | 365 | 168.00 | 336.00 |
| 永久会员 | permanent | -1 | 288.00 | 588.00 |

### 11.4 小说分类种子数据

玄幻 / 奇幻 / 武侠 / 仙侠 / 都市 / 历史 / 游戏 / 科幻

### 11.5 标签种子数据（is_hot=1）

热血 / 爽文 / 重生 / 系统流 / 修仙 / 都市异能 / 末日 / 群像

### 11.6 错误码模块划分

| 模块 | 范围 |
|------|------|
| 认证 | 401xx |
| 用户 | 402xx |
| 小说 | 403xx |
| 章节 | 404xx |
| 订单 | 405xx |
| 评论 | 406xx |
| 文件 | 407xx |
| 系统 | 5xxxx |

---

> **本文档为整合版 PRD，覆盖小程序 + 后台 + 后端 + 数据库的完整需求。**
> 修改本文件须经评审；与 [REQUIREMENTS.md](REQUIREMENTS.md)、[ADMIN_REQUIREMENTS.md](ADMIN_REQUIREMENTS.md) 内容冲突时，以本文件为准。
