# 星见小说 - 产品需求文档

> 版本: v2.0
> 更新日期: 2026-06-18
> 状态: 微信小程序版本

---

## 1. 项目概述

### 1.1 项目简介

星见小说是一个综合性的网络小说阅读平台,提供小说浏览、阅读、收藏、排行等核心功能,同时支持作者创作和后台运营管理。

### 1.2 技术栈

| 层级 | 技术选型 |
|------|----------|
| 前端框架 | UniApp (Vue3语法) |
| UI组件库 | uView UI |
| 状态管理 | Pinia |
| 样式方案 | Sass (SCSS) + rpx |
| 构建工具 | HBuilderX / Vite |
| HTTP客户端 | uni.request (封装) |
| 后端框架 | Express.js |
| 运行环境 | Node.js |
| 数据库 | MySQL |
| 目标平台 | 微信小程序 |
| 支付方式 | 模拟支付(预留wx.requestPayment) |

### 1.3 项目目标

- 实现完整的网络小说阅读体验
- 支持多角色用户体系(读者/作者/管理员)
- 提供后台运营管理能力
- 代码规范、可维护、可扩展

---

## 2. 用户角色定义

| 角色 | 说明 | 核心权限 |
|------|------|----------|
| 游客 | 未登录用户 | 浏览首页、分类、排行榜、搜索、书籍详情 |
| 读者 | 普通注册用户 | 阅读、收藏、书架、评论、VIP购买、消息 |
| 作者 | 内容创作者 | 作品管理、数据统计、作者主页展示 |
| 管理员 | 后台运营人员 | 全部管理功能(小说/用户/评论/订单/仪表盘) |

---

## 3. 页面模块清单 (微信小程序 - 21页)

### 3.1 TabBar 页面 (5个)

| 序号 | 页面 | 路由 | 说明 |
|------|------|------|------|
| 01 | 首页 | `/pages/home/index` | 主入口,轮播/分类/推荐/排行/阅读记录 |
| 02 | 分类 | `/pages/category/index` | 全部分类 + 小说列表筛选 |
| 07 | 书架 | `/pages/bookshelf/index` | 我的书架/收藏管理 |
| 11 | 消息 | `/pages/message/index` | 系统通知/互动消息 |
| 09 | 我的 | `/pages/user/index` | 个人中心入口 |

### 3.2 普通页面 (16个)

| 序号 | 页面 | 路由 | 说明 |
|------|------|------|------|
| 02.5 | 登录页 | `/pages/login/index` | 微信快捷登录 + 手机号登录 |
| 03 | 排行榜 | `/pages/rank/index` | 男频榜/女频榜/完本榜/新书榜 |
| 04 | 搜索 | `/pages/search/index` | 搜索历史/热门搜索/搜索结果 |
| 05 | 书籍详情 | `/pages/book/detail` | 封面/评分/简介/章节目录/推荐 |
| 06 | 阅读器 | `/pages/reader/index` | 章节内容/翻页/字体设置 |
| 08 | 作者主页 | `/pages/author/index` | 作者信息/作品列表/数据统计 |
| 10 | 会员中心 | `/pages/vip/index` | VIP套餐展示 |
| 12 | 阅读记录 | `/pages/history/index` | 最近阅读列表 |
| 13 | 我的收藏 | `/pages/favorite/index` | 收藏小说列表 |
| 14 | 设置 | `/pages/settings/index` | 夜间模式/字体/存储/隐私 |
| 15 | 个人资料 | `/pages/profile/index` | 头像/昵称/简介编辑 |
| 16 | 书单推荐 | `/pages/booklist/index` | 精选书单展示 |
| 17 | 热门标签 | `/pages/hottag/index` | 标签云浏览 |
| 18 | 新书速递 | `/pages/newbook/index` | 最新上架小说列表 |
| 19 | 分类筛选 | `/pages/filter/index` | 作品分类/字数/进度筛选 |
| 20 | 支付页面 | `/pages/payment/index` | 订单确认/模拟支付 |

### 3.3 页面详细设计

#### 3.3.1 首页 (`/pages/home/index`) - TabBar

**页面布局:**
- 顶部搜索栏: 搜索框(跳转搜索页)
- Banner轮播: 本周推荐小说(封面大图+标题+简介+作者)
- 分类入口: 玄幻/奇幻/武侠/仙侠/都市/历史/游戏/科幻图标网格
- 热门推荐: Tab切换(推荐榜/收藏榜/完本榜/新书榜)
- 日榜排行: Top5热度小说列表(排名+封面+标题+热度)
- 书单推荐: 精选书单横滑卡片
- 阅读记录: 最近阅读的3本小说及进度

**数据需求:**
```
Banner: id, bookId, title, summary, coverImage, author, category, wordCount, status
分类: id, name, icon, bookCount
推荐小说: id, title, coverImage, author, category, wordCount, status, hotValue
日榜: id, rank, title, coverImage, category, hotValue
阅读记录: id, bookId, title, coverImage, lastChapter, progress, lastReadTime
```

#### 3.3.1.1 登录页 (`/pages/login/index`)

**页面布局:**
- 顶部Logo + 应用名称(星见小说)
- 微信快捷登录按钮(一键唤起wx.login)
- 手机号登录入口: 手机号输入框 + 验证码输入框 + 获取验证码按钮
- 底部隐私协议勾选 + 链接
- 游客模式入口(跳过,浏览首页)

**交互逻辑:**
- 微信登录: 调用 `wx.login()` 获取 code -> 后端换 token,自动创建/登录用户
- 手机号登录: 先发送验证码 -> 输入验证码 -> 后端验证并返回 token
- 登录成功后 `uni.switchTab` 跳转首页
- Token 存入 `uni.setStorageSync('token')`

#### 3.3.2 分类页 (`/pages/category/index`) - TabBar

**页面布局:**
- 顶部分类Tab: 全部分类
- 左侧分类列表: 玄幻/奇幻/武侠/仙侠/都市/历史/游戏/科幻
- 右侧小说列表: 卡片式展示(封面+标题+作者+字数)
- 下拉刷新 + 触底加载

#### 3.3.3 排行榜页 (`/pages/rank/index`)

**页面布局:**
- 顶部Tab: 男频榜 / 女频榜 / 完本榜 / 新书榜
- 排行列表: 排名数字 + 封面 + 标题 + 作者 + 分类 + 热度值
- 支持下拉刷新

#### 3.3.4 搜索页 (`/pages/search/index`)

**页面布局:**
- 搜索输入框(自动聚焦)
- 搜索历史: 标签列表(可清除)
- 热门搜索: 标签云(带热度颜色)
- 搜索结果: 小说卡片列表(封面+标题+作者+字数)

**交互逻辑:**
- debounce 300ms 实时搜索
- 点击标签/历史自动填充
- 支持按书名/作者搜索

#### 3.3.5 书籍详情页 (`/pages/book/detail`)

**页面布局:**
- 顶部封面大图(渐变遮罩)
- 书名、评分(9.6)、作者(可点击)
- 分类标签、字数、状态
- 简介展开/收起
- 操作按钮: 加入书架 / 立即阅读
- 章节目录: 展开/收起列表
- 相关推荐: 横滑卡片

**数据需求:**
```
详情: id, title, coverImage, rating, author, authorId, category, wordCount, status, description, chapterCount
章节目录: id, bookId, title, wordCount, isFree, publishTime
相关推荐: id, title, coverImage, category, rating
```

#### 3.3.6 阅读器页 (`/pages/reader/index`)

**页面布局:**
- 顶部工具栏: 返回 + 书名 + 章节标题 + 设置 + 目录
- 阅读内容区: 章节标题 + 正文(rpx排版)
- 底部翻页: 上一章 / 目录 / 下一章

**阅读设置(底部弹窗):**
- 字体大小: 小 / 中 / 大 / 特大
- 行间距: 紧凑 / 适中 / 宽松
- 主题背景: 白色 / 米黄 / 淡绿 / 灰色 / 夜间模式

#### 3.3.7 书架页 (`/pages/bookshelf/index`) - TabBar

**页面布局:**
- 顶部Tab: 书架 / 收藏
- 书架列表: 小说卡片(封面+标题+最新章节+阅读进度)
- 空状态: 引导用户去发现好书
- 支持下拉刷新

#### 3.3.8 作者主页 (`/pages/author/index`)

**页面布局:**
- 作者头像 + 笔名 + 简介
- 数据统计: 12作品 / 1090万字 / 69万粉丝
- 作品列表: 小说卡片(封面+标题+分类+字数)

#### 3.3.9 用户中心 (`/pages/user/index`) - TabBar

**页面布局:**
- 用户信息卡: 头像 + 昵称 + ID
- 数据统计: 28收藏 / 12书签 / 128阅读 / 56评论
- 功能菜单列表(u-cell):
  - 阅读记录
  - 书架管理
  - 我的收藏
  - 会员中心
  - 消息中心
  - 设置

#### 3.3.10 VIP会员中心 (`/pages/vip/index`)

**页面布局:**
- 当前会员状态(如有)
- 会员套餐卡片:
  - 月度会员: ¥18 / 季度会员: ¥45
  - 年度会员: ¥168 / 永久会员: ¥288
- 每个套餐包含权益说明
- 立即开通按钮 -> 支付页面

#### 3.3.11 消息中心 (`/pages/message/index`) - TabBar

**页面布局:**
- 消息列表: 图标 + 标题 + 摘要 + 时间
- 消息类型: 系统通知 / 互动消息 / 订阅更新

#### 3.3.12-3.3.20 其他页面

- **阅读记录**: 最近阅读列表(封面+标题+章节+时间)
- **我的收藏**: 收藏小说列表(封面+标题+分类)
- **设置**: 夜间模式开关/字体设置/存储管理/隐私设置/关于我们
- **个人资料**: 头像/昵称/性别/简介编辑
- **书单推荐**: 精选书单网格(封面+标题+数量)
- **热门标签**: 标签云(玄幻/都市/言情等)
- **新书速递**: 最新上架小说列表
- **分类筛选**: 作品分类/字数范围/连载状态筛选
- **支付页面**: 订单确认/金额/支付方式/确认支付

### 3.4 微信小程序特性

| 特性 | 实现方式 |
|------|----------|
| 分享 | `onShareAppMessage()` 分享给朋友/群 |
| 分享到朋友圈 | `onShareTimeline()` |
| 下拉刷新 | `onPullDownRefresh()` + `enablePullDownRefresh` |
| 触底加载 | `onReachBottom()` |
| 登录 | `wx.login()` 获取code -> 后端换取token |
| 支付 | `wx.requestPayment()` (预留) |
| 收藏 | 通过书架功能收藏(服务端书架表) |
| 扫码 | `wx.scanCode()` |
| 定位 | `wx.getLocation()` (可选) |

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

**错误响应:**
```json
{
  "code": 400,
  "message": "参数错误",
  "data": null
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

### 4.2 认证模块 `/api/auth`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| POST | `/api/auth/wx-login` | 微信小程序登录(wx.login code换token) | 游客 |
| POST | `/api/auth/phone-login` | 手机号+验证码登录 | 游客 |
| POST | `/api/auth/logout` | 用户登出 | 登录 |
| POST | `/api/auth/refresh` | 刷新Token | 登录 |
| POST | `/api/auth/sms` | 发送验证码(手机号登录用) | 游客 |

### 4.3 用户模块 `/api/user`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/user/profile` | 获取个人信息 | 登录 |
| PUT | `/api/user/profile` | 更新个人信息 | 登录 |
| PUT | `/api/user/avatar` | 更新头像 | 登录 |
| PUT | `/api/user/password` | 修改密码 | 登录 |

### 4.4 小说模块 `/api/book`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/book/list` | 小说列表(分类/排序/分页) | 游客 |
| GET | `/api/book/:id` | 小说详情 | 游客 |
| GET | `/api/book/:id/chapters` | 章节列表 | 游客 |
| GET | `/api/book/:id/chapters/:chapterId` | 章节内容 | 登录 |
| POST | `/api/book` | 创建小说 | 作者 |
| PUT | `/api/book/:id` | 更新小说 | 作者 |
| DELETE | `/api/book/:id` | 删除小说 | 作者 |
| GET | `/api/book/recommend` | 推荐列表 | 游客 |
| GET | `/api/book/rank` | 排行榜(类型/分页) | 游客 |
| GET | `/api/book/home` | 首页数据(Banner+分类+推荐+排行) | 游客 |

### 4.5 章节模块 `/api/chapter`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| POST | `/api/chapter` | 创建章节 | 作者 |
| PUT | `/api/chapter/:id` | 更新章节 | 作者 |
| DELETE | `/api/chapter/:id` | 删除章节 | 作者 |

### 4.6 分类模块 `/api/category`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/category/list` | 分类列表 | 游客 |
| POST | `/api/category` | 创建分类 | 管理员 |
| PUT | `/api/category/:id` | 更新分类 | 管理员 |
| DELETE | `/api/category/:id` | 删除分类 | 管理员 |

### 4.7 评论模块 `/api/comment`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/comment/book/:bookId` | 小说评论列表 | 游客 |
| POST | `/api/comment` | 发表评论 | 登录 |
| DELETE | `/api/comment/:id` | 删除评论 | 登录 |
| PUT | `/api/comment/:id/like` | 点赞评论 | 登录 |

### 4.8 书架模块 `/api/bookshelf`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/bookshelf` | 书架列表 | 登录 |
| POST | `/api/bookshelf` | 加入书架 | 登录 |
| DELETE | `/api/bookshelf/:bookId` | 移出书架 | 登录 |
| PUT | `/api/bookshelf/:bookId/progress` | 更新阅读进度 | 登录 |

### 4.9 搜索模块 `/api/search`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/search?q=keyword` | 搜索小说 | 游客 |
| GET | `/api/search/hot` | 热门搜索 | 游客 |
| GET | `/api/search/history` | 搜索历史 | 登录 |
| DELETE | `/api/search/history` | 清除搜索历史 | 登录 |

### 4.10 VIP/订单模块 `/api/vip`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/vip/plans` | 会员套餐列表 | 登录 |
| GET | `/api/vip/status` | 当前会员状态 | 登录 |
| POST | `/api/vip/order` | 创建订单 | 登录 |
| POST | `/api/vip/pay` | 模拟支付 | 登录 |
| GET | `/api/vip/orders` | 我的订单列表 | 登录 |

### 4.11 消息模块 `/api/message`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/message/list` | 消息列表 | 登录 |
| GET | `/api/message/unread` | 未读消息数 | 登录 |
| PUT | `/api/message/:id/read` | 标记已读 | 登录 |
| PUT | `/api/message/read-all` | 全部已读 | 登录 |

### 4.12 作者模块 `/api/author`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/author/:id` | 作者信息 | 游客 |
| GET | `/api/author/:id/books` | 作者作品列表 | 游客 |
| GET | `/api/author/stats` | 作者数据统计 | 作者 |

### 4.13 后台管理模块 `/api/admin`

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/api/admin/dashboard` | 仪表盘数据 | 管理员 |
| GET | `/api/admin/books` | 小说管理列表 | 管理员 |
| PUT | `/api/admin/books/:id/status` | 更新小说状态 | 管理员 |
| PUT | `/api/admin/books/:id/recommend` | 推荐/取消推荐 | 管理员 |
| GET | `/api/admin/users` | 用户管理列表 | 管理员 |
| PUT | `/api/admin/users/:id/status` | 禁用/启用用户 | 管理员 |
| PUT | `/api/admin/users/:id/role` | 分配角色 | 管理员 |
| GET | `/api/admin/comments` | 评论管理列表 | 管理员 |
| PUT | `/api/admin/comments/:id/audit` | 审核评论 | 管理员 |
| GET | `/api/admin/orders` | 订单管理列表 | 管理员 |
| PUT | `/api/admin/orders/:id/refund` | 退款 | 管理员 |
| GET | `/api/admin/categories` | 分类管理列表 | 管理员 |

---

## 5. 数据库设计

### 5.1 ER关系概览

```mermaid
erDiagram
    users ||--o{ books : "创作"
    users ||--o{ bookshelves : "收藏"
    users ||--o{ comments : "评论"
    users ||--o{ vip_orders : "购买"
    users ||--o{ messages : "接收"
    users ||--o{ read_history : "阅读"
    books ||--o{ chapters : "包含"
    books ||--o{ bookshelves : "被收藏"
    books ||--o{ comments : "被评论"
    books ||--o{ read_history : "被阅读"
    categories ||--o{ books : "归类"
```

### 5.2 数据表结构

#### users 用户表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 用户ID |
| wx_openid | VARCHAR(100) UNIQUE | 微信小程序openid |
| wx_unionid | VARCHAR(100) | 微信unionid(可选) |
| username | VARCHAR(50) UNIQUE | 用户名(可选,系统自动生成) |
| nickname | VARCHAR(50) | 昵称 |
| phone | VARCHAR(20) UNIQUE | 手机号(手机号登录时绑定) |
| email | VARCHAR(100) | 邮箱(可选) |
| password | VARCHAR(255) | 密码(bcrypt,仅手机号登录用户需要) |
| avatar | VARCHAR(500) | 头像URL |
| role | ENUM('reader','author','admin') DEFAULT 'reader' | 角色 |
| status | TINYINT DEFAULT 1 (0禁用/1正常) | 状态 |
| vip_expire_time | DATETIME | VIP过期时间 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_at | DATETIME ON UPDATE CURRENT_TIMESTAMP | 更新时间 |

#### books 小说表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 小说ID |
| title | VARCHAR(100) | 书名 |
| author_id | INT | 作者ID |
| category_id | INT | 分类ID |
| cover_image | VARCHAR(500) | 封面图URL |
| description | TEXT | 简介 |
| word_count | INT DEFAULT 0 | 总字数 |
| chapter_count | INT DEFAULT 0 | 章节数 |
| status | ENUM('serializing','completed','paused') DEFAULT 'serializing' | 连载状态 |
| is_recommended | TINYINT DEFAULT 0 | 是否推荐 |
| rating | DECIMAL(2,1) DEFAULT 0.0 | 评分 |
| view_count | INT DEFAULT 0 | 阅读量 |
| like_count | INT DEFAULT 0 | 点赞数 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |
| updated_at | DATETIME ON UPDATE CURRENT_TIMESTAMP | 更新时间 |

#### chapters 章节表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 章节ID |
| book_id | INT | 小说ID |
| title | VARCHAR(100) | 章节标题 |
| content | LONGTEXT | 章节内容 |
| word_count | INT DEFAULT 0 | 字数 |
| is_free | TINYINT DEFAULT 1 | 是否免费(0付费/1免费) |
| sort_order | INT | 排序 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |

#### categories 分类表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 分类ID |
| name | VARCHAR(50) | 分类名称 |
| icon | VARCHAR(200) | 图标 |
| book_count | INT DEFAULT 0 | 小说数量 |
| sort_order | INT | 排序 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |

#### bookshelves 书架表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | ID |
| user_id | INT | 用户ID |
| book_id | INT | 小说ID |
| chapter_id | INT | 最近阅读章节 |
| read_progress | INT DEFAULT 0 | 阅读进度(字数) |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 加入时间 |
| updated_at | DATETIME ON UPDATE CURRENT_TIMESTAMP | 更新时间 |

#### comments 评论表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 评论ID |
| user_id | INT | 用户ID |
| book_id | INT | 小说ID |
| content | TEXT | 评论内容 |
| rating | TINYINT | 评分(1-10) |
| status | TINYINT DEFAULT 0 (0待审核/1通过/2拒绝) | 审核状态 |
| like_count | INT DEFAULT 0 | 点赞数 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |

#### vip_orders VIP订单表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 订单ID |
| order_no | VARCHAR(50) UNIQUE | 订单号 |
| user_id | INT | 用户ID |
| plan_type | ENUM('monthly','quarterly','yearly','permanent') | 套餐类型 |
| amount | DECIMAL(10,2) | 金额 |
| status | TINYINT DEFAULT 0 (0待支付/1已支付/2已退款) | 状态 |
| paid_at | DATETIME | 支付时间 |
| expire_at | DATETIME | VIP过期时间 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |

#### messages 消息表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 消息ID |
| user_id | INT | 接收用户ID |
| type | ENUM('system','interaction','subscription') | 消息类型 |
| title | VARCHAR(100) | 标题 |
| content | TEXT | 内容 |
| is_read | TINYINT DEFAULT 0 | 已读状态 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |

#### banners 轮播图表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | ID |
| book_id | INT | 关联小说ID |
| image_url | VARCHAR(500) | 轮播图URL |
| sort_order | INT | 排序 |
| is_active | TINYINT DEFAULT 1 | 是否启用 |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 创建时间 |

#### read_history 阅读历史表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | ID |
| user_id | INT | 用户ID |
| book_id | INT | 小说ID |
| chapter_id | INT | 章节ID |
| read_time | INT DEFAULT 0 | 阅读时长(秒) |
| created_at | DATETIME DEFAULT CURRENT_TIMESTAMP | 阅读时间 |

---

## 6. 前端工程规范

### 6.1 项目结构

```
client/
├── pages/                     # 页面目录
│   ├── home/                 # 首页(TabBar)
│   │   └── index.vue
│   ├── login/                # 登录页
│   │   └── index.vue
│   ├── category/             # 分类(TabBar)
│   │   └── index.vue
│   ├── bookshelf/            # 书架(TabBar)
│   │   └── index.vue
│   ├── message/              # 消息(TabBar)
│   │   └── index.vue
│   ├── user/                 # 我的(TabBar)
│   │   └── index.vue
│   ├── rank/                 # 排行榜
│   │   └── index.vue
│   ├── search/               # 搜索
│   │   └── index.vue
│   ├── book/                 # 书籍详情
│   │   └── detail.vue
│   ├── reader/               # 阅读器
│   │   └── index.vue
│   ├── author/               # 作者主页
│   │   └── index.vue
│   ├── vip/                  # VIP会员
│   │   └── index.vue
│   ├── settings/             # 设置
│   │   └── index.vue
│   ├── profile/              # 个人资料
│   │   └── index.vue
│   ├── history/              # 阅读记录
│   │   └── index.vue
│   ├── favorite/             # 我的收藏
│   │   └── index.vue
│   ├── payment/              # 支付页面
│   │   └── index.vue
│   ├── booklist/             # 书单推荐
│   │   └── index.vue
│   ├── newbook/              # 新书速递
│   │   └── index.vue
│   ├── hottag/               # 热门标签
│   │   └── index.vue
│   └── filter/               # 分类筛选
│       └── index.vue
├── components/                # 公共组件
│   ├── BookCard.vue          # 小说卡片
│   ├── ChapterList.vue       # 章节列表
│   ├── CategoryGrid.vue      # 分类网格
│   ├── RankItem.vue          # 排行项
│   ├── SearchBar.vue         # 搜索栏
│   ├── NavBar.vue            # 自定义导航栏
│   ├── TabBar.vue            # 自定义TabBar
│   ├── EmptyState.vue        # 空状态
│   └── LoadMore.vue          # 触底加载
├── store/                     # Pinia状态管理
│   ├── user.ts               # 用户状态
│   ├── book.ts               # 小说状态
│   ├── bookshelf.ts          # 书架状态
│   └── message.ts            # 消息状态
├── api/                       # API封装
│   ├── request.ts            # uni.request封装
│   ├── auth.ts               # 认证相关
│   ├── book.ts               # 小说相关
│   ├── chapter.ts            # 章节相关
│   ├── category.ts           # 分类相关
│   ├── comment.ts            # 评论相关
│   ├── bookshelf.ts          # 书架相关
│   ├── search.ts             # 搜索相关
│   ├── vip.ts                # VIP/订单
│   ├── message.ts            # 消息相关
│   └── author.ts             # 作者相关
├── utils/                     # 工具函数
│   ├── auth.ts               # Token管理
│   ├── storage.ts            # 本地存储封装
│   ├── format.ts             # 格式化工具
│   ├── theme.ts              # 主题切换
│   └── constants.ts          # 常量定义
├── static/                    # 静态资源
│   ├── images/
│   ├── icons/
│   └── tabbar/               # TabBar图标
├── uni_modules/               # UniApp插件
├── unpackage/                 # 编译产物
├── pages.json                 # 页面配置(TabBar/路由)
├── manifest.json              # 应用配置(AppID等)
├── uni.scss                   # 全局SCSS变量(uView主题)
├── App.vue                    # 应用入口
└── main.js                    # 入口文件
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
  const token = ref<string>(uni.getStorageSync('token') || '')
  const userInfo = ref<UserInfo | null>(null)

  const isLoggedIn = computed(() => !!token.value)

  // 微信登录: wx.login -> code -> 后端换取token
  async function wxLogin() {
    const { code } = await uni.login()
    const res = await api.auth.wxLogin({ code })
    token.value = res.data.token
    uni.setStorageSync('token', res.data.token)
  }

  function logout() {
    token.value = ''
    userInfo.value = null
    uni.removeStorageSync('token')
    uni.reLaunch({ url: '/pages/home/index' })
  }

  return { token, userInfo, isLoggedIn, wxLogin, logout }
})
```

### 6.3 API层规范

**uni.request封装要求:**
- 统一的请求/响应拦截器
- Token自动附加(Authorization header)
- 401自动跳转登录页(uni.reLaunch)
- 统一错误提示(uni.showToast)
- 加载状态管理(uni.showLoading / uni.hideLoading)

```typescript
// utils/request.ts 示例结构
const BASE_URL = 'http://localhost:3060'

function request<T = any>(options: UniApp.RequestOptions): Promise<T> {
  return new Promise((resolve, reject) => {
    const token = uni.getStorageSync('token')
    uni.request({
      ...options,
      url: BASE_URL + options.url,
      header: {
        'Content-Type': 'application/json',
        Authorization: token ? `Bearer ${token}` : '',
        ...options.header,
      },
      success: (res) => {
        if (res.statusCode === 401) {
          uni.reLaunch({ url: '/pages/login/index' })
          reject(new Error('未登录'))
          return
        }
        const data = res.data as ApiResponse<T>
        if (data.code === 200) {
          resolve(data.data)
        } else {
          uni.showToast({ title: data.message, icon: 'none' })
          reject(new Error(data.message))
        }
      },
      fail: (err) => {
        uni.showToast({ title: '网络异常', icon: 'none' })
        reject(err)
      },
    })
  })
}

export default request
```

### 6.4 路由规范

**路由配置(pages.json):**
- 使用 `pages.json` 配置页面路由和TabBar
- 页面路径通过 `pages` 数组注册,第一个元素为启动页
- TabBar页面通过 `tabBar` 字段配置
- 页面间传参使用URL参数或全局状态(Pinia)

```json
{
  "pages": [
    { "path": "pages/home/index", "style": { "navigationBarTitleText": "首页" } },
    { "path": "pages/login/index", "style": { "navigationBarTitleText": "登录" } },
    { "path": "pages/category/index", "style": { "navigationBarTitleText": "分类" } },
    { "path": "pages/rank/index", "style": { "navigationBarTitleText": "排行榜" } },
    { "path": "pages/search/index", "style": { "navigationBarTitleText": "搜索" } },
    { "path": "pages/book/detail", "style": { "navigationBarTitleText": "书籍详情" } },
    { "path": "pages/reader/index", "style": { "navigationBarTitleText": "阅读", "navigationStyle": "custom" } },
    { "path": "pages/bookshelf/index", "style": { "navigationBarTitleText": "书架" } },
    { "path": "pages/author/index", "style": { "navigationBarTitleText": "作者主页" } },
    { "path": "pages/user/index", "style": { "navigationBarTitleText": "我的" } },
    { "path": "pages/vip/index", "style": { "navigationBarTitleText": "会员中心" } },
    { "path": "pages/message/index", "style": { "navigationBarTitleText": "消息中心" } },
    { "path": "pages/history/index", "style": { "navigationBarTitleText": "阅读记录" } },
    { "path": "pages/favorite/index", "style": { "navigationBarTitleText": "我的收藏" } },
    { "path": "pages/settings/index", "style": { "navigationBarTitleText": "设置" } },
    { "path": "pages/profile/index", "style": { "navigationBarTitleText": "个人资料" } },
    { "path": "pages/payment/index", "style": { "navigationBarTitleText": "支付" } },
    { "path": "pages/booklist/index", "style": { "navigationBarTitleText": "书单推荐" } },
    { "path": "pages/hottag/index", "style": { "navigationBarTitleText": "热门标签" } },
    { "path": "pages/newbook/index", "style": { "navigationBarTitleText": "新书速递" } },
    { "path": "pages/filter/index", "style": { "navigationBarTitleText": "分类筛选" } }
  ],
  "globalStyle": {
    "navigationBarTextStyle": "black",
    "navigationBarTitleText": "星见小说",
    "navigationBarBackgroundColor": "#ffffff",
    "backgroundColor": "#f5f5f5"
  },
  "tabBar": {
    "color": "#999999",
    "selectedColor": "#1890ff",
    "backgroundColor": "#ffffff",
    "list": [
      { "pagePath": "pages/home/index", "text": "首页", "iconPath": "static/tabbar/home.png", "selectedIconPath": "static/tabbar/home-active.png" },
      { "pagePath": "pages/category/index", "text": "分类", "iconPath": "static/tabbar/category.png", "selectedIconPath": "static/tabbar/category-active.png" },
      { "pagePath": "pages/bookshelf/index", "text": "书架", "iconPath": "static/tabbar/bookshelf.png", "selectedIconPath": "static/tabbar/bookshelf-active.png" },
      { "pagePath": "pages/message/index", "text": "消息", "iconPath": "static/tabbar/message.png", "selectedIconPath": "static/tabbar/message-active.png" },
      { "pagePath": "pages/user/index", "text": "我的", "iconPath": "static/tabbar/user.png", "selectedIconPath": "static/tabbar/user-active.png" }
    ]
  }
}
```

**登录拦截:**
- 小程序无路由守卫机制,需在需要登录的页面 `onShow` 中检查登录状态
- 未登录时通过 `uni.navigateTo({ url: '/pages/login/index' })` 跳转
- 可在公共工具函数中封装 `checkLogin()` 复用

### 6.5 样式规范

**命名方式:** BEM (Block__Element--Modifier)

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

$font-size-xs: 24rpx;
$font-size-sm: 26rpx;
$font-size-base: 28rpx;
$font-size-lg: 32rpx;
$font-size-xl: 40rpx;
$font-size-xxl: 48rpx;

$spacing-xs: 8rpx;
$spacing-sm: 16rpx;
$spacing-base: 32rpx;
$spacing-lg: 48rpx;
$spacing-xl: 64rpx;

$border-radius-base: 8rpx;
$border-radius-lg: 16rpx;
```

---

## 7. 后端工程规范

### 7.1 项目结构

```
server/
├── src/
│   ├── config/              # 配置文件
│   │   ├── database.ts     # 数据库配置
│   │   ├── env.ts          # 环境变量
│   │   └── index.ts        # 配置导出
│   ├── controllers/         # 控制器(处理请求/响应)
│   │   ├── authController.ts
│   │   ├── bookController.ts
│   │   ├── chapterController.ts
│   │   ├── categoryController.ts
│   │   ├── commentController.ts
│   │   ├── bookshelfController.ts
│   │   ├── searchController.ts
│   │   ├── vipController.ts
│   │   ├── messageController.ts
│   │   ├── authorController.ts
│   │   └── adminController.ts
│   ├── models/              # 数据模型(数据库操作)
│   │   ├── user.ts
│   │   ├── book.ts
│   │   ├── chapter.ts
│   │   ├── category.ts
│   │   ├── comment.ts
│   │   ├── bookshelf.ts
│   │   ├── vipOrder.ts
│   │   ├── message.ts
│   │   ├── banner.ts
│   │   └── readHistory.ts
│   ├── routes/              # 路由定义
│   │   ├── auth.ts
│   │   ├── book.ts
│   │   ├── chapter.ts
│   │   ├── category.ts
│   │   ├── comment.ts
│   │   ├── bookshelf.ts
│   │   ├── search.ts
│   │   ├── vip.ts
│   │   ├── message.ts
│   │   ├── author.ts
│   │   └── admin.ts
│   ├── middleware/           # 中间件
│   │   ├── auth.ts         # JWT认证
│   │   ├── role.ts         # 角色校验
│   │   ├── validator.ts    # 请求参数校验
│   │   ├── logger.ts       # 请求日志
│   │   └── errorHandler.ts # 统一错误处理
│   ├── utils/               # 工具函数
│   │   ├── jwt.ts          # Token生成/验证
│   │   ├── password.ts     # 密码加密
│   │   ├── response.ts     # 统一响应格式
│   │   └── orderNo.ts      # 订单号生成
│   ├── app.ts               # Express应用配置
│   └── server.ts            # 服务启动入口
├── package.json
├── tsconfig.json
└── .env                     # 环境变量(不提交Git)
```

### 7.2 中间件链顺序

```mermaid
graph LR
    A[请求进入] --> B[logger日志]
    B --> C[CORS跨域]
    C --> D[express.json解析]
    D --> E[路由匹配]
    E --> F{需要认证?}
    F -->|是| G[auth中间件]
    G --> H{需要特定角色?}
    H -->|是| I[role中间件]
    H -->|否| J[controller处理]
    I --> J
    F -->|否| J
    J --> K[响应]
    J --> L[errorHandler捕获错误]
```

### 7.3 响应格式规范

```typescript
// utils/response.ts
interface ApiResponse<T = any> {
  code: number
  message: string
  data: T | null
}

// 成功响应
function success<T>(data: T, message = 'success'): ApiResponse<T>

// 错误响应
function error(code: number, message: string): ApiResponse<null>

// 分页响应
function paginate<T>(list: T[], total: number, current: number, pageSize: number)
```

### 7.4 数据库连接池配置

```typescript
// config/database.ts 结构
import mysql from 'mysql2/promise'

const pool = mysql.createPool({
  host: process.env.DB_HOST,
  port: parseInt(process.env.DB_PORT || '3306'),
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
})

export default pool
```

### 7.5 认证中间件

```typescript
// middleware/auth.ts 结构
// 1. 从Header提取Bearer Token
// 2. 验证JWT签名和有效期
// 3. 解析用户信息挂载到req.user
// 4. 无Token/Token无效返回401
// 5. Token过期返回401并提示重新登录
```

---

## 8. 本地开发环境

### 8.1 环境要求

| 工具 | 版本要求 | 说明 |
|------|----------|------|
| Node.js | >= 18.x | 运行环境 |
| npm / pnpm | >= 8.x | 包管理器 |
| HBuilderX | >= 4.x | UniApp IDE(推荐) 或使用 CLI |
| MySQL | >= 8.0 | 数据库 |
| Git | >= 2.x | 版本控制 |
| 微信开发者工具 | 最新稳定版 | 小程序预览和调试 |

### 8.2 项目结构

```
storys_workshop/
├── client/                  # 前端项目(UniApp)
│   ├── pages/               # 页面目录
│   ├── components/          # 公共组件
│   ├── store/               # Pinia状态管理
│   ├── api/                 # API封装
│   ├── utils/               # 工具函数
│   ├── static/              # 静态资源(图片/图标)
│   ├── uni_modules/         # UniApp插件
│   ├── pages.json           # 页面路由配置
│   ├── manifest.json        # 应用配置(AppID等)
│   ├── uni.scss             # 全局SCSS变量
│   ├── App.vue              # 应用入口
│   └── main.js              # 入口文件
├── server/                  # 后端项目
│   ├── src/
│   ├── package.json
│   └── .env
├── docs/                    # 文档
│   └── REQUIREMENTS.md
├── sql/                     # 数据库脚本
│   ├── init.sql             # 建表脚本
│   └── seed.sql             # 初始数据
└── README.md
```

### 8.3 本地启动步骤

**1. 数据库初始化**

```bash
# 登录MySQL创建数据库
mysql -u root -p

# 创建数据库和用户
CREATE DATABASE novel_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'novel_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON novel_db.* TO 'novel_user'@'localhost';
FLUSH PRIVILEGES;

# 导入建表脚本
mysql -u root -p novel_db < sql/init.sql

# 导入初始数据(可选)
mysql -u root -p novel_db < sql/seed.sql
```

**2. 后端启动**

```bash
cd server

# 安装依赖
npm install

# 配置环境变量
cp .env.example .env
# 编辑 .env 填写数据库连接信息

# 启动开发服务器
npm run dev
# 服务运行在 http://localhost:3060
```

**3. 前端启动**

```bash
# 方式一: HBuilderX(推荐)
# 用HBuilderX打开 client/ 目录
# 运行 -> 运行到小程序模拟器 -> 微信开发者工具

# 方式二: CLI
cd client
npm install
npx uni -p mp-weixin
# 编译产物在 dist/build/mp-weixin/ 目录
# 用微信开发者工具打开该目录进行预览
```

### 8.4 环境变量配置

**后端 .env 文件:**

```env
# 数据库
DB_HOST=localhost
DB_PORT=3306
DB_USER=novel_user
DB_PASSWORD=your_password
DB_NAME=novel_db

# JWT
JWT_SECRET=your_jwt_secret_key
JWT_EXPIRES_IN=7d

# 服务
NODE_ENV=development
PORT=3060
```

**前端 baseURL 配置:**
- 开发环境: 在 `utils/request.ts` 中设置 `BASE_URL = 'http://localhost:3060'`
- 生产环境: 在 `manifest.json` 的 `mp-weixin.requestDomain` 中配置已备案域名
- 微信小程序开发阶段可在开发者工具中勾选"不校验合法域名"

### 8.5 微信小程序配置

在 `manifest.json` 中配置:

```json
{
  "mp-weixin": {
    "appid": "your_appid",
    "setting": {
      "urlCheck": false
    },
    "requestDomain": [
      "your-api-domain.com"
    ]
  }
}
```

### 8.6 常用命令

```bash
# 前端(UniApp)
cd client
npx uni -p mp-weixin           # 编译为微信小程序版本
npx uni build -p mp-weixin     # 构建生产版本

# 后端
cd server && npm run dev       # 启动开发服务器(nodemon热更新)
cd server && npm run build     # 构建TypeScript
cd server && npm run start     # 启动生产版本
```

---

## 9. 开发阶段规划

### Phase 1 - 基础框架 (第1-2周)
- [ ] 前端: UniApp项目初始化 + pages.json配置 + 全局样式(rpx) + 静态资源
- [ ] 后端: Express项目初始化 + MySQL连接 + 基础中间件
- [ ] 数据库: 建表脚本 + 初始化数据

### Phase 2 - 用户体系 (第3周)
- [ ] 微信登录(wx.login -> code换token)
- [ ] 手机号+验证码登录
- [ ] JWT认证 + Token刷新
- [ ] 用户中心页面

### Phase 3 - 核心阅读 (第4-5周)
- [ ] 首页(轮播/分类/推荐/排行)
- [ ] 分类页 + 排行榜页
- [ ] 搜索功能
- [ ] 书籍详情页 + 章节目录
- [ ] 阅读器(内容展示/翻页/设置)

### Phase 4 - 用户功能 (第6周)
- [ ] 书架(收藏/进度/最近阅读)
- [ ] 评论系统
- [ ] 阅读历史
- [ ] 消息中心

### Phase 5 - VIP系统 (第7周)
- [ ] VIP套餐展示
- [ ] 模拟支付流程
- [ ] 订单管理

### Phase 6 - 作者端 (第8周)
- [ ] 作者主页
- [ ] 作品列表 + 数据统计

### Phase 7 - 后台管理 (第9-10周)
- [ ] 管理后台布局 + 权限
- [ ] 仪表盘(数据概览/图表)
- [ ] 小说管理 + 用户管理
- [ ] 评论管理 + 订单管理

### Phase 8 - 联调测试 (第11周)
- [ ] 前后端联调
- [ ] 接口测试 + 数据校验
- [ ] 功能测试 + Bug修复
- [ ] 性能优化

---

## 10. 附录

### 10.1 小说分类数据

| 分类 | 子分类 |
|------|--------|
| 玄幻 | 异世大陆、东方玄幻、异界征战、王朝争霸 |
| 奇幻 | 魔法校园、异世大陆、西方奇幻、剑与魔法 |
| 武侠 | 传统武侠、武侠幻想、浪子异侠、剑道江湖 |
| 仙侠 | 修真文明、古典仙侠、幻想修真、现代修真 |
| 都市 | 都市生活、都市异能、商战职场、爱情婚姻 |
| 历史 | 架空历史、秦汉三国、两宋元明、清史民国 |
| 游戏 | 电子竞技、虚拟网游、游戏异界、游戏系统 |
| 科幻 | 时空穿梭、未来世界、超级科技、星际文明 |

### 10.2 VIP套餐配置

| 套餐 | 时长 | 价格 | 权益 |
|------|------|------|------|
| 月度会员 | 30天 | ¥18 | 免费阅读全部付费章节 |
| 季度会员 | 90天 | ¥45 | 免费阅读全部付费章节 |
| 年度会员 | 365天 | ¥168 | 免费阅读全部付费章节 |
| 永久会员 | 永久 | ¥288 | 免费阅读全部付费章节 |

---

## 11. 后台管理系统

> 后台管理系统为独立前端项目,与微信小程序共用同一套 Express 后端。
> 详细需求请参阅: `docs/ADMIN_REQUIREMENTS.md`

### 11.1 技术栈

| 层级 | 技术选型 |
|------|----------|
| 前端框架 | Vue3 + TypeScript |
| UI组件库 | Ant Design Vue 4.x |
| 状态管理 | Pinia |
| 样式方案 | Sass (SCSS) |
| 构建工具 | Vite |
| HTTP客户端 | Axios |
| 路由 | Vue Router (Hash 模式) |
| 后端 | 复用 Express 服务 (端口 3000) |

### 11.2 项目结构

```
storys_workshop/
├── client/              # 微信小程序 (UniApp)
├── admin/               # 后台管理系统 (Vue3 + Ant Design)
│   ├── src/
│   │   ├── api/         # API 请求封装
│   │   ├── layouts/     # 布局组件
│   │   ├── router/      # 路由配置 (Hash)
│   │   ├── store/       # Pinia 状态管理
│   │   ├── views/       # 页面组件
│   │   ├── styles/      # SCSS 变量
│   │   ├── utils/       # 工具函数
│   │   ├── App.vue
│   │   └── main.ts
│   ├── package.json
│   ├── vite.config.ts
│   └── tsconfig.json
├── server/              # 后端 (Express)
├── sql/                 # 数据库脚本
└── docs/                # 文档
```

### 11.3 页面模块 (9页)

| 页面 | 路由 | 说明 |
|------|------|------|
| 数据概览 | `#/dashboard` | 统计卡片 + 图表 + 排行 |
| 小说管理 | `#/book/list` | 小说列表 + 搜索筛选 |
| 小说编辑 | `#/book/edit/:id?` | 新增/编辑小说 |
| 章节管理 | `#/chapter/list` | 章节列表 |
| 用户管理 | `#/user/list` | 用户列表 + 状态管理 |
| 订单管理 | `#/order/list` | 订单列表 + 退款 |
| 评论管理 | `#/comment/list` | 评论审核 |
| 轮播图管理 | `#/banner/list` | Banner CRUD |
| 系统设置 | `#/settings` | 站点配置 |

### 11.4 后端 API 前缀

所有后台管理接口统一使用 `/api/admin` 前缀,需要管理员权限校验:

- `/api/admin/auth/*` - 管理员认证
- `/api/admin/dashboard/*` - 数据统计
- `/api/admin/books/*` - 小说管理
- `/api/admin/chapters/*` - 章节管理
- `/api/admin/users/*` - 用户管理
- `/api/admin/orders/*` - 订单管理
- `/api/admin/comments/*` - 评论管理
- `/api/admin/banners/*` - 轮播图管理
- `/api/admin/settings` - 系统设置

### 11.5 数据库新增表

#### admins 管理员表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | 管理员ID |
| username | VARCHAR(50) UNIQUE | 用户名 |
| password | VARCHAR(255) | 密码 (bcrypt) |
| nickname | VARCHAR(50) | 昵称 |
| avatar | VARCHAR(500) | 头像 |
| status | TINYINT DEFAULT 1 | 状态 (0禁用/1正常) |
| last_login_at | DATETIME | 最后登录时间 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

#### system_settings 系统设置表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | INT PRIMARY KEY AUTO_INCREMENT | ID |
| key | VARCHAR(100) UNIQUE | 设置键 |
| value | TEXT | 设置值 |
| description | VARCHAR(255) | 描述 |
| created_at | DATETIME | 创建时间 |
| updated_at | DATETIME | 更新时间 |

---

> 完整后台管理需求文档: [docs/ADMIN_REQUIREMENTS.md](docs/ADMIN_REQUIREMENTS.md)