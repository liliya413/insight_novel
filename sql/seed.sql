-- ============================================================
-- 星见小说 - 种子数据脚本
-- 版本: v1.0  更新日期: 2026-06-18
-- 包含：默认管理员、分类、标签、VIP 套餐、系统设置
-- 注意：密码 123456 / operator123 已 bcrypt(cost=10) 加密
-- ============================================================

USE `novel_db`;
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

-- ============================================================
-- admins 管理员（默认账号）
-- 密码 123456      -> $2b$10$OkyDoGG0qhhNy9Sb/yxcQ.XFjAGTnFi4qf0bGKrl5uaMMEyNASOqi
-- 密码 operator123 -> $2b$10$3O6xiKbmhP6h3Xh0uGzWNeT4w0WqB1XDlj5tDfYS3TI3SMNlNqK3K
-- ============================================================
INSERT INTO `admins` (`username`,`password`,`nickname`,`avatar`,`role`,`status`)
VALUES
('admin',    '$2b$10$OkyDoGG0qhhNy9Sb/yxcQ.XFjAGTnFi4qf0bGKrl5uaMMEyNASOqi', '超级管理员', NULL, 'super',  1),
('operator', '$2b$10$3O6xiKbmhP6h3Xh0uGzWNeT4w0WqB1XDlj5tDfYS3TI3SMNlNqK3K', '运营管理员', NULL, 'normal', 1);

-- ============================================================
-- categories 小说分类
-- ============================================================
INSERT INTO `categories` (`name`,`icon`,`book_count`,`sort_order`) VALUES
('玄幻', NULL, 0, 1),
('奇幻', NULL, 0, 2),
('武侠', NULL, 0, 3),
('仙侠', NULL, 0, 4),
('都市', NULL, 0, 5),
('历史', NULL, 0, 6),
('游戏', NULL, 0, 7),
('科幻', NULL, 0, 8);

-- ============================================================
-- tags 标签（is_hot=1 为热门）
-- ============================================================
INSERT INTO `tags` (`name`,`color`,`is_hot`,`sort_order`) VALUES
('热血',     '#f5222d', 1, 1),
('爽文',     '#fa541c', 1, 2),
('重生',     '#fa8c16', 1, 3),
('系统流',   '#faad14', 1, 4),
('修仙',     '#52c41a', 1, 5),
('都市异能', '#13c2c2', 1, 6),
('末日',     '#1890ff', 1, 7),
('群像',     '#722ed1', 1, 8),
('校园',     '#eb2f96', 0, 9),
('悬疑',     '#595959', 0, 10),
('军事',     '#389e0d', 0, 11),
('言情',     '#c41d7f', 0, 12);

-- ============================================================
-- vip_plans VIP 套餐
-- ============================================================
INSERT INTO `vip_plans` (`name`,`code`,`duration_days`,`price`,`original_price`,`benefits`,`is_active`,`sort_order`) VALUES
('月度会员', 'monthly',    30,   18.00,  28.00, '免费阅读全部付费章节 / 专属书签 / 离线缓存',                  1, 1),
('季度会员', 'quarterly',  90,   45.00,  84.00, '免费阅读全部付费章节 / 专属书签 / 离线缓存 / 季度礼包',        1, 2),
('年度会员', 'yearly',    365,  168.00, 336.00, '免费阅读全部付费章节 / 专属书签 / 离线缓存 / 年度专属周边',    1, 3),
('永久会员', 'permanent',  -1,  288.00, 588.00, '一次开通 终身免费阅读 / 全部增值权益',                          1, 4);

-- ============================================================
-- system_settings 系统设置默认值
-- ============================================================
INSERT INTO `system_settings` (`setting_key`,`setting_value`,`setting_group`,`description`) VALUES
('site_name',          '星见小说',            'basic',    '站点名称'),
('site_logo',          '/uploads/logo.png',   'basic',    '站点 Logo'),
('site_description',   '网络小说阅读平台',     'basic',    '站点描述'),
('icp_no',             '',                    'basic',    'ICP 备案号'),
('service_phone',      '',                    'basic',    '客服电话'),
('user_agreement_url', '',                    'basic',    '用户协议地址'),
('privacy_policy_url', '',                    'basic',    '隐私政策地址'),
('about_us',           '',                    'basic',    '关于我们'),
('home_channels',      '推荐,男生,女生,出版', 'operation','小程序首页频道，英文逗号分隔'),
('hot_search_keywords','玄幻,修仙,都市,系统,重生,末日,女频,完本', 'operation','热门搜索词，英文逗号分隔'),
('free_chapter_count', '5',                   'business', '默认免费章节数'),
('comment_audit',      '1',                   'business', '评论是否先审后发 1是 0否'),
('register_open',      '1',                   'business', '是否开放注册 1是 0否'),
('wx_pay_enabled',     '0',                   'payment',  '微信支付是否启用 1是 0否');

-- ============================================================
-- 示例公告（草稿状态，便于后台调试）
-- ============================================================
INSERT INTO `notices` (`title`,`content`,`type`,`target`,`status`,`publisher_admin_id`) VALUES
('欢迎使用墨语小说', '<p>欢迎来到墨语小说平台，海量好书等你来读。</p>', 'system', 'all', 'draft', 1);
