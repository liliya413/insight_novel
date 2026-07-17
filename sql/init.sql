-- ============================================================
-- 星见小说 - 数据库初始化脚本
-- 版本: v1.0  更新日期: 2026-06-18
-- 数据库: novel_db (utf8mb4)
-- 共 18 张表
-- ============================================================

CREATE DATABASE IF NOT EXISTS `novel_db`
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE `novel_db`;

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- 1. users 用户表
-- ============================================================
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id`                INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `wx_openid`         VARCHAR(100) DEFAULT NULL COMMENT '微信 openid',
  `wx_unionid`        VARCHAR(100) DEFAULT NULL COMMENT '微信 unionid',
  `username`          VARCHAR(50)  DEFAULT NULL COMMENT '用户名',
  `nickname`          VARCHAR(50)  DEFAULT NULL COMMENT '昵称',
  `phone`             VARCHAR(20)  DEFAULT NULL COMMENT '手机号',
  `email`             VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `password`          VARCHAR(255) DEFAULT NULL COMMENT '密码(bcrypt)',
  `avatar`            VARCHAR(500) DEFAULT NULL COMMENT '头像 URL',
  `gender`            TINYINT      NOT NULL DEFAULT 0 COMMENT '性别 0未知/1男/2女',
  `signature`         VARCHAR(255) DEFAULT NULL COMMENT '签名',
  `role`              ENUM('reader','author') NOT NULL DEFAULT 'reader' COMMENT '角色',
  `status`            TINYINT      NOT NULL DEFAULT 1 COMMENT '0禁用 1正常',
  `vip_expire_time`   DATETIME     DEFAULT NULL COMMENT 'VIP 过期时间',
  `total_consumption` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '累计消费',
  `last_login_at`     DATETIME     DEFAULT NULL COMMENT '最后登录',
  `created_at`        DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`        DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_wx_openid` (`wx_openid`),
  UNIQUE KEY `uk_username`  (`username`),
  UNIQUE KEY `uk_phone`     (`phone`),
  KEY `idx_role`   (`role`),
  KEY `idx_status` (`status`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- ============================================================
-- 2. admins 管理员表
-- ============================================================
DROP TABLE IF EXISTS `admins`;
CREATE TABLE `admins` (
  `id`             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username`       VARCHAR(50)  NOT NULL COMMENT '用户名',
  `password`       VARCHAR(255) NOT NULL COMMENT '密码 bcrypt',
  `nickname`       VARCHAR(50)  DEFAULT NULL COMMENT '昵称',
  `avatar`         VARCHAR(500) DEFAULT NULL COMMENT '头像',
  `role`           ENUM('super','normal') NOT NULL DEFAULT 'normal' COMMENT '角色',
  `status`         TINYINT      NOT NULL DEFAULT 1 COMMENT '0禁用 1正常',
  `last_login_at`  DATETIME     DEFAULT NULL,
  `last_login_ip`  VARCHAR(50)  DEFAULT NULL,
  `created_at`     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_role`   (`role`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员表';

-- ============================================================
-- 3. categories 分类表
-- ============================================================
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`       VARCHAR(50)  NOT NULL COMMENT '分类名',
  `icon`       VARCHAR(200) DEFAULT NULL COMMENT '图标 URL',
  `book_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name`     (`name`),
  KEY `idx_sort_order` (`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='小说分类表';

-- ============================================================
-- 4. tags 标签表
-- ============================================================
DROP TABLE IF EXISTS `tags`;
CREATE TABLE `tags` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`       VARCHAR(30)  NOT NULL,
  `color`      VARCHAR(20)  DEFAULT NULL,
  `is_hot`     TINYINT      NOT NULL DEFAULT 0,
  `book_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`),
  KEY `idx_is_hot` (`is_hot`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='标签表';

-- ============================================================
-- 5. books 小说表
-- ============================================================
DROP TABLE IF EXISTS `books`;
CREATE TABLE `books` (
  `id`              INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`           VARCHAR(100) NOT NULL,
  `author_id`       INT UNSIGNED NOT NULL,
  `category_id`     INT UNSIGNED NOT NULL,
  `cover_image`     VARCHAR(500) DEFAULT NULL,
  `description`     TEXT,
  `word_count`      INT UNSIGNED NOT NULL DEFAULT 0,
  `chapter_count`   INT UNSIGNED NOT NULL DEFAULT 0,
  `status`          ENUM('serializing','completed','paused') NOT NULL DEFAULT 'serializing',
  `is_recommended`  TINYINT      NOT NULL DEFAULT 0,
  `is_vip`          TINYINT      NOT NULL DEFAULT 0,
  `sort_weight`     INT          NOT NULL DEFAULT 0,
  `rating`          DECIMAL(2,1) NOT NULL DEFAULT 0.0,
  `view_count`      INT UNSIGNED NOT NULL DEFAULT 0,
  `like_count`      INT UNSIGNED NOT NULL DEFAULT 0,
  `created_at`      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_author_id`      (`author_id`),
  KEY `idx_category_id`    (`category_id`),
  KEY `idx_status`         (`status`),
  KEY `idx_is_recommended` (`is_recommended`),
  KEY `idx_view_count`     (`view_count`),
  KEY `idx_sort_weight`    (`sort_weight`),
  KEY `idx_created_at`     (`created_at`),
  KEY `idx_title`          (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='小说表';

-- ============================================================
-- 6. book_tags 小说-标签关联表
-- ============================================================
DROP TABLE IF EXISTS `book_tags`;
CREATE TABLE `book_tags` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `book_id`    INT UNSIGNED NOT NULL,
  `tag_id`     INT UNSIGNED NOT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_book_tag` (`book_id`,`tag_id`),
  KEY `idx_tag_id` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='小说-标签关联表';

-- ============================================================
-- 7. chapters 章节表
-- ============================================================
DROP TABLE IF EXISTS `chapters`;
CREATE TABLE `chapters` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `book_id`      INT UNSIGNED NOT NULL,
  `title`        VARCHAR(100) NOT NULL,
  `content`      LONGTEXT,
  `content_url`  VARCHAR(500) DEFAULT NULL COMMENT '章节正文 COS 访问地址',
  `content_key`  VARCHAR(500) DEFAULT NULL COMMENT '章节正文 COS 对象路径',
  `word_count`   INT UNSIGNED NOT NULL DEFAULT 0,
  `is_free`      TINYINT      NOT NULL DEFAULT 1,
  `is_published` TINYINT      NOT NULL DEFAULT 1,
  `sort_order`   INT          NOT NULL DEFAULT 0,
  `created_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_book_sort`     (`book_id`,`sort_order`),
  KEY `idx_is_published`  (`is_published`),
  KEY `idx_content_key`   (`content_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='章节表';

-- ============================================================
-- 8. bookshelves 书架表
-- ============================================================
DROP TABLE IF EXISTS `bookshelves`;
CREATE TABLE `bookshelves` (
  `id`             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`        INT UNSIGNED NOT NULL,
  `book_id`        INT UNSIGNED NOT NULL,
  `chapter_id`     INT UNSIGNED DEFAULT NULL,
  `read_progress`  INT UNSIGNED NOT NULL DEFAULT 0,
  `created_at`     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_book` (`user_id`,`book_id`),
  KEY `idx_book_id` (`book_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='书架表';

-- ============================================================
-- 9. comments 评论表
-- ============================================================
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments` (
  `id`             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`        INT UNSIGNED NOT NULL,
  `book_id`        INT UNSIGNED NOT NULL,
  `content`        TEXT NOT NULL,
  `rating`         TINYINT      DEFAULT NULL,
  `status`         TINYINT      NOT NULL DEFAULT 0 COMMENT '0待审 1通过 2拒绝',
  `audit_admin_id` INT UNSIGNED DEFAULT NULL,
  `audit_at`       DATETIME     DEFAULT NULL,
  `like_count`     INT UNSIGNED NOT NULL DEFAULT 0,
  `created_at`     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id`    (`user_id`),
  KEY `idx_book_id`    (`book_id`),
  KEY `idx_status`     (`status`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评论表';

-- ============================================================
-- 10. vip_plans VIP 套餐表
-- ============================================================
DROP TABLE IF EXISTS `vip_plans`;
CREATE TABLE `vip_plans` (
  `id`             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`           VARCHAR(50) NOT NULL,
  `code`           ENUM('monthly','quarterly','yearly','permanent') NOT NULL,
  `duration_days`  INT NOT NULL COMMENT '时长(天) -1 永久',
  `price`          DECIMAL(10,2) NOT NULL,
  `original_price` DECIMAL(10,2) NOT NULL,
  `benefits`       TEXT,
  `is_active`      TINYINT NOT NULL DEFAULT 1,
  `sort_order`     INT NOT NULL DEFAULT 0,
  `created_at`     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='VIP 套餐表';

-- ============================================================
-- 11. vip_orders 订单表
-- ============================================================
DROP TABLE IF EXISTS `vip_orders`;
CREATE TABLE `vip_orders` (
  `id`               INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_no`         VARCHAR(50) NOT NULL,
  `user_id`          INT UNSIGNED NOT NULL,
  `plan_id`          INT UNSIGNED NOT NULL,
  `plan_type`        ENUM('monthly','quarterly','yearly','permanent') NOT NULL,
  `amount`           DECIMAL(10,2) NOT NULL,
  `pay_method`       VARCHAR(20)   NOT NULL DEFAULT 'mock',
  `transaction_no`   VARCHAR(100) DEFAULT NULL,
  `status`           TINYINT NOT NULL DEFAULT 0 COMMENT '0待支付 1已支付 2已退款',
  `paid_at`          DATETIME DEFAULT NULL,
  `expire_at`        DATETIME DEFAULT NULL,
  `refund_at`        DATETIME DEFAULT NULL,
  `refund_admin_id`  INT UNSIGNED DEFAULT NULL,
  `created_at`       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_user_id`    (`user_id`),
  KEY `idx_plan_id`    (`plan_id`),
  KEY `idx_status`     (`status`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='VIP 订单表';

-- ============================================================
-- 12. notices 公告表
-- ============================================================
DROP TABLE IF EXISTS `notices`;
CREATE TABLE `notices` (
  `id`                 INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`              VARCHAR(100) NOT NULL,
  `content`            TEXT,
  `type`               ENUM('system','activity','update') NOT NULL DEFAULT 'system',
  `target`             ENUM('all','vip','reader','author') NOT NULL DEFAULT 'all',
  `status`             ENUM('draft','published','recalled') NOT NULL DEFAULT 'draft',
  `publish_at`         DATETIME DEFAULT NULL,
  `publisher_admin_id` INT UNSIGNED DEFAULT NULL,
  `created_at`         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_status`     (`status`),
  KEY `idx_publish_at` (`publish_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告表';

-- ============================================================
-- 13. messages 消息表
-- ============================================================
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    INT UNSIGNED NOT NULL,
  `notice_id`  INT UNSIGNED DEFAULT NULL,
  `type`       ENUM('system','interaction','subscription') NOT NULL DEFAULT 'system',
  `title`      VARCHAR(100) NOT NULL,
  `content`    TEXT,
  `is_read`    TINYINT NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_read`  (`user_id`,`is_read`),
  KEY `idx_notice_id`  (`notice_id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户消息表';

-- ============================================================
-- 14. banners 轮播图表
-- ============================================================
DROP TABLE IF EXISTS `banners`;
CREATE TABLE `banners` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`        VARCHAR(100) DEFAULT NULL,
  `image_url`    VARCHAR(500) NOT NULL,
  `link_type`    ENUM('book','external','none') NOT NULL DEFAULT 'none',
  `link_target`  VARCHAR(500) DEFAULT NULL,
  `book_id`      INT UNSIGNED DEFAULT NULL,
  `sort_order`   INT NOT NULL DEFAULT 0,
  `start_time`   DATETIME DEFAULT NULL,
  `end_time`     DATETIME DEFAULT NULL,
  `is_active`    TINYINT NOT NULL DEFAULT 1,
  `created_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_is_active`  (`is_active`),
  KEY `idx_sort_order` (`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图表';

-- ============================================================
-- 15. booklists 推荐书单表
-- ============================================================
DROP TABLE IF EXISTS `booklist_books`;
DROP TABLE IF EXISTS `booklists`;
CREATE TABLE `booklists` (
  `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`         VARCHAR(100) NOT NULL,
  `description`   VARCHAR(255) DEFAULT NULL,
  `cover_image`   VARCHAR(500) DEFAULT NULL,
  `type`          ENUM('hot','official','user') NOT NULL DEFAULT 'official',
  `collect_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `sort_order`    INT NOT NULL DEFAULT 0,
  `is_active`     TINYINT(1) NOT NULL DEFAULT 1,
  `created_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_type` (`type`),
  KEY `idx_active_sort` (`is_active`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='推荐书单表';

CREATE TABLE `booklist_books` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `booklist_id` INT UNSIGNED NOT NULL,
  `book_id`     INT UNSIGNED NOT NULL,
  `sort_order`  INT NOT NULL DEFAULT 0,
  `created_at`  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_booklist_book` (`booklist_id`,`book_id`),
  KEY `idx_booklist_sort` (`booklist_id`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='书单书籍关联表';

-- ============================================================
-- 16. read_history 阅读历史表
-- ============================================================
DROP TABLE IF EXISTS `read_history`;
CREATE TABLE `read_history` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    INT UNSIGNED NOT NULL,
  `book_id`    INT UNSIGNED NOT NULL,
  `chapter_id` INT UNSIGNED DEFAULT NULL,
  `read_time`  INT UNSIGNED NOT NULL DEFAULT 0,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_book`   (`user_id`,`book_id`),
  KEY `idx_created_at`  (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='阅读历史表';

-- ============================================================
-- 17. admin_logs 操作日志表
-- ============================================================
-- 17. book_favorites 用户收藏表
-- ============================================================
DROP TABLE IF EXISTS `book_favorites`;
CREATE TABLE `book_favorites` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    INT UNSIGNED NOT NULL,
  `book_id`    INT UNSIGNED NOT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_book` (`user_id`,`book_id`),
  KEY `idx_book_id` (`book_id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户收藏表';

-- ============================================================
-- 18. download_tasks 离线下载任务表
-- ============================================================
DROP TABLE IF EXISTS `download_tasks`;
CREATE TABLE `download_tasks` (
  `id`         INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    INT UNSIGNED NOT NULL,
  `book_id`    INT UNSIGNED NOT NULL,
  `chapter_id` INT UNSIGNED DEFAULT NULL,
  `status`     ENUM('pending','ready','failed') NOT NULL DEFAULT 'ready',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_chapter` (`user_id`,`chapter_id`),
  KEY `idx_user_book` (`user_id`,`book_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='离线下载任务表';

-- ============================================================
-- 19. feedbacks 用户反馈表
-- ============================================================
DROP TABLE IF EXISTS `feedbacks`;
CREATE TABLE `feedbacks` (
  `id`               INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`          INT UNSIGNED DEFAULT NULL,
  `type`             VARCHAR(30) NOT NULL DEFAULT 'advice',
  `title`            VARCHAR(100) NOT NULL,
  `content`          TEXT NOT NULL,
  `contact`          VARCHAR(100) DEFAULT NULL,
  `status`           ENUM('pending','processing','resolved','closed') NOT NULL DEFAULT 'pending',
  `reply`            TEXT DEFAULT NULL,
  `handler_admin_id` INT UNSIGNED DEFAULT NULL,
  `handled_at`       DATETIME DEFAULT NULL,
  `created_at`       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户反馈表';

-- ============================================================
-- 20. admin_logs 操作日志表
-- ============================================================
DROP TABLE IF EXISTS `admin_logs`;
CREATE TABLE `admin_logs` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `admin_id`     INT UNSIGNED NOT NULL,
  `action`       VARCHAR(50)  NOT NULL,
  `module`       VARCHAR(50)  NOT NULL,
  `description`  VARCHAR(500) DEFAULT NULL,
  `target_type`  VARCHAR(50)  DEFAULT NULL,
  `target_id`    INT UNSIGNED DEFAULT NULL,
  `ip`           VARCHAR(50)  DEFAULT NULL,
  `user_agent`   VARCHAR(500) DEFAULT NULL,
  `created_at`   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_admin_id`   (`admin_id`),
  KEY `idx_module`     (`module`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员操作日志';

-- ============================================================
-- 18. login_logs 登录日志表
-- ============================================================
DROP TABLE IF EXISTS `login_logs`;
CREATE TABLE `login_logs` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `admin_id`    INT UNSIGNED DEFAULT NULL,
  `username`    VARCHAR(50)  DEFAULT NULL,
  `ip`          VARCHAR(50)  DEFAULT NULL,
  `user_agent`  VARCHAR(500) DEFAULT NULL,
  `status`      TINYINT      NOT NULL DEFAULT 1 COMMENT '1成功 0失败',
  `fail_reason` VARCHAR(255) DEFAULT NULL,
  `created_at`  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_admin_id`   (`admin_id`),
  KEY `idx_created_at` (`created_at`),
  KEY `idx_status`     (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='登录日志';

-- ============================================================
-- 19. system_settings 系统设置表
-- ============================================================
DROP TABLE IF EXISTS `system_settings`;
CREATE TABLE `system_settings` (
  `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `setting_key`   VARCHAR(100) NOT NULL,
  `setting_value` TEXT,
  `setting_group` VARCHAR(50)  NOT NULL DEFAULT 'basic',
  `description`   VARCHAR(255) DEFAULT NULL,
  `created_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_setting_key` (`setting_key`),
  KEY `idx_setting_group` (`setting_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统设置表';

SET FOREIGN_KEY_CHECKS = 1;
