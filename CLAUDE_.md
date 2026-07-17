# adagent 项目 - Claude Code 工作手册

> 本项目正在切换到 Claude Code 全面接管开发，本文件是 AI 进入项目的第一入口。
> 修改本文件等同修改项目"宪法"，必须经评审。

---

## 一、项目身份

- 名称：adagent（大旗代理商系统）
- 业务：广告代理商运营平台（巨量 / 千川 / UC / 京准通），管理代理商、公司、主体、广告账户、违规处罚、罚款、充值、钱包、返点
- 技术栈：PHP 8.1 + Webman 2.1 + MySQL 5.7+ + Redis 6+ + Nginx
- 部署：Linux（生产）/ Windows（本地开发）
- HTTP 端口：8788
- Worker 进程数：cpu_count() × 4

---

## 二、必读文档

接到任何任务前 AI 必须先读：

1. `CLAUDE.md`（本文件）
2. `.claude/docs/01-项目开发规范.md`
3. `.claude/docs/04-Controller规范.md`
4. `.claude/docs/05-Service规范.md`
5. `.claude/docs/06-Model规范.md`
6. `.claude/docs/12-Claude-Code开发规范.md`
7. 与本次任务相关的其他规范

完整规范清单：

| 编号 | 文档 | 说明 |
|---|---|---|
| 01 | 项目开发规范 | 全局基线 |
| 02 | 数据库规范 | 表 / 字段 / 索引 |
| 03 | SQL 规范 | EXPLAIN / 事务 / 锁 |
| 04 | Controller 规范 | 仅校验与编排 |
| 05 | Service 规范 | 业务逻辑唯一归宿 |
| 06 | Model 规范 | 仅 CRUD + 关联 |
| 07 | Redis Key 规范 | 命名 / TTL / 锁 |
| 08 | API 返回规范 | 统一结构 |
| 09 | 错误码规范 | 编码与异常 |
| 10 | 日志规范 | 通道 / 字段 / 告警 |
| 11 | Webman 最佳实践 | 常驻内存模式 |
| 12 | Claude Code 开发规范 | AI 协作规则 |

风险规则：

- `.claude/rules/00-AI修改总则.md`
- `.claude/rules/01-禁止修改清单.md`
- `.claude/rules/02-高危SQL清单.md`
- `.claude/rules/03-资金链路守则.md`
- `.claude/rules/04-处罚链路守则.md`
- `.claude/rules/05-第三方调用守则.md`

---

## 三、目录速查

```
app/
├── api/controller/         28 个后台业务 API
├── openapi/controller/      3 个对外开放 API
├── platform/controller/     2 个平台内部（被定时任务触发）
├── controller/              1 个根控制器
├── api/model/              56 个数据 Model
├── model/                  Mconfig / Moceanengine(巨量 OpenAPI Client) / Test
├── services/                6 个 Service（数量严重不足）
├── process/                18 个常驻进程 / 定时任务
├── queue/
│   ├── redis/               8 个高并发消费者
│   ├── account/             3 个账户余额消费者
│   └── exportfiletask/     17 个 Excel 导出消费者（单 worker）
├── command/                 2 个 CLI（处罚导入 / 违规导入）
├── middleware/              3 个中间件
└── functions.php           全局函数（22KB）
config/
├── app.php                debug=true（生产应关）
├── database.php           连接池 1-5
├── redis.php              prefix=adagent_
├── route.php              空，走自动路由
├── middleware.php
├── process.php            进程注册
└── constants.php          含硬编码 OSS AK/SK（P0 风险）
```

---

## 四、强制规则（违反禁止合并）

### 4.1 分层

1. Controller 只做参数校验 + 调用 Service + 响应
2. 业务逻辑必须放 Service
3. Model 不允许复杂逻辑（仅 CRUD + 关联）
4. 第三方 API 调用集中到 `app/services/thirdparty/`
5. 复杂查询走 Repository（`app/repositories/`）

### 4.2 SQL

1. 禁止 `SELECT *`
2. 禁止全表 UPDATE / DELETE
3. 所有 SQL 必须能命中索引
4. 复杂 SQL 提交前必须 EXPLAIN
5. 事务内禁止 HTTP / Redis / 长循环
6. 大批量更新分批 commit（≤1000/批）

### 4.3 Redis

1. Key 必须使用 `:` 分层命名
2. 所有 Key 必须有 TTL
3. 分布式锁必须用统一 `Lock` 工具（Lua 原子）
4. 禁止 KEYS / FLUSHDB / FLUSHALL
5. 单 Key value ≤ 256KB

### 4.4 API

1. 响应结构统一：`{code, message, data, trace_id}`
2. `code = 0` 永远表示成功
3. 错误必须使用 `app\exception\ErrorCode` 常量
4. 时间统一 `Y-m-d H:i:s` 字符串
5. 长 ID（巨量 19 位）必须返回字符串

### 4.5 日志

1. 必须结构化（键值对 + 事件名）
2. 必带 `trace_id` / `user_id` / `module` / `action`
3. 严禁记录 password / token / id_card / AK/SK
4. 资金 / 处罚 / 鉴权 类必须 NOTICE 以上

### 4.6 异常

1. 所有异常必须捕获或主动抛业务异常
2. 业务异常必须使用 `BusinessException` 子类
3. 第三方失败必须翻译为业务错误码
4. 全局异常处理器统一渲染响应

---

## 五、AI 修改红线（禁止自动修改）

🔴 **以下文件 / 模块 AI 不允许自动修改，必须用户明确指令 + 二次确认**：

1. `config/constants.php`
   - 阿里云 AK/SK 常量（必须迁 .env，由人工执行）
   - 代理商 ID（`AGENT_ID_LIST`）
   - 共享钱包 ID（`SHARED_WALLET_ID`）
2. `app/api/model/Muser.php` 中 `generateToken` / `decodeToken` / `checkUserPermission`（鉴权链）
3. `app/api/model/MtopUp.php` / `MtopUpLog.php` / `MtopUpTask.php` 中资金计算（含违约金、退款冲抵）
4. `app/api/model/Mwallet.php` 中钱包余额、转账、关系变更
5. `app/api/model/MpunishScore.php` / `Mpunish.php` 中罚牌生成与状态流转
6. `app/process/` 下所有定时任务的执行频率（影响数据一致性）
7. `config/process.php` 中进程注册
8. `config/database.php` / `config/redis.php` 生产连接信息
9. `composer.json` 添加新依赖
10. 任何涉及 `TRUNCATE` / `DROP` / 无 WHERE 的 SQL

🟠 **以下属高风险，AI 修改前必须先输出方案 + 用户确认**：

- 任何 4 大上帝类（PromotionController 4022、TopUpController 3807、MtopUp 1614、Muser 1233）的内部逻辑变更
- `app/queue/` 下任何消费者的处理逻辑
- 中间件 LogMiddleware / TrimStrings 行为
- 路由策略变更
- `app/functions.php` 全局函数

🟢 **以下可直接修改**：

- 新增 Service / Repository / DTO / Exception 类
- 添加单元测试
- 修复明确的 typo / 注释
- 新增日志埋点
- 文档（含 `.claude/docs/`）

---

## 六、提交规范

每次代码修改后自动 git commit：

- 中文 message
- 格式：`[模块] 功能说明`
- 示例：`[处罚] 修复非积分罚牌并发覆盖`、`[配置] 阿里云 AK/SK 迁移到 .env`
- 单 commit 单个主题

---

## 七、运行命令

```bash
# 安装依赖
composer install

# 启动（Linux 生产）
php webman start -d

# 启动（Windows 本地）
windows.bat
# 或
php windows.php

# 平滑重载
php webman reload

# 停止
php webman stop

# 查看进程
php webman status

# 命令行任务
php webman punishCommand <file.xlsx>
php webman violationCommand <file.xlsx>
```

---

## 八、环境变量

`.env`（不入仓）必须包含：

```dotenv
DB_HOST=
DB_PORT=3306
DB_DATABASE=
DB_USERNAME=
DB_PASSWORD=

REDIS_HOST=
REDIS_PORT=6379
REDIS_PASSWORD=
REDIS_DB=0

JWT_KEY=                    # 必须强随机至少 32 字节

OSS_ACCESSKEY_ID=           # 整改后从 .env 读取
OSS_ACCESSKEY_SECRET=

OE_AGENT_APP_ID=            # 巨量代理商
OE_AGENT_APP_SECRET=
QC_AGENT_APP_ID=            # 千川代理商
QC_AGENT_APP_SECRET=

ALIYUN_VOICE_AK=
ALIYUN_VOICE_SK=

DINGTALK_WEBHOOK=
FEISHU_WEBHOOK=
WEIXIN_WEBHOOK=

APP_DEBUG=false             # 生产必须 false
```

---

## 九、AI 工作流程

收到任务后：

```
1. 阅读 CLAUDE.md + 相关 .claude/docs/
2. 阅读相关源码（最少 3 个相邻文件）
3. 分析调用链 / 副作用 / 风险等级
4. 风险等级 ≥ 🟠 → 输出方案，等待用户确认
5. 实施修改（完整文件 + 完整路径 + 修改原因）
6. php -l 语法检查
7. 给出影响测试 / 影响接口清单
8. 给出回滚方案
9. 自动 git commit（中文 message）
```

---

## 十、当前需要优先处理的事项

按优先级排列（详见 `.claude/docs/AI接管路线图.md`）：

🔴 P0：
1. 阿里云 AK/SK 从 `config/constants.php` 移除，改 `.env`，并轮换密钥
2. `config/app.php` 生产 `debug=false`
3. `app/functions.php::curl()` 默认禁用 SSL 校验问题修复
4. 队列 `max_attempts=0` 改为有限次数 + 死信队列
5. 定时任务加分布式锁（多机部署防重）

🟠 P1：
6. 引入 BaseController + JWT 鉴权中间件
7. 统一响应结构（`success()` / `error()`）
8. LogMiddleware 同步写库改异步
9. `apiStatus()` 危险函数下线
10. 关闭自动路由，统一注解路由

🟡 P2：
11. 拆分 4 个上帝类（按业务域抽 Service）
12. 拆分 `Moceanengine.php` 为多个 Client
13. 增加 Repository 层
14. 引入 DTO + 异常体系
15. Redis Key 命名整改 + TTL 补齐

详见路线图。

---

**最后**：本文件由架构师审定，AI 不得自行删改本文件。
