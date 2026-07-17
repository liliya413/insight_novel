# 星见小说 - 后台管理系统需求文档

> 版本: v1.0
> 更新日期: 2026-06-18
> 状态: 后台管理系统

---

## 1. 项目概述

### 1.1 项目简介

星见小说后台管理系统是用于运营管理网络小说阅读平台的 Web 应用,提供数据概览、内容管理、用户管理、订单管理、评论审核、轮播图配置和系统设置等核心功能。

### 1.2 技术栈

| 层级 | 技术选型 |
|------|----------|
| 前端框架 | Vue3 + TypeScript |
| UI组件库 | Ant Design Vue 4.x |
| 状态管理 | Pinia |
| 样式方案 | Sass (SCSS) |
| 构建工具 | Vite |
| HTTP客户端 | Axios |
| 路由 | Vue Router (Hash 模式) |
| 后端框架 | Express.js |
| 运行环境 | Node.js |
| 数据库 | MySQL |
| 目标平台 | Web 浏览器 |

### 1.3 项目目标

- 提供完整的后台运营管理能力
- 支持多角色权限控制(超级管理员/普通管理员)
- 提供数据可视化和统计分析
- 代码规范、可维护、可扩展

### 1.4 与小程序共用后端

后台管理系统与微信小程序共用同一套后端服务 (`server/`),通过路由前缀 `/api/admin` 区分后台管理接口,所有后台管理接口需要管理员权限校验。

---

## 2. 用户角色定义

| 角色 | 说明 | 核心权限 |
|------|------|----------|
| 超级管理员 | 系统最高权限 | 全部功能 + 管理员管理 |
| 普通管理员 | 运营人员 | 除管理员管理外的全部功能 |

---

## 3. 页面模块清单 (后台管理系统 - 9页)

### 3.1 侧边栏菜单结构

| 一级菜单 | 二级菜单 | 路由 | 图标 |
|---------|---------|------|------|
| 数据概览 | - | `#/dashboard` | DashboardOutlined |
| 小说管理 | 小说管理 | `#/book/list` | BookOutlined |
| | 章节管理 | `#/chapter/list` | FileTextOutlined |
| 用户管理 | - | `#/user/list` | UserOutlined |
| 订单管理 | - | `#/order/list` | ShoppingOutlined |
| 评论管理 | - | `#/comment/list` | MessageOutlined |
| 轮播图管理 | - | `#/banner/list` | PictureOutlined |
| 系统设置 | - | `#/settings` | SettingOutlined |

### 3.2 页面详细设计

#### 3.2.1 数据概览 (`#/dashboard`)

**页面布局:**
- 顶部统计卡片 (4个): 总用户数 / 总作品数 / 总收入(万元) / 总评论数,每个带趋势百分比
- 中部左侧: 阅读趋势折线图 (X轴日期, Y轴阅读量)
- 中部右侧: 作品分类占比饼图
- 底部左侧: 热门小说 TOP5 列表 (排名+书名+热度)
- 底部右侧: 最新注册用户列表 (头像+昵称+注册时间)

**数据统计接口需求:**
- 总用户数/总作品数/总收入/总评论数
- 近30天阅读趋势数据 (按日聚合)
- 作品分类占比 (按分类 group by)
- 热门小说 TOP5 (按热度排序)
- 最新用户 TOP5 (按注册时间倒序)

#### 3.2.2 小说管理/列表 (`#/book/list`)

**页面布局:**
- 顶部搜索栏: 书名搜索 / 作者搜索 / 分类下拉筛选 / 状态下拉筛选
- 操作按钮: 搜索 / 重置
- 数据表格列:
  - 封面 (缩略图)
  - 书名
  - 作者
  - 分类
  - 字数
  - 状态 (连载中/已完结)
  - 更新时间
  - 操作 (编辑/推荐/删除)
- 分页: 显示总条数 + 分页器

#### 3.2.3 小说管理/新增编辑 (`#/book/edit/:id?`)

**表单字段:**
- 小说封面: 图片上传 (支持裁剪)
- 书名: 文本输入,必填
- 分类: 下拉选择,必填
- 作者: 输入搜索,必填
- 标签: 多选标签,选填
- 简介: 多行文本,选填
- 连载状态: 单选 (连载中/已完结)
- 底部按钮: 取消 / 保存

#### 3.2.4 章节管理/列表 (`#/chapter/list`)

**页面布局:**
- 顶部筛选: 所属小说下拉 / 章节名搜索
- 数据表格列:
  - 所属小说名
  - 章节名
  - 字数
  - 更新时间
  - 操作 (编辑/删除)
- 分页

#### 3.2.5 用户管理/列表 (`#/user/list`)

**页面布局:**
- 顶部统计: 总用户数 / VIP用户数 / 今日新增
- 搜索栏: 用户名搜索 / 手机号搜索
- 数据表格列:
  - 头像
  - 用户名
  - 手机号 (脱敏显示)
  - 累计消费金额 (元)
  - 当前VIP状态
  - 注册时间
  - 最后登录时间
  - 操作 (禁用/启用/删除)
- 分页

#### 3.2.6 订单管理/列表 (`#/order/list`)

**页面布局:**
- 顶部筛选: 订单号搜索 / 用户搜索 / 订单状态下拉
- 数据表格列:
  - 订单号
  - 用户
  - 类型 (月度/季度/年度/永久VIP)
  - 金额 (元)
  - 状态 (待支付/已支付/已退款)
  - 支付时间
  - 操作 (详情/退款)
- 分页

#### 3.2.7 评论管理/列表 (`#/comment/list`)

**页面布局:**
- 顶部筛选: 小说名搜索 / 评论状态下拉 (待审核/已通过/已拒绝)
- 数据表格列:
  - 评论内容
  - 关联小说
  - 评论用户
  - 评论时间
  - 状态 (待审核/已通过/已拒绝)
  - 操作 (通过/拒绝/删除)
- 分页

#### 3.2.8 轮播图管理/列表 (`#/banner/list`)

**页面布局:**
- 顶部操作: 新增轮播图按钮
- 数据表格列:
  - 封面图 (缩略图)
  - 标题
  - 排序 (可编辑)
  - 状态 (启用/禁用, 开关切换)
  - 操作 (编辑/删除)
- 新增/编辑弹窗:
  - 封面图上传
  - 标题
  - 关联小说 (输入搜索选择)
  - 排序
  - 状态开关

#### 3.2.9 系统设置 (`#/settings`)

**页面布局 - 表单:**
- 基本信息设置:
  - 站点名称
  - 站点 Logo
  - 站点描述/公告
  - ICP 备案号
- 底部按钮: 保存

---

## 4. API接口设计

### 4.1 基础规范

**请求格式:**
- Content-Type: application/json
- 认证方式: Bearer Token (JWT)
- 公共请求头: `Authorization: Bearer <token>`

**响应格式:**
```json
{
  "code": 200,
  "message": "success",
  "data": {}
}
```

**分页响应:**
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "list": [],
    "pagination": {
      "current": 1,
      "pageSize": 20,
      "total": 100
    }
  }
}
```

### 4.2 管理员认证 `/api/admin/auth`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| POST | `/api/admin/auth/login` | 管理员账号密码登录 | 游客 |
| POST | `/api/admin/auth/logout` | 管理员登出 | 登录 |
| GET | `/api/admin/auth/info` | 获取当前管理员信息 | 登录 |

### 4.3 数据统计 `/api/admin/dashboard`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/dashboard/stats` | 总览统计数据 | 管理员 |
| GET | `/api/admin/dashboard/trend` | 阅读趋势 (支持日期范围参数) | 管理员 |
| GET | `/api/admin/dashboard/category-stats` | 分类占比统计 | 管理员 |
| GET | `/api/admin/dashboard/hot-books` | 热门小说 TOP5 | 管理员 |
| GET | `/api/admin/dashboard/latest-users` | 最新用户 | 管理员 |

### 4.4 小说管理 `/api/admin/books`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/books` | 小说列表 (搜索/筛选/分页) | 管理员 |
| GET | `/api/admin/books/:id` | 小说详情 | 管理员 |
| POST | `/api/admin/books` | 创建小说 | 管理员 |
| PUT | `/api/admin/books/:id` | 更新小说 | 管理员 |
| DELETE | `/api/admin/books/:id` | 删除小说 | 管理员 |
| PUT | `/api/admin/books/:id/status` | 更新小说状态 | 管理员 |
| PUT | `/api/admin/books/:id/recommend` | 推荐/取消推荐 | 管理员 |

### 4.5 章节管理 `/api/admin/chapters`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/chapters` | 章节列表 (按小说筛选/分页) | 管理员 |
| GET | `/api/admin/chapters/:id` | 章节详情 | 管理员 |
| PUT | `/api/admin/chapters/:id` | 更新章节 | 管理员 |
| DELETE | `/api/admin/chapters/:id` | 删除章节 | 管理员 |

### 4.6 用户管理 `/api/admin/users`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/users` | 用户列表 (搜索/分页) | 管理员 |
| GET | `/api/admin/users/:id` | 用户详情 | 管理员 |
| PUT | `/api/admin/users/:id/status` | 启用/禁用用户 | 管理员 |
| PUT | `/api/admin/users/:id/role` | 分配角色 | 管理员 |

### 4.7 订单管理 `/api/admin/orders`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/orders` | 订单列表 (搜索/筛选/分页) | 管理员 |
| GET | `/api/admin/orders/:id` | 订单详情 | 管理员 |
| PUT | `/api/admin/orders/:id/refund` | 退款操作 | 管理员 |

### 4.8 评论管理 `/api/admin/comments`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/comments` | 评论列表 (搜索/筛选/分页) | 管理员 |
| PUT | `/api/admin/comments/:id/audit` | 审核评论 (通过/拒绝) | 管理员 |
| DELETE | `/api/admin/comments/:id` | 删除评论 | 管理员 |

### 4.9 轮播图管理 `/api/admin/banners`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/banners` | 轮播图列表 | 管理员 |
| POST | `/api/admin/banners` | 新增轮播图 | 管理员 |
| PUT | `/api/admin/banners/:id` | 更新轮播图 | 管理员 |
| DELETE | `/api/admin/banners/:id` | 删除轮播图 | 管理员 |
| PUT | `/api/admin/banners/:id/status` | 切换轮播图状态 | 管理员 |
| PUT | `/api/admin/banners/:id/sort` | 更新排序 | 管理员 |

### 4.10 系统设置 `/api/admin/settings`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/settings` | 获取系统设置 | 管理员 |
| PUT | `/api/admin/settings` | 更新系统设置 | 管理员 |

---

## 5. 数据库设计

### 5.1 ER关系概览

```mermaid
erDiagram
    admins ||--o{ vip_orders : "管理"
    users ||--o{ vip_orders : "购买"
    users ||--o{ comments : "评论"
    users ||--o{ books : "创作"
    books ||--o{ chapters : "包含"
    books ||--o{ comments : "被评论"
    categories ||--o{ books : "归类"
```

### 5.2 数据表结构

#### admins 管理员表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 管理员ID |
| username | VARCHAR(50) UNIQUE | 用户名 |
| password | VARCHAR(255) | 密码 (bcrypt) |
| nickname | VARCHAR(50) | 昵称 |
| avatar | VARCHAR(500) | 头像 |
| status | TINYINT DEFAULT 1 (0禁用/1正常) | 状态 |
| last_login_at | DATETIME | 最后登录时间 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_at | DATETIME ON UPDATE CURRENT_TIMESTAMP | 更新时间 |

#### system_settings 系统设置表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | ID |
| key | VARCHAR(100) UNIQUE | 设置键 |
| value | TEXT | 设置值 |
| description | VARCHAR(255) | 描述 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_at | DATETIME ON UPDATE CURRENT_TIMESTAMP | 更新时间 |

---

## 6. 前端工程规范

### 6.1 项目结构

```
admin/
├── src/
│   ├── api/                 # API封装
│   │   ├── request.ts      # Axios封装
│   │   ├── auth.ts         # 认证相关
│   │   ├── dashboard.ts    # 数据统计
│   │   ├── book.ts         # 小说管理
│   │   ├── chapter.ts      # 章节管理
│   │   ├── user.ts         # 用户管理
│   │   ├── order.ts        # 订单管理
│   │   ├── comment.ts      # 评论管理
│   │   ├── banner.ts       # 轮播图管理
│   │   └── settings.ts     # 系统设置
│   ├── assets/              # 静态资源
│   │   ├── images/         # 通用图片（背景图 / 占位图 / 插画等）
│   │   └── logo/           # 系统 Logo（侧边栏 / 登录页 / favicon 源文件）
│   ├── components/          # 公共组件
│   ├── layouts/             # 布局组件
│   │   └── AdminLayout.vue # 管理后台布局
│   ├── router/              # 路由配置
│   │   └── index.ts
│   ├── store/               # Pinia状态管理
│   │   ├── index.ts
│   │   ├── user.ts         # 用户状态
│   │   └── app.ts          # 应用状态
│   ├── styles/              # 全局样式
│   │   └── variables.scss
│   ├── utils/               # 工具函数
│   │   ├── auth.ts         # Token管理
│   │   └── format.ts       # 格式化工具
│   ├── views/               # 页面组件
│   │   ├── login/          # 登录页
│   │   │   └── index.vue
│   │   ├── dashboard/      # 数据概览
│   │   │   └── index.vue
│   │   ├── book/           # 小说管理
│   │   │   ├── list.vue
│   │   │   └── edit.vue
│   │   ├── chapter/        # 章节管理
│   │   │   └── list.vue
│   │   ├── user/           # 用户管理
│   │   │   └── list.vue
│   │   ├── order/          # 订单管理
│   │   │   └── list.vue
│   │   ├── comment/        # 评论管理
│   │   │   └── list.vue
│   │   ├── banner/         # 轮播图管理
│   │   │   └── list.vue
│   │   └── settings/       # 系统设置
│   │       └── index.vue
│   ├── App.vue
│   └── main.ts
├── index.html
├── vite.config.ts
├── tsconfig.json
├── package.json
└── .env.development
```

### 6.2 状态管理规范

**Store拆分原则:**
- 按业务域拆分,每个Store负责单一领域
- Store之间通过引用其他Store获取关联数据
- 使用Pinia组合式API风格

```typescript
// store/user.ts 示例
import { defineStore } from 'pinia'

export const useUserStore = defineStore('user', () => {
  const token = ref<string>(localStorage.getItem('admin_token') || '')
  const userInfo = ref<UserInfo | null>(null)

  const isLoggedIn = computed(() => !!token.value)

  async function login(username: string, password: string) {
    const res = await api.auth.login({ username, password })
    token.value = res.data.token
    localStorage.setItem('admin_token', res.data.token)
  }

  function logout() {
    token.value = ''
    userInfo.value = null
    localStorage.removeItem('admin_token')
    router.push('/login')
  }

  return { token, userInfo, isLoggedIn, login, logout }
})
```

### 6.3 API层规范

**Axios封装要求:**
- 统一的请求/响应拦截器
- Token自动附加(Authorization header)
- 401自动跳转登录页
- 统一错误提示(message.error)
- 加载状态管理

```typescript
// api/request.ts 示例结构
import axios from 'axios'
import { message } from 'ant-design-vue'
import router from '@/router'

const request = axios.create({
  baseURL: '/api',
  timeout: 10000,
})

request.interceptors.request.use(config => {
  const token = localStorage.getItem('admin_token')
  if (token) {
    config.headers.Authorization = `Bearer ${token}`
  }
  return config
})

request.interceptors.response.use(
  response => {
    const { code, message: msg, data } = response.data
    if (code === 200) {
      return data
    }
    message.error(msg)
    return Promise.reject(new Error(msg))
  },
  error => {
    if (error.response?.status === 401) {
      router.push('/login')
    }
    message.error(error.message || '网络异常')
    return Promise.reject(error)
  }
)

export default request
```

### 6.4 路由规范

**路由配置:**
- 使用 Hash 模式 (`createWebHashHistory`)
- 登录页不使用后台布局
- 后台页面使用 AdminLayout 包裹
- 路由守卫检查登录状态

```typescript
// router/index.ts 示例结构
import { createRouter, createWebHashHistory } from 'vue-router'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/login/index.vue'),
    meta: { title: '登录', requiresAuth: false }
  },
  {
    path: '/',
    component: () => import('@/layouts/AdminLayout.vue'),
    redirect: '/dashboard',
    meta: { requiresAuth: true },
    children: [
      {
        path: 'dashboard',
        name: 'Dashboard',
        component: () => import('@/views/dashboard/index.vue'),
        meta: { title: '数据概览' }
      },
      // ... 其他路由
    ]
  }
]

const router = createRouter({
  history: createWebHashHistory(),
  routes,
})

router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('admin_token')
  if (to.meta.requiresAuth !== false && !token) {
    next('/login')
  } else {
    next()
  }
})

export default router
```

### 6.5 样式规范

**SCSS变量体系:**
```scss
// styles/variables.scss
$color-primary: #1890ff;
$color-success: #52c41a;
$color-warning: #faad14;
$color-error: #f5222d;
$color-text: #333333;
$color-text-secondary: #666666;
$color-text-disabled: #999999;
$color-bg: #f5f5f5;
$color-bg-white: #ffffff;
$color-border: #e8e8e8;

$font-size-base: 14px;
$font-size-sm: 12px;
$font-size-lg: 16px;

$spacing-xs: 8px;
$spacing-sm: 16px;
$spacing-base: 24px;
$spacing-lg: 32px;

$border-radius-base: 4px;
$border-radius-lg: 8px;

$sidebar-width: 256px;
$sidebar-collapsed-width: 80px;
$header-height: 64px;

// 响应式断点（与 Ant Design Vue Grid 对齐）
$screen-xs: 480px;   // 超小屏：手机竖屏
$screen-sm: 576px;   // 小屏：手机横屏
$screen-md: 768px;   // 中屏：平板竖屏
$screen-lg: 992px;   // 大屏：平板横屏 / 小笔记本
$screen-xl: 1200px;  // 超大屏：桌面
$screen-xxl: 1600px; // 超超大屏：宽屏
```

**响应式断点使用规则:**
1. 媒体查询统一通过 SCSS mixin 调用，禁止页面内硬编码 `@media (max-width: 768px)`
2. 移动优先（mobile-first）：默认样式按移动端编写，向上覆盖
3. 容器宽度：`< $screen-md` 使用 100% 宽度，`>= $screen-xl` 限制最大宽度并居中

---

### 6.6 后台自适应规范（Responsive Layout）

**目标：** 后台管理系统需在桌面（≥1200px）、平板（768px–1199px）、移动端（<768px）三档屏幕下保持可用，重点保障核心运营操作不在小屏失效。

**6.6.1 整体布局自适应**

| 屏幕宽度 | 侧边栏 | 顶栏 | 内容区 |
|---------|-------|------|-------|
| ≥ 1200px（桌面） | 展开（256px），可手动折叠至 80px | 完整：Logo + 折叠按钮 + 面包屑 + 用户信息 | 左右内边距 24px |
| 768px–1199px（平板） | 默认折叠至 80px，仅显示图标 | 隐藏面包屑，保留用户信息 | 左右内边距 16px |
| < 768px（移动端） | 默认隐藏，点击顶栏菜单按钮以 `Drawer` 抽屉形式展开 | Logo + 抽屉按钮 + 用户头像下拉 | 左右内边距 12px，卡片纵向堆叠 |

**6.6.2 通用组件自适应行为**

1. **PageContainer**：`< $screen-md` 时标题与操作按钮纵向堆叠，按钮区改为 100% 宽度。
2. **SearchForm**：使用 `a-row :gutter` + `a-col :xs="24" :sm="12" :md="8" :lg="6"`，小屏下每行 1–2 项，搜索/重置按钮固定底部。
3. **表格（a-table）**：
   - `< $screen-lg` 必须开启横向滚动 `:scroll="{ x: 'max-content' }"`
   - `< $screen-md` 隐藏次要列（次要列通过 `responsive: ['md']` 配置），关键操作收敛到"更多"下拉
   - 分页组件在小屏切换为 `simple` 模式
4. **TableActions**：`< $screen-md` 折叠为下拉菜单，仅暴露主操作按钮。
5. **弹窗/抽屉（Modal / Drawer）**：
   - 桌面：宽度 600–800px Modal
   - 平板及以下：改用全屏 `Drawer`（`placement="right"` `width="100%"`）
6. **图表（vue-echarts）**：容器 `width: 100%`，监听 `resize` 事件触发 `chart.resize()`；小屏下隐藏次要图例，必要时纵向堆叠多图。
7. **富文本编辑器（wangeditor）**：`< $screen-md` 工具栏自动收起为分组下拉。
8. **图片上传（ImageUpload）**：上传卡片大小按断点缩放（桌面 104×104 / 平板 88×88 / 移动 72×72）。

**6.6.3 实现要点**

1. 在 [admin/src/store/app.ts](admin/src/store/app.ts) 中维护 `device: 'desktop' | 'tablet' | 'mobile'` 状态，由 [admin/src/layouts/AdminLayout.vue](admin/src/layouts/AdminLayout.vue) 监听 `window.resize`（debounce 200ms）后写入。
2. 路由切换后若为 `mobile`，自动收起侧边栏抽屉，避免遮挡内容。
3. 视口设置：[admin/index.html](admin/index.html) 的 `viewport` meta 必须为 `width=device-width, initial-scale=1.0, maximum-scale=1.0`。
4. 禁止使用 `min-width: 1280px` 等强制最小宽度导致小屏出现横向滚动条。
5. 所有自定义组件需在桌面/平板/移动三档断点下完成视觉与交互验收。

---

## 7. 开发环境

### 7.1 环境要求

| 工具 | 版本要求 | 说明 |
|------|----------|------|
| Node.js | >= 18.x | 运行环境 |
| npm / pnpm | >= 8.x | 包管理器 |
| MySQL | >= 8.0 | 数据库 |
| Git | >= 2.x | 版本控制 |

### 7.2 本地启动步骤

**1. 后端启动**

```bash
cd server
npm install
npm run dev
# 服务运行在 http://localhost:3060
```

**2. 后台管理前端启动**

```bash
cd admin
npm install
npm run dev
# 前端运行在 http://localhost:5173
# 自动代理 /api 到 http://localhost:3060
```

### 7.3 环境变量配置

**后台管理前端 `.env.development`:**

```env
VITE_API_BASE_URL=/api
VITE_APP_TITLE=星见小说后台管理系统
```

### 7.4 常用命令

```bash
# 后台管理前端
cd admin
npm install              # 安装依赖
npm run dev              # 启动开发服务器
npm run build            # 构建生产版本

# 后端
cd server
npm run dev              # 启动开发服务器
npm run build            # 构建TypeScript
```

---

## 8. 开发阶段规划

### Phase 1 - 基础框架 (第1周)
- [ ] 后台管理前端项目初始化
- [ ] Ant Design Vue 集成
- [ ] 路由配置 (Hash模式)
- [ ] 后台布局组件 (侧边栏+顶栏+内容区)
- [ ] Axios 封装
- [ ] Pinia 状态管理
- [ ] 管理员登录页面

### Phase 2 - 数据概览 (第2周)
- [ ] 仪表盘统计卡片
- [ ] 阅读趋势折线图 (ECharts)
- [ ] 作品分类占比饼图 (ECharts)
- [ ] 热门小说 TOP5 列表
- [ ] 最新用户列表

### Phase 3 - 内容管理 (第3周)
- [ ] 小说管理列表 (搜索/筛选/分页)
- [ ] 小说新增/编辑表单
- [ ] 章节管理列表

### Phase 4 - 用户与订单 (第4周)
- [ ] 用户管理列表 (搜索/分页)
- [ ] 用户状态管理 (启用/禁用)
- [ ] 订单管理列表 (搜索/筛选/分页)
- [ ] 退款操作

### Phase 5 - 审核与配置 (第5周)
- [ ] 评论管理列表 (审核/删除)
- [ ] 轮播图管理 (CRUD/排序/状态)
- [ ] 系统设置

### Phase 6 - 后端API完善 (第6周)
- [ ] 管理员认证接口
- [ ] 数据统计接口
- [ ] 各模块 CRUD 接口
- [ ] 接口联调测试

---

## 9. 附录

### 9.1 默认管理员账号

| 用户名 | 密码 | 说明 |
|--------|------|------|
| admin | 123456 | 超级管理员,首次登录后必须修改密码 |

### 9.2 系统设置默认值

| 设置项 | 默认值 |
|--------|--------|
| 站点名称 | 星见小说 |
| 站点描述 | 网络小说阅读平台 |
| ICP备案号 | - |