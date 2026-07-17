# 星见小说（storys_workshop）

> 网络小说阅读平台 · 三端工程（小程序 + 后台管理 + 后端服务）
> 详细设计请看 [docs/PRD.md](docs/PRD.md)

## 子系统

| 子系统 | 目录 | 端口 | 技术栈 |
|--------|------|------|--------|
| 小程序前端 | `client/` | - | UniApp + Vue3 + uView + Pinia + SCSS + TypeScript |
| 后台管理 | `admin/` | 5173 | Vue3 + Ant Design Vue 4.x + Pinia + Vite + ECharts |
| 后端服务 | `server/` | 3000 | Express + MySQL 8.0 + JWT（双密钥） |

## 启动顺序

```bash
# 1. 数据库初始化
mysql -u root -p
> CREATE DATABASE novel_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
mysql -u root -p novel_db < sql/init.sql
mysql -u root -p novel_db < sql/seed.sql

# 2. 后端
cd server
cp .env.example .env   # 修改 DB / JWT 密钥
npm install
npm run dev             # http://localhost:3060

# 3. 后台管理
cd admin
npm install
npm run dev             # http://localhost:5173

# 4. 小程序
cd client
npm run dev:mp-weixin

# 微信开发者工具导入目录：
# client/dist/dev/mp-weixin
#
# HBuilderX 可打开 client/ 源码目录，再选择：
# 运行 -> 运行到小程序模拟器 -> 微信开发者工具
```

## 默认账号

| 系统 | 账号 | 密码 | 角色 |
|------|------|------|------|
| 后台 | admin | 123456 | 超级管理员（首次登录请改密码） |
| 后台 | operator | operator123 | 普通管理员 |
| 小程序 | 微信扫码 | - | 读者 |

## 目录结构

```
storys_workshop/
├── client/        # 小程序前端（21 页）
├── admin/         # 后台管理前端（17 页）
├── server/        # 后端 Express 服务
├── sql/           # 建表 / 种子脚本
├── docs/          # 需求与 PRD
└── CLAUDE.md      # AI 工作手册
```

## Phase 进度

- [x] Phase 1 基础设施：数据库 + 后端骨架 + 后台骨架 + 小程序骨架
- [x] Phase 2 用户体系：管理员登录 / 微信登录 / 手机号登录 / JWT 双密钥
- [x] Phase 3 核心阅读：首页 / 分类 / 排行 / 搜索 / 书籍详情 / 阅读器 + 后台小说/章节/分类/标签
- [x] Phase 4 用户功能：书架 / 收藏 / 历史 / 评论 + 后台用户/作者/评论
- [x] Phase 5 VIP 与订单：套餐 + 模拟支付 + 订单 + 退款
- [x] Phase 6 运营：轮播图 / 公告（批量推消息） / 系统设置 / 消息中心
- [x] Phase 7 数据与日志：概览 / 报表 + Excel 导出 + 操作日志 / 登录日志
- [ ] Phase 8 联调与部署：三端联调 / 性能优化 / 部署文档（待执行）

## 重要约束（详见 [CLAUDE.md](CLAUDE.md)）

- 用户与管理员账号体系完全隔离（`users` / `admins`），JWT 双密钥
- SQL 全部参数化，禁止 `SELECT *`、禁止无 WHERE 的 UPDATE/DELETE，pageSize ≤ 50
- 后台所有写操作经 `adminLog` 中间件异步入库
- 公告发布后按 `target` 范围批量分页插入 `messages`（每批 ≤ 1000）
- 超级管理员账号 `admin` 不可删除/禁用
- 文件上传限制 ≤ 5MB，仅 `image/jpeg|png|webp|gif`
