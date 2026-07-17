# 星见小说 - Claude Code 自动编程指南

> 本文档指导如何使用 Claude Code 对"星见小说"项目进行自动化开发。
> 项目由三端组成：小程序前端 + Web 后台管理端 + Express 后端。

---

## 推荐目录结构

```bash
storys_workshop/
├── CLAUDE.md                # Claude Code 项目规则（AI 入口）
├── docs/
│   ├── PRD.md               # 整合版 PRD（三端 + 数据库）
│   ├── REQUIREMENTS.md      # 小程序需求文档
│   └── ADMIN_REQUIREMENTS.md # 后台管理需求文档
├── client/                  # 小程序前端（UniApp + Vue3 + uView）
├── admin/                   # 后台管理前端（Vue3 + Ant Design Vue + Vite）
├── server/                  # 后端服务（Express + MySQL）
├── sql/                     # 数据库脚本
│   ├── init.sql             # 建表脚本
│   └── seed.sql             # 种子数据
├── tasks/                   # 任务文档（按阶段拆分）
│   ├── phase1-infrastructure.md
│   ├── phase2-auth.md
│   └── ...
└── .claude/
    ├── settings.json        # 权限与自动化配置
    └── commands/            # 自定义命令
```

---

## 核心文件说明

### 1. `CLAUDE.md`

放在项目根目录，是 Claude Code 进入项目的第一入口。

本项目的 CLAUDE.md 包含：

```md
# 星见小说 - Claude Code 工作手册

## 项目身份
- 名称：星见小说（storys_workshop）
- 业务：网络小说阅读平台
- 子系统：小程序前端(client/) + 后台管理前端(admin/) + 后端服务(server/)

## 技术栈
- 小程序：UniApp (Vue3) + uView UI + Pinia + SCSS + TypeScript
- 后台：Vue 3 + TypeScript + Ant Design Vue 4.x + Pinia + Vue Router (Hash) + Vite
- 后端：Node.js 18+ + Express + MySQL 8.0 + JWT（双密钥）

## 开发原则
- 修改前先阅读 CLAUDE.md + docs/PRD.md + 相关源码
- 分层架构：页面只做 UI，API 统一封装，状态放 Pinia
- 禁止 SQL 拼接，必须参数化查询
- 禁止 SELECT *，分页最大 pageSize=50
- 用户端与管理端 JWT 密钥分离
- 后台操作必须经 adminLog 中间件写入日志

## 禁止事项（AI 红线）
- 禁止自动修改 server/.env / admin/.env.production
- 禁止修改 JWT 密钥生成逻辑
- 禁止无 WHERE 的 UPDATE/DELETE
- 禁止超级管理员降级/删除逻辑
- 新增依赖需用户确认

## 常用命令
- cd server && npm run dev       # 后端开发（端口 3000）
- cd admin && npm run dev        # 后台开发（端口 5173）
- npx uni -p mp-weixin           # 小程序编译
```

### 2. `docs/PRD.md`

整合版产品需求文档，覆盖三端 + 数据库。包含：
- 角色与权限模型（游客/读者/作者/普通管理员/超级管理员）
- 小程序 21 页需求汇总
- 后台管理 17 页详细设计（菜单结构/页面布局/操作逻辑）
- API 接口完整列表（用户端 `/api/*` + 管理端 `/api/admin/*`）
- 数据库 18 张表结构（含索引和关联关系）
- 8 阶段开发规划

```md
# 示例：PRD 中的后台管理接口规范

## API 基础规范
- 响应格式：{ code: 200, message: "success", data: {} }
- 分页响应：{ list, pagination: { current, pageSize, total } }
- 错误码：400参数错误 / 401未登录 / 403无权限 / 404不存在 / 500服务端错误

## 后台接口前缀：/api/admin/*
- 管理员认证：/api/admin/auth/*
- 数据统计：/api/admin/dashboard/*
- 小说管理：/api/admin/books
- 用户管理：/api/admin/users
- 订单管理：/api/admin/orders
- VIP套餐：/api/admin/vip-plans
- 公告管理：/api/admin/notices
- 操作日志：/api/admin/logs/*（仅超管）
```

### 3. `docs/REQUIREMENTS.md`

小程序端详细需求，包含 21 个页面的布局设计、数据需求、交互逻辑。

### 4. `docs/ADMIN_REQUIREMENTS.md`

后台管理端需求，包含 17 个页面的详细设计和操作逻辑。

---

## 任务文档 (`tasks/`)

每次开发一个阶段或功能模块，建议创建独立任务文档：

```md
# Task: Phase 3 - 后台小说管理模块

## 目标
实现后台管理系统的小说管理 CRUD + 推荐切换功能。

## 修改范围
- server/src/controllers/adminBookController.ts
- server/src/models/book.ts（新增 admin 查询方法）
- server/src/routes/admin/book.ts
- admin/src/api/book.ts
- admin/src/views/book/BookList.vue
- admin/src/views/book/BookEdit.vue

## 具体要求
1. 列表接口支持：书名/作者/分类/状态/是否推荐 筛选
2. 表格列：封面/书名/作者/分类/标签/字数/章节数/状态/推荐/阅读量/更新时间/操作
3. 操作：编辑/推荐切换/章节管理跳转/删除
4. 新增/编辑：封面上传+裁剪/分类选择/标签多选/富文本简介

## 验收
- 后端 TypeScript 编译通过
- 接口走 /api/admin/books 前缀
- adminAuth + adminLog 中间件正确挂载
- 分页 pageSize ≤ 50
```

---

## Claude Code 配置 (`.claude/`)

### `.claude/settings.json`

```json
{
  "permissions": {
    "allow": [
      "Bash(git status:*)",
      "Bash(git diff:*)",
      "Bash(npm run dev:*)",
      "Bash(npx tsc --noEmit:*)",
      "Bash(npm run build:*)",
      "Read(*)",
      "Edit(*)"
    ],
    "deny": [
      "Bash(rm -rf:*)",
      "Bash(git push --force:*)",
      "Bash(git reset --hard:*)",
      "Read(server/.env)",
      "Edit(server/.env)",
      "Edit(admin/.env.production)"
    ]
  }
}
```

---

## AI 工作流程

Claude Code 接到任务后的标准流程：

```
1. 阅读 CLAUDE.md + docs/PRD.md
2. 根据任务类型补充阅读：
   - 小程序任务 → docs/REQUIREMENTS.md + client/ 相关文件
   - 后台任务 → docs/ADMIN_REQUIREMENTS.md + admin/ 相关文件
   - 后端任务 → server/src/ 相关 controller/route/model/middleware
3. 分析修改范围和风险等级
4. 高风险（认证/数据库结构/路由守卫变更）→ 先输出方案等待确认
5. 实施修改
6. 校验 TypeScript 编译 + 路由无冲突
7. 给出影响范围说明
8. git commit（中文 message，格式：[模块] 功能说明）
```

---

## 开发阶段规划

| 阶段 | 内容 | 涉及端 |
|------|------|--------|
| Phase 1 | 数据库建表 + 三端项目初始化 + 后台布局与登录 | 全部 |
| Phase 2 | 用户认证体系（微信登录/管理员登录/JWT） | 全部 |
| Phase 3 | 核心阅读（首页/分类/搜索/阅读器 + 小说/章节管理） | 全部 |
| Phase 4 | 用户功能（书架/收藏/评论 + 用户/作者管理） | 全部 |
| Phase 5 | VIP 与订单（套餐管理/会员中心/订单管理） | 全部 |
| Phase 6 | 运营功能（轮播图/公告推送/消息中心/系统设置） | 全部 |
| Phase 7 | 数据与日志（数据概览/报表/操作日志） | 后台+后端 |
| Phase 8 | 联调优化 + 部署文档 | 全部 |

---

## 关键技术要点

### 数据库（18 张表）

核心表：users / admins / books / chapters / categories / tags / book_tags / bookshelves / comments / vip_plans / vip_orders / messages / notices / banners / read_history / admin_logs / login_logs / system_settings

### 权限模型

- 用户体系与管理员体系完全分离（`users` 表 vs `admins` 表）
- JWT 双密钥：`JWT_SECRET`（用户）/ `JWT_ADMIN_SECRET`（管理员）
- 后台角色：超级管理员（full access）/ 普通管理员（除管理员管理和日志外）
- 中间件链：adminAuth → superAdmin? → adminLog → controller

### 文件上传

- multer 处理 `multipart/form-data`
- 存储路径：`server/uploads/{yyyyMM}/`
- 限制：单文件 ≤ 5MB，仅 `image/jpeg|png|webp|gif`
- 后台上传接口：`POST /api/admin/upload/image`

---

## 最佳实践总结

> **CLAUDE.md 管总规则 + AI 行为约束，docs/ 放完整需求与规范，tasks/ 放本次具体任务，.claude/ 放自动化配置。**

- 需求文档以 `docs/PRD.md` 为准，与其他文档冲突时 PRD 优先
- 每个任务专注单一模块，commit message 区分 [前端]/[后台]/[后端] 前缀
- 高风险修改（认证/数据库/路由守卫）必须先输出方案
- 三端共用一套后端，通过 `/api` 与 `/api/admin` 路由前缀区分
