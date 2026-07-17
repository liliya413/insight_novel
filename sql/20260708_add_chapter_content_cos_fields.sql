USE `novel_db`;

-- 为章节表增加 COS 正文存储字段，保留旧 content 字段作为历史数据兜底。
ALTER TABLE `chapters`
  ADD COLUMN `content_url` VARCHAR(500) NULL DEFAULT NULL COMMENT '章节正文 COS 访问地址' AFTER `content`,
  ADD COLUMN `content_key` VARCHAR(500) NULL DEFAULT NULL COMMENT '章节正文 COS 对象路径' AFTER `content_url`,
  ADD KEY `idx_content_key` (`content_key`);
