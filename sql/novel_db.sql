/*
 Navicat Premium Data Transfer

 Source Server         : dm
 Source Server Type    : MySQL
 Source Server Version : 80045
 Source Host           : localhost:3306
 Source Schema         : novel_db

 Target Server Type    : MySQL
 Target Server Version : 80045
 File Encoding         : 65001

 Date: 09/07/2026 10:02:08
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin_logs
-- ----------------------------
DROP TABLE IF EXISTS `admin_logs`;
CREATE TABLE `admin_logs`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `admin_id` int(0) UNSIGNED NOT NULL,
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `target_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `target_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_admin_id`(`admin_id`) USING BTREE,
  INDEX `idx_module`(`module`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 76 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员操作日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_logs
-- ----------------------------
INSERT INTO `admin_logs` VALUES (1, 7, 'logout', 'auth', '管理员退出', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-26 13:35:45');
INSERT INTO `admin_logs` VALUES (2, 7, 'logout', 'auth', '管理员退出', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-26 14:24:56');
INSERT INTO `admin_logs` VALUES (3, 7, 'update', 'auth', '更新资料', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 13:34:49');
INSERT INTO `admin_logs` VALUES (4, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 15:22:39');
INSERT INTO `admin_logs` VALUES (5, 7, 'update', 'banner', '更新轮播', NULL, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:05:45');
INSERT INTO `admin_logs` VALUES (6, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:10:10');
INSERT INTO `admin_logs` VALUES (7, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:10:51');
INSERT INTO `admin_logs` VALUES (8, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:11:35');
INSERT INTO `admin_logs` VALUES (9, 7, 'update', 'banner', '更新轮播', NULL, 4, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:11:51');
INSERT INTO `admin_logs` VALUES (10, 7, 'update', 'banner', '更新轮播', NULL, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:12:06');
INSERT INTO `admin_logs` VALUES (11, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:12:33');
INSERT INTO `admin_logs` VALUES (12, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:13:09');
INSERT INTO `admin_logs` VALUES (13, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:13:43');
INSERT INTO `admin_logs` VALUES (14, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:14:15');
INSERT INTO `admin_logs` VALUES (15, 7, 'create', 'banner', '新增轮播', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:14:51');
INSERT INTO `admin_logs` VALUES (16, 7, 'update', 'banner', '更新轮播', NULL, 8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:15:00');
INSERT INTO `admin_logs` VALUES (17, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:40:10');
INSERT INTO `admin_logs` VALUES (18, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:46:50');
INSERT INTO `admin_logs` VALUES (19, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 17:59:32');
INSERT INTO `admin_logs` VALUES (20, 7, 'update', 'book', '更新小说', NULL, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:10:08');
INSERT INTO `admin_logs` VALUES (21, 7, 'update', 'book', '更新小说', NULL, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:10:19');
INSERT INTO `admin_logs` VALUES (22, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:18:41');
INSERT INTO `admin_logs` VALUES (23, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:18:41');
INSERT INTO `admin_logs` VALUES (24, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:18:42');
INSERT INTO `admin_logs` VALUES (25, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:18:42');
INSERT INTO `admin_logs` VALUES (26, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:18:43');
INSERT INTO `admin_logs` VALUES (27, 7, 'update', 'chapter', '更新章节', NULL, 341, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:20:39');
INSERT INTO `admin_logs` VALUES (28, 7, 'delete', 'user', '删除用户', NULL, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:21:55');
INSERT INTO `admin_logs` VALUES (29, 7, 'delete', 'user', '删除用户', NULL, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:22:00');
INSERT INTO `admin_logs` VALUES (30, 7, 'delete', 'user', '删除用户', NULL, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-27 18:22:03');
INSERT INTO `admin_logs` VALUES (31, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 09:55:03');
INSERT INTO `admin_logs` VALUES (32, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 09:56:23');
INSERT INTO `admin_logs` VALUES (33, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 09:58:18');
INSERT INTO `admin_logs` VALUES (34, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 09:59:37');
INSERT INTO `admin_logs` VALUES (35, 7, 'update', 'book', '更新小说', NULL, 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 09:59:49');
INSERT INTO `admin_logs` VALUES (36, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:02:17');
INSERT INTO `admin_logs` VALUES (37, 7, 'create', 'book', '新增小说', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:04:19');
INSERT INTO `admin_logs` VALUES (38, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:08:27');
INSERT INTO `admin_logs` VALUES (39, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:08:28');
INSERT INTO `admin_logs` VALUES (40, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:08:28');
INSERT INTO `admin_logs` VALUES (41, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:08:28');
INSERT INTO `admin_logs` VALUES (42, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:12:35');
INSERT INTO `admin_logs` VALUES (43, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:12:36');
INSERT INTO `admin_logs` VALUES (44, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:13:05');
INSERT INTO `admin_logs` VALUES (45, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:13:06');
INSERT INTO `admin_logs` VALUES (46, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:13:06');
INSERT INTO `admin_logs` VALUES (47, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:18:24');
INSERT INTO `admin_logs` VALUES (48, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:18:57');
INSERT INTO `admin_logs` VALUES (49, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:18:58');
INSERT INTO `admin_logs` VALUES (50, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:18:58');
INSERT INTO `admin_logs` VALUES (51, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:19:19');
INSERT INTO `admin_logs` VALUES (52, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:19:20');
INSERT INTO `admin_logs` VALUES (53, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:19:20');
INSERT INTO `admin_logs` VALUES (54, 7, 'update', 'settings', '更新系统设置', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:39:58');
INSERT INTO `admin_logs` VALUES (55, 7, 'update', 'notice', '更新公告', NULL, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:42:22');
INSERT INTO `admin_logs` VALUES (56, 7, 'update', 'category', '更新分类', NULL, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:51:19');
INSERT INTO `admin_logs` VALUES (57, 7, 'update', 'category', '更新分类', NULL, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:51:46');
INSERT INTO `admin_logs` VALUES (58, 7, 'update', 'category', '更新分类', NULL, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:51:54');
INSERT INTO `admin_logs` VALUES (59, 7, 'update', 'category', '更新分类', NULL, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:52:10');
INSERT INTO `admin_logs` VALUES (60, 7, 'update', 'category', '更新分类', NULL, 4, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:52:18');
INSERT INTO `admin_logs` VALUES (61, 7, 'update', 'category', '更新分类', NULL, 5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:52:29');
INSERT INTO `admin_logs` VALUES (62, 7, 'update', 'category', '更新分类', NULL, 6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:52:36');
INSERT INTO `admin_logs` VALUES (63, 7, 'update', 'category', '更新分类', NULL, 7, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:52:44');
INSERT INTO `admin_logs` VALUES (64, 7, 'update', 'category', '更新分类', NULL, 8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 10:52:51');
INSERT INTO `admin_logs` VALUES (65, 7, 'delete', 'user', '删除用户', NULL, 10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 18:15:26');
INSERT INTO `admin_logs` VALUES (66, 7, 'delete', 'user', '删除用户', NULL, 11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 18:15:30');
INSERT INTO `admin_logs` VALUES (67, 7, 'delete', 'user', '删除用户', NULL, 12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-06-29 18:15:32');
INSERT INTO `admin_logs` VALUES (68, 7, 'update', 'home-config', '更新首页推荐位', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 11:24:35');
INSERT INTO `admin_logs` VALUES (69, 7, 'update', 'home-config', '更新首页推荐位', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 11:24:59');
INSERT INTO `admin_logs` VALUES (70, 7, 'update', 'home-config', '更新首页推荐位', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 11:26:46');
INSERT INTO `admin_logs` VALUES (71, 7, 'update', 'home-config', '更新首页推荐位', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 11:30:03');
INSERT INTO `admin_logs` VALUES (72, 7, 'update', 'home-config', '更新频道配置', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-01 13:33:17');
INSERT INTO `admin_logs` VALUES (73, 7, 'audit', 'comment', '审核评论', NULL, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-04 11:39:25');
INSERT INTO `admin_logs` VALUES (74, 7, 'audit', 'comment', '审核评论', NULL, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-04 11:39:26');
INSERT INTO `admin_logs` VALUES (75, 7, 'audit', 'comment', '审核评论', NULL, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-04 11:39:27');
INSERT INTO `admin_logs` VALUES (76, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:23:38');
INSERT INTO `admin_logs` VALUES (77, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:23:54');
INSERT INTO `admin_logs` VALUES (78, 7, 'create', 'chapter', '批量导入章节', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', '2026-07-08 14:23:58');

-- ----------------------------
-- Table structure for admins
-- ----------------------------
DROP TABLE IF EXISTS `admins`;
CREATE TABLE `admins`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码 bcrypt',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` enum('super','normal') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal' COMMENT '角色',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '0禁用 1正常',
  `last_login_at` datetime(0) NULL DEFAULT NULL,
  `last_login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username`) USING BTREE,
  INDEX `idx_role`(`role`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admins
-- ----------------------------
INSERT INTO `admins` VALUES (2, 'operator', '$2b$10$3O6xiKbmhP6h3Xh0uGzWNeT4w0WqB1XDlj5tDfYS3TI3SMNlNqK3K', '运营管理员', NULL, 'normal', 1, NULL, NULL, '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `admins` VALUES (7, 'admin', '$2b$10$OkyDoGG0qhhNy9Sb/yxcQ.XFjAGTnFi4qf0bGKrl5uaMMEyNASOqi', 'sunshine', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/avatar/1782538480861_416217.png', 'super', 1, '2026-07-08 14:22:36', '::1', '2026-06-25 16:13:50', '2026-07-08 14:22:36');

-- ----------------------------
-- Table structure for banners
-- ----------------------------
DROP TABLE IF EXISTS `banners`;
CREATE TABLE `banners`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_type` enum('book','external','none') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `link_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `book_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `start_time` datetime(0) NULL DEFAULT NULL,
  `end_time` datetime(0) NULL DEFAULT NULL,
  `is_active` tinyint(0) NOT NULL DEFAULT 1,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_is_active`(`is_active`) USING BTREE,
  INDEX `idx_sort_order`(`sort_order`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '轮播图表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banners
-- ----------------------------
INSERT INTO `banners` VALUES (1, '斗罗大陆', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782544915446_168541.png', 'book', NULL, NULL, 1, '2026-06-26 17:05:14', '2026-07-17 17:09:33', 1, '2026-06-27 15:22:39', '2026-06-27 15:22:39');
INSERT INTO `banners` VALUES (2, '全职高手', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551367611_4683.png', 'book', NULL, NULL, 11, '2026-06-27 21:09:58', '2026-07-25 17:10:06', 1, '2026-06-27 17:10:10', '2026-06-27 17:10:10');
INSERT INTO `banners` VALUES (3, '雪鹰领主', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551420508_616325.png', 'book', NULL, NULL, 2, '2026-06-27 17:15:40', '2026-08-28 17:10:44', 1, '2026-06-27 17:10:51', '2026-06-27 17:10:51');
INSERT INTO `banners` VALUES (4, '遮天', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551466412_174702.png', 'book', NULL, NULL, 34, '2026-06-27 17:11:01', '2026-09-25 17:11:31', 1, '2026-06-27 17:11:35', '2026-06-27 17:11:35');
INSERT INTO `banners` VALUES (5, '凡人修仙传', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551532266_844543.png', 'book', NULL, NULL, 2, '2026-06-27 17:12:25', '2026-09-25 17:12:30', 1, '2026-06-27 17:12:33', '2026-06-27 17:12:33');
INSERT INTO `banners` VALUES (6, '庆余年', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551561639_680679.png', 'book', NULL, NULL, 4, '2026-06-27 10:12:55', '2026-08-30 17:13:04', 1, '2026-06-27 17:13:09', '2026-06-27 17:13:09');
INSERT INTO `banners` VALUES (7, '舞动武动乾坤', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551595495_610959.png', 'book', NULL, NULL, 12, '2026-06-27 17:13:34', '2026-09-26 17:13:39', 1, '2026-06-27 17:13:43', '2026-06-27 17:13:43');
INSERT INTO `banners` VALUES (8, '诛仙', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551630001_556784.png', 'book', NULL, NULL, 3, '2026-06-27 09:14:06', '2026-07-31 17:14:11', 1, '2026-06-27 17:14:15', '2026-06-27 17:14:15');
INSERT INTO `banners` VALUES (9, '将夜', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/banner/1782551660966_157679.png', 'book', NULL, NULL, 3, '2026-06-27 11:14:39', '2026-08-29 17:14:47', 1, '2026-06-27 17:14:51', '2026-06-27 17:14:51');

-- ----------------------------
-- Table structure for book_favorites
-- ----------------------------
DROP TABLE IF EXISTS `book_favorites`;
CREATE TABLE `book_favorites`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(0) UNSIGNED NOT NULL,
  `book_id` int(0) UNSIGNED NOT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_book`(`user_id`, `book_id`) USING BTREE,
  INDEX `idx_book_id`(`book_id`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book_favorites
-- ----------------------------
INSERT INTO `book_favorites` VALUES (1, 13, 7, '2026-07-06 15:13:04');

-- ----------------------------
-- Table structure for book_tags
-- ----------------------------
DROP TABLE IF EXISTS `book_tags`;
CREATE TABLE `book_tags`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `book_id` int(0) UNSIGNED NOT NULL,
  `tag_id` int(0) UNSIGNED NOT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_book_tag`(`book_id`, `tag_id`) USING BTREE,
  INDEX `idx_tag_id`(`tag_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '小说-标签关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book_tags
-- ----------------------------
INSERT INTO `book_tags` VALUES (5, 2, 5, '2026-06-27 18:10:08');
INSERT INTO `book_tags` VALUES (6, 2, 12, '2026-06-27 18:10:08');
INSERT INTO `book_tags` VALUES (7, 1, 1, '2026-06-27 18:10:19');
INSERT INTO `book_tags` VALUES (8, 1, 3, '2026-06-27 18:10:19');
INSERT INTO `book_tags` VALUES (9, 3, 1, '2026-06-29 09:55:03');
INSERT INTO `book_tags` VALUES (10, 3, 12, '2026-06-29 09:55:03');
INSERT INTO `book_tags` VALUES (11, 4, 6, '2026-06-29 09:56:23');
INSERT INTO `book_tags` VALUES (12, 4, 1, '2026-06-29 09:56:23');
INSERT INTO `book_tags` VALUES (13, 5, 1, '2026-06-29 09:58:18');
INSERT INTO `book_tags` VALUES (14, 5, 12, '2026-06-29 09:58:18');
INSERT INTO `book_tags` VALUES (15, 5, 10, '2026-06-29 09:58:18');
INSERT INTO `book_tags` VALUES (18, 6, 1, '2026-06-29 09:59:49');
INSERT INTO `book_tags` VALUES (19, 6, 12, '2026-06-29 09:59:49');
INSERT INTO `book_tags` VALUES (20, 7, 1, '2026-06-29 10:02:17');
INSERT INTO `book_tags` VALUES (21, 7, 5, '2026-06-29 10:02:17');
INSERT INTO `book_tags` VALUES (22, 7, 12, '2026-06-29 10:02:17');
INSERT INTO `book_tags` VALUES (23, 8, 1, '2026-06-29 10:04:19');
INSERT INTO `book_tags` VALUES (24, 8, 12, '2026-06-29 10:04:19');

-- ----------------------------
-- Table structure for booklist_books
-- ----------------------------
DROP TABLE IF EXISTS `booklist_books`;
CREATE TABLE `booklist_books`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `booklist_id` int(0) UNSIGNED NOT NULL,
  `book_id` int(0) UNSIGNED NOT NULL,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_booklist_book`(`booklist_id`, `book_id`) USING BTREE,
  INDEX `idx_booklist_sort`(`booklist_id`, `sort_order`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '书单书籍关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of booklist_books
-- ----------------------------

-- ----------------------------
-- Table structure for booklists
-- ----------------------------
DROP TABLE IF EXISTS `booklists`;
CREATE TABLE `booklists`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `type` enum('hot','official','user') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'official',
  `collect_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_type`(`type`) USING BTREE,
  INDEX `idx_active_sort`(`is_active`, `sort_order`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '推荐书单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of booklists
-- ----------------------------

-- ----------------------------
-- Table structure for books
-- ----------------------------
DROP TABLE IF EXISTS `books`;
CREATE TABLE `books`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_id` int(0) UNSIGNED NOT NULL,
  `category_id` int(0) UNSIGNED NOT NULL,
  `cover_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `word_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `chapter_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('serializing','completed','paused') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'serializing',
  `is_recommended` tinyint(0) NOT NULL DEFAULT 0,
  `is_vip` tinyint(0) NOT NULL DEFAULT 0,
  `sort_weight` int(0) NOT NULL DEFAULT 0,
  `rating` decimal(2, 1) NOT NULL,
  `view_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `like_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_author_id`(`author_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE,
  INDEX `idx_is_recommended`(`is_recommended`) USING BTREE,
  INDEX `idx_view_count`(`view_count`) USING BTREE,
  INDEX `idx_sort_weight`(`sort_weight`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE,
  INDEX `idx_title`(`title`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '小说表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of books
-- ----------------------------
INSERT INTO `books` VALUES (1, '斗罗大陆', 5, 1, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260627/1782553087379_45587.jpg', '唐门外门弟子唐三，因偷学内门绝学为唐门所不容，跳崖明志时却发现没有死，反而以另外一个身份来到了另一个世界，一个属于武魂的世界，名叫斗罗大陆。这里没有魔法，没有斗气，没有武术，却有神奇的武魂。这里的每个人，在自己六岁的时候，都会在武魂殿中令武魂觉醒。武魂有动物，有植物，有器物，武魂可以辅助人们的日常生活。而其中一些特别出色的武魂却可以用来修炼并进行战斗，这个职业，是斗罗大陆上最为强大也是最荣耀的职业——魂师!\n当唐门暗器来到斗罗大陆，当唐三武魂觉醒，他能否在这片武魂的世界再铸唐门的辉煌？他能否成为这个世界的主宰：神?', 2850943, 338, 'serializing', 1, 1, 1, 0.0, 0, 0, '2026-06-27 17:40:10', '2026-06-27 18:10:19');
INSERT INTO `books` VALUES (2, '凡人修仙传', 4, 2, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260627/1782553992872_390229.jpg', '《凡人修仙传》是一部长篇仙侠网络小说。小说讲述了普通的山村穷小子韩立， 偶然跨入江湖小门派七玄门， 成了一名记名弟子。他身份低微、资质平庸，本没有出人头地的机会。修真世界尔虞我诈、 弱肉强食， 大道漫漫， 一路凶险。韩立为人意志坚定，行事缜密，不好面子，不逞英雄，见机行事，进退有据，才得以在修真世界中生存。他在机缘巧合下得到神秘逆天小瓶， 依靠自身努力和智慧， 再加上逆天小瓶的辅助，打破桎梏，克服自身的种种缺陷，经受住敌人和天地的考验，最终百炼成仙。', 7163103, 2452, 'serializing', 1, 1, 2, 0.0, 1, 0, '2026-06-27 17:59:32', '2026-06-30 12:12:58');
INSERT INTO `books` VALUES (3, '斗破苍穹', 6, 1, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260629/1782697958640_130446.jpg', '这里是属于斗气的世界，没有花俏艳丽的魔法，有的，仅仅是繁衍到巅峰的斗气！\n主角萧炎，原是萧家历史上空前绝后的斗气修炼天才，4岁就开始修炼斗之气，10岁拥有了九段斗之气，11岁凝聚斗之气旋，一跃成为家族百年来最年轻的斗者。然而在12岁那年，他却“丧失”了修炼能力，并且斗气逐渐减少，直至三段斗之气。整整三年多时间，家族冷落，旁人轻视，被未婚妻退婚……种种打击接踵而至 [1]。\n就在他即将绝望的时候，一缕灵魂从他手上的戒指里浮现，一扇全新的大门在面前开启！萧炎重新成为家族年轻一辈中的佼佼者，受到众人的仰慕，他却不满足于此。为了一雪退婚带来的耻辱，萧炎来到了魔兽山脉，在药老的帮助下，为了进一步提升自己的修为，在魔兽山脉，他结识了小医仙，云芝（云岚宗宗主云韵）等人，他发现自己面向的世界更加宽广了。\n三十年河东，三十年河西，莫欺少年穷！ 年仅15岁的萧家废物，于此地，立下了誓言，从今以后便一步步走向斗气大陆巅峰！\n经历了一系列的磨练：收异火，寻宝物，炼丹药，斗魂族。\n最终成为斗帝，为解开斗帝失踪之谜而前往大千世界 [1]。', 5139049, 1648, 'serializing', 1, 1, 3, 0.0, 1, 0, '2026-06-29 09:55:03', '2026-07-04 11:09:58');
INSERT INTO `books` VALUES (4, '全职高手', 7, 7, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260629/1782698112586_383444.jpg', '网游荣耀中被誉为教科书级别的顶尖高手叶修，因为种种原因遭到俱乐部的驱逐，离开职业圈的他栖身于一家网吧成了一个小小的网管，但是，拥有十年游戏经验的他，在荣耀新开的第十区重新投入了游戏，带着往昔的回忆和一把由苏沐秋制作的、却因游戏版本更新被迫搁置的银武千机伞，开始了重返巅峰之路。 ', 5264235, 1406, 'serializing', 1, 1, 4, 0.0, 3, 0, '2026-06-29 09:56:23', '2026-07-04 11:35:54');
INSERT INTO `books` VALUES (5, '庆余年', 8, 2, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260629/1782698200143_240085.jpg', '《庆余年》于2007年在起点中文网开始连载，历时两年完成，全书共380多万字（后修订版近400万字） [13] [15]。小说的世界观设定被揭示为故事发生在异常惨烈的核战争之后的久远未来，核辐射让人类拥有了强横的武力，但也使其文明发展被困在封建时代。主角范闲及其母亲叶轻眉是来自史前文明的穿越者，而“神庙”实为保存史前文明的军事博物馆 [13] [26]。\n在创作灵感上，作者猫腻借鉴了日本奇幻小说《十二国记》的国名设定，以及中国古典名著《红楼梦》中巧姐的曲子《留余庆》，书名即源于此。小说诞生于经济上行的2007年，作者猫腻（生于1977年）在创作中试图超越一般的“爽文”，追求人文关怀与理想主义情怀。在写到小说中涉及《沁园春·雪》的章节时，恰逢其三十岁而立之年，作者借此吐露了个人心迹。此外，小说中监察院的碑文等内容也体现了对现代平等、法治观念的思考', 3457960, 747, 'serializing', 1, 1, 0, 0.0, 0, 0, '2026-06-29 09:58:18', '2026-06-29 10:12:36');
INSERT INTO `books` VALUES (6, '武动乾坤', 6, 1, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260629/1782698307458_118729.jpg', '修炼一途，乃窃阴阳，夺造化，转涅盘，握生死，掌轮回。\n武之极，破苍穹，动乾坤！', 3876549, 1312, 'serializing', 1, 1, 6, 0.0, 2, 0, '2026-06-29 09:59:37', '2026-07-01 14:45:22');
INSERT INTO `books` VALUES (7, '青云志', 9, 4, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260629/1782698400821_466270.jpg', '草庙村普通少年张小凡在机缘巧合下认识了天音寺高僧普智，普智临终前将天音寺不外传的真法“大梵般若”传授给小凡，希望能在张小凡身上圆自己佛道双修、参透生死的梦想，并将至凶法宝噬血珠交给张小凡，嘱咐他将之丢弃在无人之地。后来草庙村惨遭被噬血珠控制迷失心智的普智血腥屠杀，张小凡和林惊羽被名门正派青云门收留。资质普通的张小凡进入“大竹峰”后，由于佛道双修的冲突原因，前三年修行进展缓慢，之后才逐渐突破藩篱。在一次后山伐竹的过程中，为追一只三眼灵猴，张小凡意外将噬血珠与摄魂棒以自身精血炼成只属于自己的特殊法宝——噬魂棒（烧火棍）。\n在此后青云的“七脉会武”中，最不被看好的张小凡凭运气和“烧火棍”的邪气，竟然进入前四，达到了“大竹峰”有史以来的最好成绩。在比武中，他邂逅了小竹峰中冷艳绝俗的陆雪琪并败在她手下。后来，比试前四名（齐昊、陆雪琪、曾书书、张小凡）下山去空桑山调查魔教异常之事，小凡于河阳城山海苑中认识魔教鬼王宗宗主女儿碧瑶。\n在空桑山调查中小凡、雪琪等人于魔教炼血堂年老大等人战斗，小凡二人落入死灵渊，在危急时两人不离不弃，互生情愫，后被黑水玄蛇打散。张小凡遇到碧瑶后二人落入滴血洞，在洞中小凡习得了天书真法第一卷总纲。\n在第一次正魔大战之中，困扰小凡多年的草庙村血案真相大白，小凡伤心激愤，道玄真人恐张小凡投身魔教，以诛仙剑欲将张小凡除之，危急关头碧瑶以痴情咒为他挡下诛仙剑阵，魂飞魄散。\n青云之变后，因草庙村惨案真相及碧瑶舍身挡剑之故，张小凡叛出青云门加入魔教鬼王宗，化名“鬼厉”，从此性格大变，冷漠嗜血，杀伐决断，毫不留情。\n十年间，经鬼王传授其天书真法第二卷，同时修行大梵般若与太极玄清道功法，昼夜苦修精进，道行突飞猛进，一日千里，佛、道、魔三修大成。并得鬼王宗主万人往将平生所学、兵法韬略、策谋决断，倾囊相授，更在鬼王宗学习不少知识。并成为鬼王宗副宗主，人称“血公子”，在魔教内斗中征伐四方。同时他也走遍大江南北，寻求救醒碧瑶的良方。\n十年后，鬼厉与陆雪琪、曾书书、林惊羽等人与死亡沼泽内再次相遇。于天帝宝库中，鬼厉和陆雪琪共同习得天书真法第三卷。\n在此之后，鬼厉去南疆调查焚香谷，途中结识并解救了因偷玄火鉴而遭囚禁的九尾天狐小白，两人潜入苗疆寻求使碧瑶复活的方法。历经艰难找到苗疆大巫师，无奈大巫师油尽灯枯，还魂术并未成功。期间，南疆兽妖开始大举北进，天下生灵涂炭，正魔中人纷纷攻打兽神镇魔洞中，鬼厉雪琪合作历经艰险最终战胜兽神。在苗疆的夜空下，两人不管明天，忘却世间的牵绊，轻轻地相拥。\n鬼王不顾众人死活，炼就四灵血阵。后在四灵血阵大功告成时，引发狐歧山崩塌。碧瑶肉身从此失踪，下落不明，只留下一角绿色衣裳。张小凡因此大受打击，后在陆雪琪的呵护以及小白的打骂下重新振作，在古剑诛仙的召唤下来到幻月洞府，成为诛仙剑的新主人且同时习得天书第五卷、\n在第二次正魔大战中，小凡启动诛仙剑阵杀死了鬼王，拯救了世间百姓，在与陆雪琪失散后，回到草庙村，两人终又重逢。 [28]\n最新更新《红鸾笑》章节中，张小凡牵手陆雪琪成亲', 1518809, 260, 'serializing', 1, 1, 7, 0.0, 14, 0, '2026-06-29 10:02:17', '2026-07-06 15:21:25');
INSERT INTO `books` VALUES (8, '将夜', 8, 1, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel_cover/20260629/1782698545603_441073.jpg', '这本小说讲述的是一段可歌可泣可笑可爱的草根崛起史，一个物质要求宁滥勿缺的开朗少年行。小说基于修真世界，却又胜于修真，讲述了人定胜天，花开彼岸天的历史，引人深思。全书前半部分讲述主角突破修炼难关，提升了自身修为，报了家仇；后半部分讲述主角身边人物和环境突变，国运逢危，风雨飘摇，一众人竭尽全力，扭转乾坤，挽救危局。主角能力到了后期也未出现其他修真小说中“天下第一、所向无敌”的情况，所以情节更加曲折耐看。全书前半部分可为修真小说佳作，后半部分另辟蹊径，堪称修真小说神作。\n一段可歌可泣可笑可爱的草根崛起史。 一个物质要求宁滥勿缺的开朗少年行。 书院后山里永恒回荡着他疑惑的声音： 宁可永劫受沉沦，不从诸圣求解脱？ …… …… （这是一个“别人家孩子”撕掉臂上杠章后穿越前尘的故事，作者俺要说的是：千万年来，拥有吃肉的自由和自由吃肉的能力，就是我们这些万物之灵奋斗的目标。）', 3733485, 1118, 'serializing', 1, 1, 8, 0.0, 16, 0, '2026-06-29 10:04:19', '2026-07-08 14:40:27');

-- ----------------------------
-- Table structure for bookshelves
-- ----------------------------
DROP TABLE IF EXISTS `bookshelves`;
CREATE TABLE `bookshelves`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(0) UNSIGNED NOT NULL,
  `book_id` int(0) UNSIGNED NOT NULL,
  `chapter_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `read_progress` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_book`(`user_id`, `book_id`) USING BTREE,
  INDEX `idx_book_id`(`book_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 583 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '书架表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bookshelves
-- ----------------------------
INSERT INTO `bookshelves` VALUES (1, 13, 7, 6307, 5125, '2026-06-30 14:55:41', '2026-07-06 15:21:43');
INSERT INTO `bookshelves` VALUES (12, 13, 8, 5187, 274, '2026-07-01 13:34:04', '2026-07-04 10:23:21');
INSERT INTO `bookshelves` VALUES (50, 13, 6, 6565, 1050, '2026-07-01 14:45:22', '2026-07-01 14:45:34');
INSERT INTO `bookshelves` VALUES (238, 13, 4, 7968, 198293, '2026-07-04 10:19:12', '2026-07-04 11:35:54');
INSERT INTO `bookshelves` VALUES (494, 13, 3, 2792, 601, '2026-07-04 11:09:54', '2026-07-04 11:10:02');

-- ----------------------------
-- Table structure for categories
-- ----------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名',
  `icon` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图标 URL',
  `book_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name`) USING BTREE,
  INDEX `idx_sort_order`(`sort_order`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '小说分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES (1, '玄幻', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701473468_446257.png', 4, 1, '2026-06-25 14:58:22', '2026-06-29 10:51:19');
INSERT INTO `categories` VALUES (2, '奇幻', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701504648_462222.png', 2, 2, '2026-06-25 14:58:22', '2026-06-29 10:51:46');
INSERT INTO `categories` VALUES (3, '武侠', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701528976_973713.png', 0, 3, '2026-06-25 14:58:22', '2026-06-29 10:52:10');
INSERT INTO `categories` VALUES (4, '仙侠', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701536841_754358.png', 1, 4, '2026-06-25 14:58:22', '2026-06-29 10:52:18');
INSERT INTO `categories` VALUES (5, '都市', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701547487_452108.png', 0, 5, '2026-06-25 14:58:22', '2026-06-29 10:52:29');
INSERT INTO `categories` VALUES (6, '历史', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701554712_431150.png', 0, 6, '2026-06-25 14:58:22', '2026-06-29 10:52:36');
INSERT INTO `categories` VALUES (7, '游戏', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701563162_573152.png', 1, 7, '2026-06-25 14:58:22', '2026-06-29 10:52:44');
INSERT INTO `categories` VALUES (8, '科幻', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/icons/1782701570064_757058.png', 0, 8, '2026-06-25 14:58:22', '2026-06-29 10:52:51');

-- ----------------------------
-- Table structure for chapters
-- ----------------------------
DROP TABLE IF EXISTS `chapters`;
CREATE TABLE `chapters`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `book_id` int(0) UNSIGNED NOT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `content_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '章节正文 COS 访问地址',
  `content_key` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '章节正文 COS 对象路径',
  `word_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `is_free` tinyint(0) NOT NULL DEFAULT 1,
  `is_published` tinyint(0) NOT NULL DEFAULT 1,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_book_sort`(`book_id`, `sort_order`) USING BTREE,
  INDEX `idx_is_published`(`is_published`) USING BTREE,
  INDEX `idx_content_key`(`content_key`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9282 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '章节表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chapters
-- ----------------------------
INSERT INTO `chapters` VALUES (9282, 8, '《将夜》（精校全本）作者：猫腻', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799303_53044_《将夜》（精校全本）作者：猫腻.txt', 'novel/将夜/1783491799303_53044_《将夜》（精校全本）作者：猫腻.txt', 71, 1, 1, 1, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9283, 8, '第一卷 清晨的帝国', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799317_470201_第一卷_清晨的帝国.txt', 'novel/将夜/1783491799317_470201_第一卷_清晨的帝国.txt', 4470, 1, 1, 2, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9284, 8, '第一章 渭城有雨，少年有侍', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799318_582911_第一章_渭城有雨，少年有侍.txt', 'novel/将夜/1783491799318_582911_第一章_渭城有雨，少年有侍.txt', 3552, 1, 1, 3, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9285, 8, '第二章 能书能言穷酸少年', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799319_862983_第二章_能书能言穷酸少年.txt', 'novel/将夜/1783491799319_862983_第二章_能书能言穷酸少年.txt', 3477, 1, 1, 4, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9286, 8, '第三章 唐人的朴素是非观', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799319_363188_第三章_唐人的朴素是非观.txt', 'novel/将夜/1783491799319_363188_第三章_唐人的朴素是非观.txt', 2247, 1, 1, 5, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9287, 8, '第四章 非典型唐人的前路探讨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799543_870291_第四章_非典型唐人的前路探讨.txt', 'novel/将夜/1783491799543_870291_第四章_非典型唐人的前路探讨.txt', 2265, 1, 1, 6, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9288, 8, '第五章 睹无月思怀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799545_944536_第五章_睹无月思怀.txt', 'novel/将夜/1783491799545_944536_第五章_睹无月思怀.txt', 3228, 1, 1, 7, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9289, 8, '第六章 此去长安混人样', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799547_738276_第六章_此去长安混人样.txt', 'novel/将夜/1783491799547_738276_第六章_此去长安混人样.txt', 3451, 1, 1, 8, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9290, 8, '第七章 夜饮，梦了一片海', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799616_28865_第七章_夜饮，梦了一片海.txt', 'novel/将夜/1783491799616_28865_第七章_夜饮，梦了一片海.txt', 2220, 1, 1, 9, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9291, 8, '第八章 北山道外，一箭南来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799620_320871_第八章_北山道外，一箭南来.txt', 'novel/将夜/1783491799620_320871_第八章_北山道外，一箭南来.txt', 2148, 1, 1, 10, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9292, 8, '第九章 心如磐石的侍卫们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799625_935813_第九章_心如磐石的侍卫们.txt', 'novel/将夜/1783491799625_935813_第九章_心如磐石的侍卫们.txt', 3114, 1, 1, 11, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9293, 8, '第十章 有剑横于膝前，有剑穿行血间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799693_641115_第十章_有剑横于膝前，有剑穿行血间.txt', 'novel/将夜/1783491799693_641115_第十章_有剑横于膝前，有剑穿行血间.txt', 3591, 1, 1, 12, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9294, 8, '第十一章 那剑悲鸣赞叹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799694_728926_第十一章_那剑悲鸣赞叹.txt', 'novel/将夜/1783491799694_728926_第十一章_那剑悲鸣赞叹.txt', 3206, 1, 1, 13, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9295, 8, '第十二章 魔宗断指与边军闪箭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799702_592581_第十二章_魔宗断指与边军闪箭.txt', 'novel/将夜/1783491799702_592581_第十二章_魔宗断指与边军闪箭.txt', 3023, 1, 1, 14, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9296, 8, '第十三章 青衫红花湿', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799782_579976_第十三章_青衫红花湿.txt', 'novel/将夜/1783491799782_579976_第十三章_青衫红花湿.txt', 1814, 1, 1, 15, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9297, 8, '第十四章 我有三把刀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799792_892369_第十四章_我有三把刀.txt', 'novel/将夜/1783491799792_892369_第十四章_我有三把刀.txt', 2889, 1, 1, 16, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9298, 8, '第十五章 他是梳碧湖的砍柴者', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799820_678102_第十五章_他是梳碧湖的砍柴者.txt', 'novel/将夜/1783491799820_678102_第十五章_他是梳碧湖的砍柴者.txt', 2332, 1, 1, 17, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9299, 8, '第十六章 他从山中来，带着小姑娘', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799878_516802_第十六章_他从山中来，带着小姑娘.txt', 'novel/将夜/1783491799878_516802_第十六章_他从山中来，带着小姑娘.txt', 2415, 1, 1, 18, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9300, 8, '第十七章 火堆旁的童话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799884_32365_第十七章_火堆旁的童话.txt', 'novel/将夜/1783491799884_32365_第十七章_火堆旁的童话.txt', 2104, 1, 1, 19, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9301, 8, '第十八章 怪你过分美丽', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799896_282145_第十八章_怪你过分美丽.txt', 'novel/将夜/1783491799896_282145_第十八章_怪你过分美丽.txt', 2162, 1, 1, 20, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9302, 8, '第十九章 雪山里什么都没有', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799953_401058_第十九章_雪山里什么都没有.txt', 'novel/将夜/1783491799953_401058_第十九章_雪山里什么都没有.txt', 4114, 1, 1, 21, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9303, 8, '第二十章 三分两分画里桃花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799967_381562_第二十章_三分两分画里桃花.txt', 'novel/将夜/1783491799967_381562_第二十章_三分两分画里桃花.txt', 2320, 1, 1, 22, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9304, 8, '第二十一章 问道无矩', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491799997_669919_第二十一章_问道无矩.txt', 'novel/将夜/1783491799997_669919_第二十一章_问道无矩.txt', 2409, 1, 1, 23, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9305, 8, '第二十二章 旅途上的学习', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800032_25734_第二十二章_旅途上的学习.txt', 'novel/将夜/1783491800032_25734_第二十二章_旅途上的学习.txt', 2098, 1, 1, 24, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9306, 8, '第二十三章 我以为你知道我的异禀……', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800040_314850_第二十三章_我以为你知道我的异禀…….txt', 'novel/将夜/1783491800040_314850_第二十三章_我以为你知道我的异禀…….txt', 2170, 1, 1, 25, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9307, 8, '第二十四章 好家伙', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800105_983348_第二十四章_好家伙.txt', 'novel/将夜/1783491800105_983348_第二十四章_好家伙.txt', 2576, 1, 1, 26, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9308, 8, '第二十五章 第一个梦', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800126_591840_第二十五章_第一个梦.txt', 'novel/将夜/1783491800126_591840_第二十五章_第一个梦.txt', 2233, 1, 1, 27, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9309, 8, '第二十六章 雄城，好久不见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800141_70545_第二十六章_雄城，好久不见.txt', 'novel/将夜/1783491800141_70545_第二十六章_雄城，好久不见.txt', 2002, 1, 1, 28, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9310, 8, '第二十七章 我与长安相见欢', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800191_502609_第二十七章_我与长安相见欢.txt', 'novel/将夜/1783491800191_502609_第二十七章_我与长安相见欢.txt', 3175, 1, 1, 29, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9311, 8, '第二十八章 将军府外', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800208_234488_第二十八章_将军府外.txt', 'novel/将夜/1783491800208_234488_第二十八章_将军府外.txt', 2216, 1, 1, 30, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9312, 8, '第二十九章 重逢七年间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800233_105818_第二十九章_重逢七年间.txt', 'novel/将夜/1783491800233_105818_第二十九章_重逢七年间.txt', 2200, 1, 1, 31, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9313, 8, '第三十章 我见朱雀多肃杀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800283_878543_第三十章_我见朱雀多肃杀.txt', 'novel/将夜/1783491800283_878543_第三十章_我见朱雀多肃杀.txt', 2342, 1, 1, 32, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9314, 8, '第三十一章 一文钱难死主仆俩（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800301_546772_第三十一章_一文钱难死主仆俩（上）.txt', 'novel/将夜/1783491800301_546772_第三十一章_一文钱难死主仆俩（上）.txt', 2215, 1, 1, 33, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9315, 8, '第三十二章 一文钱难死主仆俩（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800317_801684_第三十二章_一文钱难死主仆俩（下）.txt', 'novel/将夜/1783491800317_801684_第三十二章_一文钱难死主仆俩（下）.txt', 2152, 1, 1, 34, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9316, 8, '第三十三章 笔落临四十七巷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800356_864829_第三十三章_笔落临四十七巷.txt', 'novel/将夜/1783491800356_864829_第三十三章_笔落临四十七巷.txt', 2084, 1, 1, 35, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9317, 8, '第三十四章 老笔斋的第一位客人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800386_500266_第三十四章_老笔斋的第一位客人.txt', 'novel/将夜/1783491800386_500266_第三十四章_老笔斋的第一位客人.txt', 2150, 1, 1, 36, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9318, 8, '第三十五章 那一场微凉的春雨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800404_938007_第三十五章_那一场微凉的春雨.txt', 'novel/将夜/1783491800404_938007_第三十五章_那一场微凉的春雨.txt', 2210, 1, 1, 37, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9319, 8, '第三十六章 贯心肝，静容颜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800427_547379_第三十六章_贯心肝，静容颜.txt', 'novel/将夜/1783491800427_547379_第三十六章_贯心肝，静容颜.txt', 2061, 1, 1, 38, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9320, 8, '第三十七章 寻寻觅觅青楼何在', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800466_172136_第三十七章_寻寻觅觅青楼何在.txt', 'novel/将夜/1783491800466_172136_第三十七章_寻寻觅觅青楼何在.txt', 2242, 1, 1, 39, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9321, 8, '第三十八章 花酒果子，意料中事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800484_357270_第三十八章_花酒果子，意料中事.txt', 'novel/将夜/1783491800484_357270_第三十八章_花酒果子，意料中事.txt', 2364, 1, 1, 40, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9322, 8, '第三十九章 简大家红袖怒招', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800505_796844_第三十九章_简大家红袖怒招.txt', 'novel/将夜/1783491800505_796844_第三十九章_简大家红袖怒招.txt', 2330, 1, 1, 41, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9323, 8, '第四十章 溪畔翩翩一少年', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800545_231984_第四十章_溪畔翩翩一少年.txt', 'novel/将夜/1783491800545_231984_第四十章_溪畔翩翩一少年.txt', 2272, 1, 1, 42, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9324, 8, '第四十一章 莲花瓣上滚烫的水珠儿', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800562_330981_第四十一章_莲花瓣上滚烫的水珠儿.txt', 'novel/将夜/1783491800562_330981_第四十一章_莲花瓣上滚烫的水珠儿.txt', 2040, 1, 1, 43, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9325, 8, '第四十二章 御史张贻琦之悔怅', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800579_210899_第四十二章_御史张贻琦之悔怅.txt', 'novel/将夜/1783491800579_210899_第四十二章_御史张贻琦之悔怅.txt', 2334, 1, 1, 44, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9326, 8, '第四十三章 御史张贻琦之入港', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800622_333508_第四十三章_御史张贻琦之入港.txt', 'novel/将夜/1783491800622_333508_第四十三章_御史张贻琦之入港.txt', 2077, 1, 1, 45, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9327, 8, '第四十四章 御史张贻琦之绝望', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800654_552228_第四十四章_御史张贻琦之绝望.txt', 'novel/将夜/1783491800654_552228_第四十四章_御史张贻琦之绝望.txt', 2047, 1, 1, 46, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9328, 8, '第四十五章 御史张贻琦之死亡', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800697_905229_第四十五章_御史张贻琦之死亡.txt', 'novel/将夜/1783491800697_905229_第四十五章_御史张贻琦之死亡.txt', 2250, 1, 1, 47, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9329, 8, '第四十六章 长安城的拆迁户', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800733_499174_第四十六章_长安城的拆迁户.txt', 'novel/将夜/1783491800733_499174_第四十六章_长安城的拆迁户.txt', 2196, 1, 1, 48, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9330, 8, '第四十七章 竹竿空空两头响', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800766_738106_第四十七章_竹竿空空两头响.txt', 'novel/将夜/1783491800766_738106_第四十七章_竹竿空空两头响.txt', 2303, 1, 1, 49, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9331, 8, '第四十八章 受伤的衙役以及坛旁的老道人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800773_85965_第四十八章_受伤的衙役以及坛旁的老道人.txt', 'novel/将夜/1783491800773_85965_第四十八章_受伤的衙役以及坛旁的老道人.txt', 2445, 1, 1, 50, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9332, 8, '第四十九章 帝国道门两相厌', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800810_507284_第四十九章_帝国道门两相厌.txt', 'novel/将夜/1783491800810_507284_第四十九章_帝国道门两相厌.txt', 2227, 1, 1, 51, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9333, 8, '第五十章 改变长安江湖历史的一场谈话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800864_434705_第五十章_改变长安江湖历史的一场谈话.txt', 'novel/将夜/1783491800864_434705_第五十章_改变长安江湖历史的一场谈话.txt', 3216, 1, 1, 52, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9334, 8, '第五十一章 天能容我，我便能活', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800880_426874_第五十一章_天能容我，我便能活.txt', 'novel/将夜/1783491800880_426874_第五十一章_天能容我，我便能活.txt', 4104, 1, 1, 53, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9335, 8, '第五十二章 春风亭，老朝小树', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800921_981022_第五十二章_春风亭，老朝小树.txt', 'novel/将夜/1783491800921_981022_第五十二章_春风亭，老朝小树.txt', 3251, 1, 1, 54, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9336, 8, '第五十三章 亭畔谁人青衫湿', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800969_787943_第五十三章_亭畔谁人青衫湿.txt', 'novel/将夜/1783491800969_787943_第五十三章_亭畔谁人青衫湿.txt', 3143, 1, 1, 55, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9337, 8, '第五十四章 雨夜里，传奇重现', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491800982_710695_第五十四章_雨夜里，传奇重现.txt', 'novel/将夜/1783491800982_710695_第五十四章_雨夜里，传奇重现.txt', 2140, 1, 1, 56, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9338, 8, '第五十五章 朝小树！朝小树！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801018_243740_第五十五章_朝小树！朝小树！.txt', 'novel/将夜/1783491801018_243740_第五十五章_朝小树！朝小树！.txt', 3171, 1, 1, 57, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9339, 8, '第五十六章 雨中的马车，再而三的剑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801042_199975_第五十六章_雨中的马车，再而三的剑.txt', 'novel/将夜/1783491801042_199975_第五十六章_雨中的马车，再而三的剑.txt', 2139, 1, 1, 58, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9340, 8, '第五十七章 两个人的战斗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801074_613764_第五十七章_两个人的战斗.txt', 'novel/将夜/1783491801074_613764_第五十七章_两个人的战斗.txt', 3133, 1, 1, 59, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9341, 8, '第五十八章 风雨夜色皆能进', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801096_344127_第五十八章_风雨夜色皆能进.txt', 'novel/将夜/1783491801096_344127_第五十八章_风雨夜色皆能进.txt', 2245, 1, 1, 60, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9342, 8, '第五十九章 长安乱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801117_582477_第五十九章_长安乱.txt', 'novel/将夜/1783491801117_582477_第五十九章_长安乱.txt', 3300, 1, 1, 61, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9343, 8, '第六十章 奔跑射箭的少年', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801167_73525_第六十章_奔跑射箭的少年.txt', 'novel/将夜/1783491801167_73525_第六十章_奔跑射箭的少年.txt', 2068, 1, 1, 62, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9344, 8, '第六十一章 从天而降的亿万滴雨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801174_686734_第六十一章_从天而降的亿万滴雨.txt', 'novel/将夜/1783491801174_686734_第六十一章_从天而降的亿万滴雨.txt', 3256, 1, 1, 63, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9345, 8, '第六十二章 杀人锄田别样累', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801192_258697_第六十二章_杀人锄田别样累.txt', 'novel/将夜/1783491801192_258697_第六十二章_杀人锄田别样累.txt', 2210, 1, 1, 64, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9346, 8, '第六十三章 一世人，两碗煎蛋面', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801235_323397_第六十三章_一世人，两碗煎蛋面.txt', 'novel/将夜/1783491801235_323397_第六十三章_一世人，两碗煎蛋面.txt', 3205, 1, 1, 65, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9347, 8, '第六十四章 御书房', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801258_535526_第六十四章_御书房.txt', 'novel/将夜/1783491801258_535526_第六十四章_御书房.txt', 3167, 1, 1, 66, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9348, 8, '第六十五章 鱼跃此时海（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801269_801711_第六十五章_鱼跃此时海（上）.txt', 'novel/将夜/1783491801269_801711_第六十五章_鱼跃此时海（上）.txt', 2202, 1, 1, 67, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9349, 8, '第六十六章 鱼跃此时海（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801310_825016_第六十六章_鱼跃此时海（下）.txt', 'novel/将夜/1783491801310_825016_第六十六章_鱼跃此时海（下）.txt', 3243, 1, 1, 68, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9350, 8, '第六十七章 花开彼岸天（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801361_911578_第六十七章_花开彼岸天（上）.txt', 'novel/将夜/1783491801361_911578_第六十七章_花开彼岸天（上）.txt', 3281, 1, 1, 69, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9351, 8, '第六十八章 花开彼岸天（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801365_848840_第六十八章_花开彼岸天（中）.txt', 'novel/将夜/1783491801365_848840_第六十八章_花开彼岸天（中）.txt', 3368, 1, 1, 70, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9352, 8, '第六十九章 花开彼岸天（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801388_599054_第六十九章_花开彼岸天（下）.txt', 'novel/将夜/1783491801388_599054_第六十九章_花开彼岸天（下）.txt', 3682, 1, 1, 71, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9353, 8, '第七十章 告别的长街', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801435_860040_第七十章_告别的长街.txt', 'novel/将夜/1783491801435_860040_第七十章_告别的长街.txt', 3117, 1, 1, 72, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9354, 8, '第七十一章 书院', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801439_629614_第七十一章_书院.txt', 'novel/将夜/1783491801439_629614_第七十一章_书院.txt', 3218, 1, 1, 73, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9355, 8, '第七十二章 那年春，我把桃花切一斤（一）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801496_659354_第七十二章_那年春，我把桃花切一斤（一）.txt', 'novel/将夜/1783491801496_659354_第七十二章_那年春，我把桃花切一斤（一）.txt', 2208, 1, 1, 74, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9356, 8, '第七十三章 那年春，我把桃花切一斤（二）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801521_993104_第七十三章_那年春，我把桃花切一斤（二）.txt', 'novel/将夜/1783491801521_993104_第七十三章_那年春，我把桃花切一斤（二）.txt', 3280, 1, 1, 75, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9357, 8, '第七十四章 那年春，我把桃花切一斤（三）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801538_988677_第七十四章_那年春，我把桃花切一斤（三）.txt', 'novel/将夜/1783491801538_988677_第七十四章_那年春，我把桃花切一斤（三）.txt', 3088, 1, 1, 76, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9358, 8, '第七十五章 那年春，我把桃花切一斤（四）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801577_304355_第七十五章_那年春，我把桃花切一斤（四）.txt', 'novel/将夜/1783491801577_304355_第七十五章_那年春，我把桃花切一斤（四）.txt', 2032, 1, 1, 77, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9359, 8, '第七十六章 黑色闪电以及弓弦的奏鸣', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801623_332380_第七十六章_黑色闪电以及弓弦的奏鸣.txt', 'novel/将夜/1783491801623_332380_第七十六章_黑色闪电以及弓弦的奏鸣.txt', 3307, 1, 1, 78, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9360, 8, '第七十七章 甲书院', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801644_405148_第七十七章_甲书院.txt', 'novel/将夜/1783491801644_405148_第七十七章_甲书院.txt', 3353, 1, 1, 79, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9361, 8, '第七十八章 暮色中的“学术讨论”', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801654_277271_第七十八章_暮色中的“学术讨论”.txt', 'novel/将夜/1783491801654_277271_第七十八章_暮色中的“学术讨论”.txt', 3299, 1, 1, 80, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9362, 8, '第七十九章 第一堂课', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801696_84303_第七十九章_第一堂课.txt', 'novel/将夜/1783491801696_84303_第七十九章_第一堂课.txt', 3147, 1, 1, 81, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9363, 8, '第八十章 青春啊青春', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801728_94949_第八十章_青春啊青春.txt', 'novel/将夜/1783491801728_94949_第八十章_青春啊青春.txt', 3142, 1, 1, 82, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9364, 8, '第八十一章 书院里的燕国教习', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801772_101389_第八十一章_书院里的燕国教习.txt', 'novel/将夜/1783491801772_101389_第八十一章_书院里的燕国教习.txt', 3091, 1, 1, 83, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9365, 8, '第八十二章 旧书楼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801799_536970_第八十二章_旧书楼.txt', 'novel/将夜/1783491801799_536970_第八十二章_旧书楼.txt', 3334, 1, 1, 84, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9366, 8, '第八十三章 且劈书山第一刀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801815_135659_第八十三章_且劈书山第一刀.txt', 'novel/将夜/1783491801815_135659_第八十三章_且劈书山第一刀.txt', 3161, 1, 1, 85, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9367, 8, '第八十四章 春已浓，人将残，书如故', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801851_455905_第八十四章_春已浓，人将残，书如故.txt', 'novel/将夜/1783491801851_455905_第八十四章_春已浓，人将残，书如故.txt', 3197, 1, 1, 86, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9368, 8, '第八十五章 楼外风波起', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801881_429111_第八十五章_楼外风波起.txt', 'novel/将夜/1783491801881_429111_第八十五章_楼外风波起.txt', 3059, 1, 1, 87, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9369, 8, '第八十六章 青帘马车', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801919_266284_第八十六章_青帘马车.txt', 'novel/将夜/1783491801919_266284_第八十六章_青帘马车.txt', 3091, 1, 1, 88, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9370, 8, '第八十七章 书中有纸，不知何言', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491801959_920561_第八十七章_书中有纸，不知何言.txt', 'novel/将夜/1783491801959_920561_第八十七章_书中有纸，不知何言.txt', 3266, 1, 1, 89, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9371, 8, '第八十八章 伟大无耻笔友的诞生', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802003_438250_第八十八章_伟大无耻笔友的诞生.txt', 'novel/将夜/1783491802003_438250_第八十八章_伟大无耻笔友的诞生.txt', 3201, 1, 1, 90, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9372, 8, '第八十九章 初入公主府', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802060_354793_第八十九章_初入公主府.txt', 'novel/将夜/1783491802060_354793_第八十九章_初入公主府.txt', 3196, 1, 1, 91, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9373, 8, '第九十章 一部叫做小王子的童话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802100_68316_第九十章_一部叫做小王子的童话.txt', 'novel/将夜/1783491802100_68316_第九十章_一部叫做小王子的童话.txt', 3270, 1, 1, 92, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9374, 8, '第九十一章 铁坊柴房杀人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802127_177767_第九十一章_铁坊柴房杀人.txt', 'novel/将夜/1783491802127_177767_第九十一章_铁坊柴房杀人.txt', 3228, 1, 1, 93, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9375, 8, '第九十二章 以血洗血', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802140_786944_第九十二章_以血洗血.txt', 'novel/将夜/1783491802140_786944_第九十二章_以血洗血.txt', 3076, 1, 1, 94, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9376, 8, '第九十三章 谁动了朕的御书房？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802187_963468_第九十三章_谁动了朕的御书房？.txt', 'novel/将夜/1783491802187_963468_第九十三章_谁动了朕的御书房？.txt', 4283, 1, 1, 95, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9377, 8, '第九十四章 通往那个世界的第一扇门', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802190_163743_第九十四章_通往那个世界的第一扇门.txt', 'novel/将夜/1783491802190_163743_第九十四章_通往那个世界的第一扇门.txt', 3096, 1, 1, 96, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9378, 8, '第九十五章 永字八法', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802254_11766_第九十五章_永字八法.txt', 'novel/将夜/1783491802254_11766_第九十五章_永字八法.txt', 3190, 1, 1, 97, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9379, 8, '第九十六章 今夜无人入睡', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802272_144380_第九十六章_今夜无人入睡.txt', 'novel/将夜/1783491802272_144380_第九十六章_今夜无人入睡.txt', 3398, 1, 1, 98, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9380, 8, '第九十七章 谁人凭栏看？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802291_48322_第九十七章_谁人凭栏看？.txt', 'novel/将夜/1783491802291_48322_第九十七章_谁人凭栏看？.txt', 3170, 1, 1, 99, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9381, 8, '第九十八章 同是天涯沦落人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802344_287175_第九十八章_同是天涯沦落人.txt', 'novel/将夜/1783491802344_287175_第九十八章_同是天涯沦落人.txt', 3261, 1, 1, 100, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9382, 8, '第九十九章 两大名帖的诞生夜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802363_828736_第九十九章_两大名帖的诞生夜.txt', 'novel/将夜/1783491802363_828736_第九十九章_两大名帖的诞生夜.txt', 3072, 1, 1, 101, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9383, 8, '第一百章 神符师的传人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802367_494669_第一百章_神符师的传人.txt', 'novel/将夜/1783491802367_494669_第一百章_神符师的传人.txt', 3217, 1, 1, 102, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9384, 8, '第一百零一章 关于天地之箫的留言', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802434_530006_第一百零一章_关于天地之箫的留言.txt', 'novel/将夜/1783491802434_530006_第一百零一章_关于天地之箫的留言.txt', 3249, 1, 1, 103, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9385, 8, '第一百零二章 那些经脉不通或者尽碎的家伙们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802449_140795_第一百零二章_那些经脉不通或者尽碎的家伙们.txt', 'novel/将夜/1783491802449_140795_第一百零二章_那些经脉不通或者尽碎的家伙们.txt', 3303, 1, 1, 104, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9386, 8, '第一百零三章 搬山', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802504_728489_第一百零三章_搬山.txt', 'novel/将夜/1783491802504_728489_第一百零三章_搬山.txt', 3213, 1, 1, 105, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9387, 8, '第一百零四章 私信往来论短长', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802523_534881_第一百零四章_私信往来论短长.txt', 'novel/将夜/1783491802523_534881_第一百零四章_私信往来论短长.txt', 3092, 1, 1, 106, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9388, 8, '第一百零五章 牛群，后山，良方', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802581_949417_第一百零五章_牛群，后山，良方.txt', 'novel/将夜/1783491802581_949417_第一百零五章_牛群，后山，良方.txt', 3387, 1, 1, 107, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9389, 8, '第一百零六章 留书不知暑已至', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802600_919571_第一百零六章_留书不知暑已至.txt', 'novel/将夜/1783491802600_919571_第一百零六章_留书不知暑已至.txt', 3146, 1, 1, 108, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9390, 8, '第一百零七章 暑夜一碗面，湖畔一茶师', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802647_285608_第一百零七章_暑夜一碗面，湖畔一茶师.txt', 'novel/将夜/1783491802647_285608_第一百零七章_暑夜一碗面，湖畔一茶师.txt', 3072, 1, 1, 109, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9391, 8, '第一百零八章 人生第一战', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802669_792290_第一百零八章_人生第一战.txt', 'novel/将夜/1783491802669_792290_第一百零八章_人生第一战.txt', 3241, 1, 1, 110, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9392, 8, '第一百零九章 少年背后生着朵黑色的花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802680_769679_第一百零九章_少年背后生着朵黑色的花.txt', 'novel/将夜/1783491802680_769679_第一百零九章_少年背后生着朵黑色的花.txt', 4222, 1, 1, 111, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9393, 8, '第一百一十章 朱雀、黑伞以及光明的夜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802712_429947_第一百一十章_朱雀、黑伞以及光明的夜.txt', 'novel/将夜/1783491802712_429947_第一百一十章_朱雀、黑伞以及光明的夜.txt', 3161, 1, 1, 112, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9394, 8, '第一百一十一章 胸口的长矛惊了蝉鸣', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802753_277185_第一百一十一章_胸口的长矛惊了蝉鸣.txt', 'novel/将夜/1783491802753_277185_第一百一十一章_胸口的长矛惊了蝉鸣.txt', 3323, 1, 1, 113, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9395, 8, '第一百一十二章 塔上论动静', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802775_802218_第一百一十二章_塔上论动静.txt', 'novel/将夜/1783491802775_802218_第一百一十二章_塔上论动静.txt', 2062, 1, 1, 114, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9396, 8, '第一百一十三章 落入阡陌间的马车', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802812_526096_第一百一十三章_落入阡陌间的马车.txt', 'novel/将夜/1783491802812_526096_第一百一十三章_落入阡陌间的马车.txt', 3011, 1, 1, 115, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9397, 8, '第一百一十四章 生命不可承受之重', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802826_294858_第一百一十四章_生命不可承受之重.txt', 'novel/将夜/1783491802826_294858_第一百一十四章_生命不可承受之重.txt', 3371, 1, 1, 116, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9398, 8, '第一百一十五章 那是你我想不明白的事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802870_272783_第一百一十五章_那是你我想不明白的事.txt', 'novel/将夜/1783491802870_272783_第一百一十五章_那是你我想不明白的事.txt', 3254, 1, 1, 117, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9399, 8, '第一百一十六章 温暖至滚烫的湿毛巾', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802906_156656_第一百一十六章_温暖至滚烫的湿毛巾.txt', 'novel/将夜/1783491802906_156656_第一百一十六章_温暖至滚烫的湿毛巾.txt', 3208, 1, 1, 118, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9400, 8, '第一百一十七章 世间最美妙的声音', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802971_877010_第一百一十七章_世间最美妙的声音.txt', 'novel/将夜/1783491802971_877010_第一百一十七章_世间最美妙的声音.txt', 3232, 1, 1, 119, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9401, 8, '第一百一十八章 大黑伞的故事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491802984_957357_第一百一十八章_大黑伞的故事.txt', 'novel/将夜/1783491802984_957357_第一百一十八章_大黑伞的故事.txt', 2037, 1, 1, 120, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9402, 8, '第一百一十九章 被遗忘的期考', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803012_371394_第一百一十九章_被遗忘的期考.txt', 'novel/将夜/1783491803012_371394_第一百一十九章_被遗忘的期考.txt', 3186, 1, 1, 121, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9403, 8, '第一百二十章 自幼杀蛮，故蛮不讲理', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803069_622133_第一百二十章_自幼杀蛮，故蛮不讲理.txt', 'novel/将夜/1783491803069_622133_第一百二十章_自幼杀蛮，故蛮不讲理.txt', 3287, 1, 1, 122, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9404, 8, '第一百二十一章 能修行之后你会去做什么', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803078_812091_第一百二十一章_能修行之后你会去做什么.txt', 'novel/将夜/1783491803078_812091_第一百二十一章_能修行之后你会去做什么.txt', 4283, 1, 1, 123, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9405, 8, '第一百二十二章 看破', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803089_772294_第一百二十二章_看破.txt', 'novel/将夜/1783491803089_772294_第一百二十二章_看破.txt', 3330, 1, 1, 124, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9406, 8, '第一百二十三章 少年爱财，取之无道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803140_545693_第一百二十三章_少年爱财，取之无道.txt', 'novel/将夜/1783491803140_545693_第一百二十三章_少年爱财，取之无道.txt', 4152, 1, 1, 125, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9407, 8, '第一百二十四章 谁的赌坊？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803166_18513_第一百二十四章_谁的赌坊？.txt', 'novel/将夜/1783491803166_18513_第一百二十四章_谁的赌坊？.txt', 2093, 1, 1, 126, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9408, 8, '第一百二十五章 穷人乍富岂能安？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803224_898742_第一百二十五章_穷人乍富岂能安？.txt', 'novel/将夜/1783491803224_898742_第一百二十五章_穷人乍富岂能安？.txt', 3152, 1, 1, 127, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9409, 8, '第一百二十六章 感知，感动知交也', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803235_187804_第一百二十六章_感知，感动知交也.txt', 'novel/将夜/1783491803235_187804_第一百二十六章_感知，感动知交也.txt', 3238, 1, 1, 128, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9410, 8, '第一百二十七章 本命，看桑桑！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803261_597470_第一百二十七章_本命，看桑桑！.txt', 'novel/将夜/1783491803261_597470_第一百二十七章_本命，看桑桑！.txt', 3113, 1, 1, 129, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9411, 8, '第一百二十八章 书院里的天才们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803311_562050_第一百二十八章_书院里的天才们.txt', 'novel/将夜/1783491803311_562050_第一百二十八章_书院里的天才们.txt', 4087, 1, 1, 130, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9412, 8, '第一百二十九章 被书院遗忘的少年', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803325_579730_第一百二十九章_被书院遗忘的少年.txt', 'novel/将夜/1783491803325_579730_第一百二十九章_被书院遗忘的少年.txt', 4273, 1, 1, 131, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9413, 8, '第一百三十章 秋之静美及肃杀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803335_885580_第一百三十章_秋之静美及肃杀.txt', 'novel/将夜/1783491803335_885580_第一百三十章_秋之静美及肃杀.txt', 2049, 1, 1, 132, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9414, 8, '第一百三十一章 大将军威势如雷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803398_195093_第一百三十一章_大将军威势如雷.txt', 'novel/将夜/1783491803398_195093_第一百三十一章_大将军威势如雷.txt', 3320, 1, 1, 133, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9415, 8, '第一百三十二章 当年你若不曾舞', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803413_382318_第一百三十二章_当年你若不曾舞.txt', 'novel/将夜/1783491803413_382318_第一百三十二章_当年你若不曾舞.txt', 3184, 1, 1, 134, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9416, 8, '第一百三十三章 西陵来信', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803430_514476_第一百三十三章_西陵来信.txt', 'novel/将夜/1783491803430_514476_第一百三十三章_西陵来信.txt', 2180, 1, 1, 135, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9417, 8, '第一百三十四章 大明宫里的夫妻', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803494_303435_第一百三十四章_大明宫里的夫妻.txt', 'novel/将夜/1783491803494_303435_第一百三十四章_大明宫里的夫妻.txt', 2060, 1, 1, 136, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9418, 8, '第一百三十五章 书斋小日，天下三痴', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803506_249921_第一百三十五章_书斋小日，天下三痴.txt', 'novel/将夜/1783491803506_249921_第一百三十五章_书斋小日，天下三痴.txt', 6391, 1, 1, 137, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9419, 8, '第一百三十六章 一帖惊长安', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803548_752547_第一百三十六章_一帖惊长安.txt', 'novel/将夜/1783491803548_752547_第一百三十六章_一帖惊长安.txt', 3162, 1, 1, 138, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9420, 8, '第一百三十七章 无题', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803578_386317_第一百三十七章_无题.txt', 'novel/将夜/1783491803578_386317_第一百三十七章_无题.txt', 6242, 1, 1, 139, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9421, 8, '第一百三十八章 柳絮下的真相', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803594_708821_第一百三十八章_柳絮下的真相.txt', 'novel/将夜/1783491803594_708821_第一百三十八章_柳絮下的真相.txt', 3255, 1, 1, 140, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9422, 8, '第一百三十九章 锈钉下的阴霾', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803649_159818_第一百三十九章_锈钉下的阴霾.txt', 'novel/将夜/1783491803649_159818_第一百三十九章_锈钉下的阴霾.txt', 3126, 1, 1, 141, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9423, 8, '第一百四十章 也许后天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803657_457675_第一百四十章_也许后天.txt', 'novel/将夜/1783491803657_457675_第一百四十章_也许后天.txt', 3227, 1, 1, 142, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9424, 8, '第一百四十一章 来自燕国的两个人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803664_216869_第一百四十一章_来自燕国的两个人.txt', 'novel/将夜/1783491803664_216869_第一百四十一章_来自燕国的两个人.txt', 4181, 1, 1, 143, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9425, 8, '第一百四十二章 登场', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803730_382358_第一百四十二章_登场.txt', 'novel/将夜/1783491803730_382358_第一百四十二章_登场.txt', 4197, 1, 1, 144, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9426, 8, '第一百四十三章 辩难始', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803731_303987_第一百四十三章_辩难始.txt', 'novel/将夜/1783491803731_303987_第一百四十三章_辩难始.txt', 4269, 1, 1, 145, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9427, 8, '第一百四十四章 善饮者无赫赫之言', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803743_94382_第一百四十四章_善饮者无赫赫之言.txt', 'novel/将夜/1783491803743_94382_第一百四十四章_善饮者无赫赫之言.txt', 5185, 1, 1, 146, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9428, 8, '第一百四十五章 鸣金之后谢恩否？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803804_554734_第一百四十五章_鸣金之后谢恩否？.txt', 'novel/将夜/1783491803804_554734_第一百四十五章_鸣金之后谢恩否？.txt', 3286, 1, 1, 147, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9429, 8, '第一百四十六章 你真的很美', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803808_675629_第一百四十六章_你真的很美.txt', 'novel/将夜/1783491803808_675629_第一百四十六章_你真的很美.txt', 5225, 1, 1, 148, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9430, 8, '第一百四十七章 希望在人间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803811_448195_第一百四十七章_希望在人间.txt', 'novel/将夜/1783491803811_448195_第一百四十七章_希望在人间.txt', 3450, 1, 1, 149, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9431, 8, '第一百四十八章 一夜无言观山景', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803880_797894_第一百四十八章_一夜无言观山景.txt', 'novel/将夜/1783491803880_797894_第一百四十八章_一夜无言观山景.txt', 3256, 1, 1, 150, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9432, 8, '第一百四十九章 开楼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803912_402437_第一百四十九章_开楼.txt', 'novel/将夜/1783491803912_402437_第一百四十九章_开楼.txt', 4111, 1, 1, 151, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9433, 8, '第一百五十章 登山', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803988_276151_第一百五十章_登山.txt', 'novel/将夜/1783491803988_276151_第一百五十章_登山.txt', 3233, 1, 1, 152, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9434, 8, '第一百五十一章 起步', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491803989_524080_第一百五十一章_起步.txt', 'novel/将夜/1783491803989_524080_第一百五十一章_起步.txt', 4142, 1, 1, 153, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9435, 8, '第一百五十二章 十四年，去年夏天，今日拾阶', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804034_86828_第一百五十二章_十四年，去年夏天，今日拾阶.txt', 'novel/将夜/1783491804034_86828_第一百五十二章_十四年，去年夏天，今日拾阶.txt', 10406, 1, 1, 154, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9436, 8, '第一百五十三章 一纸，一帖，云后的两记雷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804059_829195_第一百五十三章_一纸，一帖，云后的两记雷.txt', 'novel/将夜/1783491804059_829195_第一百五十三章_一纸，一帖，云后的两记雷.txt', 6250, 1, 1, 155, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9437, 8, '第一百五十四章 银道与柴门，入雾', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804065_896436_第一百五十四章_银道与柴门，入雾.txt', 'novel/将夜/1783491804065_896436_第一百五十四章_银道与柴门，入雾.txt', 7077, 1, 1, 156, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9438, 8, '第一百五十五章 杀破道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804110_540257_第一百五十五章_杀破道.txt', 'novel/将夜/1783491804110_540257_第一百五十五章_杀破道.txt', 6392, 1, 1, 157, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9439, 8, '第一百五十六章 山顶的青树，压烂的糕点，一切都是幻觉……', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804141_580977_第一百五十六章_山顶的青树，压烂的糕点，一切都是幻觉…….txt', 'novel/将夜/1783491804141_580977_第一百五十六章_山顶的青树，压烂的糕点，一切都是幻觉…….txt', 8105, 1, 1, 158, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9440, 8, '第一百五十七章 绝顶风光', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804144_691306_第一百五十七章_绝顶风光.txt', 'novel/将夜/1783491804144_691306_第一百五十七章_绝顶风光.txt', 11202, 1, 1, 159, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9441, 8, '第一百五十八章 咔嚓！咔嚓！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804183_838910_第一百五十八章_咔嚓！咔嚓！.txt', 'novel/将夜/1783491804183_838910_第一百五十八章_咔嚓！咔嚓！.txt', 8353, 1, 1, 160, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9442, 8, '第一百五十九章 大唐国师很了不起吗？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804210_259773_第一百五十九章_大唐国师很了不起吗？.txt', 'novel/将夜/1783491804210_259773_第一百五十九章_大唐国师很了不起吗？.txt', 6453, 1, 1, 161, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9443, 8, '第一百六十章 春晨之风光', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804217_563233_第一百六十章_春晨之风光.txt', 'novel/将夜/1783491804217_563233_第一百六十章_春晨之风光.txt', 4115, 1, 1, 162, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9444, 8, '第一百六十一章 自今日始，你我不再命如纸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804290_749783_第一百六十一章_自今日始，你我不再命如纸.txt', 'novel/将夜/1783491804290_749783_第一百六十一章_自今日始，你我不再命如纸.txt', 7313, 1, 1, 163, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9445, 8, '第一百六十二章 最鲜不过一碗鸡汤', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804326_94751_第一百六十二章_最鲜不过一碗鸡汤.txt', 'novel/将夜/1783491804326_94751_第一百六十二章_最鲜不过一碗鸡汤.txt', 8349, 1, 1, 164, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9446, 8, '第一百六十三章 御宴', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804344_888751_第一百六十三章_御宴.txt', 'novel/将夜/1783491804344_888751_第一百六十三章_御宴.txt', 6119, 1, 1, 165, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9447, 8, '第一百六十四章 宫门宅的夜话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804371_422998_第一百六十四章_宫门宅的夜话.txt', 'novel/将夜/1783491804371_422998_第一百六十四章_宫门宅的夜话.txt', 8187, 1, 1, 166, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9448, 8, '第一百六十五章 后山', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804406_421308_第一百六十五章_后山.txt', 'novel/将夜/1783491804406_421308_第一百六十五章_后山.txt', 4480, 1, 1, 167, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9449, 8, '第一百六十六章 此间的师兄师姐们（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804421_212154_第一百六十六章_此间的师兄师姐们（上）.txt', 'novel/将夜/1783491804421_212154_第一百六十六章_此间的师兄师姐们（上）.txt', 3182, 1, 1, 168, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9450, 8, '第一百六十七章 此间的师兄师姐们（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804489_88207_第一百六十七章_此间的师兄师姐们（下）.txt', 'novel/将夜/1783491804489_88207_第一百六十七章_此间的师兄师姐们（下）.txt', 9405, 1, 1, 169, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9451, 8, '第一百六十八章 红月与雪狼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804498_331897_第一百六十八章_红月与雪狼.txt', 'novel/将夜/1783491804498_331897_第一百六十八章_红月与雪狼.txt', 3174, 1, 1, 170, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9452, 8, '第一百六十九章 兄妹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804500_353529_第一百六十九章_兄妹.txt', 'novel/将夜/1783491804500_353529_第一百六十九章_兄妹.txt', 6360, 1, 1, 171, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9453, 8, '第一百七十章 看见那几座峰便要敬畏吗？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804576_544824_第一百七十章_看见那几座峰便要敬畏吗？.txt', 'novel/将夜/1783491804576_544824_第一百七十章_看见那几座峰便要敬畏吗？.txt', 3124, 1, 1, 172, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9454, 8, '第一百七十一章 以符道之', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804577_992165_第一百七十一章_以符道之.txt', 'novel/将夜/1783491804577_992165_第一百七十一章_以符道之.txt', 4159, 1, 1, 173, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9455, 8, '第一百七十二章 几年之后神符师？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804580_27362_第一百七十二章_几年之后神符师？.txt', 'novel/将夜/1783491804580_27362_第一百七十二章_几年之后神符师？.txt', 6467, 1, 1, 174, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9456, 8, '第一百七十三章 人生如题，各种痴（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804672_285558_第一百七十三章_人生如题，各种痴（上）.txt', 'novel/将夜/1783491804672_285558_第一百七十三章_人生如题，各种痴（上）.txt', 8228, 1, 1, 175, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9457, 8, '第一百七十四章 人生如题，各种痴（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804699_923235_第一百七十四章_人生如题，各种痴（下）.txt', 'novel/将夜/1783491804699_923235_第一百七十四章_人生如题，各种痴（下）.txt', 6746, 1, 1, 176, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9458, 8, '第一百七十五章 湖畔飞他妈的剑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804757_97120_第一百七十五章_湖畔飞他妈的剑.txt', 'novel/将夜/1783491804757_97120_第一百七十五章_湖畔飞他妈的剑.txt', 6144, 1, 1, 177, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9459, 8, '第一百七十六章 不听话的小东西', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804781_817852_第一百七十六章_不听话的小东西.txt', 'novel/将夜/1783491804781_817852_第一百七十六章_不听话的小东西.txt', 6365, 1, 1, 178, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9460, 8, '第一百七十七章 再见朱雀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804806_634871_第一百七十七章_再见朱雀.txt', 'novel/将夜/1783491804806_634871_第一百七十七章_再见朱雀.txt', 7147, 1, 1, 179, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9461, 8, '第一百七十八章 长安城是一座阵', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804880_323972_第一百七十八章_长安城是一座阵.txt', 'novel/将夜/1783491804880_323972_第一百七十八章_长安城是一座阵.txt', 3286, 1, 1, 180, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9462, 8, '第一百七十九章 盛夏的一场雨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804890_936622_第一百七十九章_盛夏的一场雨.txt', 'novel/将夜/1783491804890_936622_第一百七十九章_盛夏的一场雨.txt', 6434, 1, 1, 181, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9463, 8, '第一百八十章 吃的是米，流出来的是蛋', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804899_20899_第一百八十章_吃的是米，流出来的是蛋.txt', 'novel/将夜/1783491804899_20899_第一百八十章_吃的是米，流出来的是蛋.txt', 4498, 1, 1, 182, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9464, 8, '第一百八十一章 为了吃饭，南归！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804965_233096_第一百八十一章_为了吃饭，南归！.txt', 'novel/将夜/1783491804965_233096_第一百八十一章_为了吃饭，南归！.txt', 3232, 1, 1, 183, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9465, 8, '第一百八十二章 荒人的脚踩在草原上', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491804979_603467_第一百八十二章_荒人的脚踩在草原上.txt', 'novel/将夜/1783491804979_603467_第一百八十二章_荒人的脚踩在草原上.txt', 6416, 1, 1, 184, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9466, 8, '第一百八十三章 裁决大神官的安排', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805085_992102_第一百八十三章_裁决大神官的安排.txt', 'novel/将夜/1783491805085_992102_第一百八十三章_裁决大神官的安排.txt', 3350, 1, 1, 185, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9467, 8, '第一百八十四章 放着我来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805093_39234_第一百八十四章_放着我来.txt', 'novel/将夜/1783491805093_39234_第一百八十四章_放着我来.txt', 6063, 1, 1, 186, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9468, 8, '第一百八十五章 石在溪中走', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805124_747977_第一百八十五章_石在溪中走.txt', 'novel/将夜/1783491805124_747977_第一百八十五章_石在溪中走.txt', 3254, 1, 1, 187, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9469, 8, '第一百八十六章 一，二，三，符箭！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805164_700473_第一百八十六章_一，二，三，符箭！.txt', 'novel/将夜/1783491805164_700473_第一百八十六章_一，二，三，符箭！.txt', 4153, 1, 1, 188, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9470, 8, '第一百八十七章 看西边', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805174_738181_第一百八十七章_看西边.txt', 'novel/将夜/1783491805174_738181_第一百八十七章_看西边.txt', 4217, 1, 1, 189, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9471, 8, '第一百八十八章 来了辆牛车', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805208_277337_第一百八十八章_来了辆牛车.txt', 'novel/将夜/1783491805208_277337_第一百八十八章_来了辆牛车.txt', 3245, 1, 1, 190, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9472, 8, '第一百八十九章 现在和当年的一些小事情', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805239_993831_第一百八十九章_现在和当年的一些小事情.txt', 'novel/将夜/1783491805239_993831_第一百八十九章_现在和当年的一些小事情.txt', 5111, 1, 1, 191, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9473, 8, '第一百九十章 同步', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805260_45709_第一百九十章_同步.txt', 'novel/将夜/1783491805260_45709_第一百九十章_同步.txt', 3303, 1, 1, 192, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9474, 8, '第一百九十一章 公主府里的卖艺者', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805302_767187_第一百九十一章_公主府里的卖艺者.txt', 'novel/将夜/1783491805302_767187_第一百九十一章_公主府里的卖艺者.txt', 6447, 1, 1, 193, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9475, 8, '第一百九十二章 这里是人世间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805337_448640_第一百九十二章_这里是人世间.txt', 'novel/将夜/1783491805337_448640_第一百九十二章_这里是人世间.txt', 6237, 1, 1, 194, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9476, 8, '第一百九十三章 元十三箭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805350_701759_第一百九十三章_元十三箭.txt', 'novel/将夜/1783491805350_701759_第一百九十三章_元十三箭.txt', 4346, 1, 1, 195, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9477, 8, '第一百九十四章 晨光', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805373_322489_第一百九十四章_晨光.txt', 'novel/将夜/1783491805373_322489_第一百九十四章_晨光.txt', 5089, 1, 1, 196, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9478, 8, '第一章 军营里的十三先生', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805418_670914_第一章_军营里的十三先生.txt', 'novel/将夜/1783491805418_670914_第一章_军营里的十三先生.txt', 4483, 1, 1, 197, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9479, 8, '第二章 碧蓝如腰（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805433_576126_第二章_碧蓝如腰（上）.txt', 'novel/将夜/1783491805433_576126_第二章_碧蓝如腰（上）.txt', 5255, 1, 1, 198, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9480, 8, '第三章 碧蓝如腰（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805450_750744_第三章_碧蓝如腰（中）.txt', 'novel/将夜/1783491805450_750744_第三章_碧蓝如腰（中）.txt', 4325, 1, 1, 199, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9481, 8, '第四章 碧蓝如腰（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805495_819666_第四章_碧蓝如腰（下）.txt', 'novel/将夜/1783491805495_819666_第四章_碧蓝如腰（下）.txt', 6249, 1, 1, 200, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9482, 8, '第五章 失落在荒原上的天书', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805516_330439_第五章_失落在荒原上的天书.txt', 'novel/将夜/1783491805516_330439_第五章_失落在荒原上的天书.txt', 5176, 1, 1, 201, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9483, 8, '第六章 斩雪（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805526_7063_第六章_斩雪（上）.txt', 'novel/将夜/1783491805526_7063_第六章_斩雪（上）.txt', 4159, 1, 1, 202, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9484, 8, '第七章 斩雪（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805587_156510_第七章_斩雪（下）.txt', 'novel/将夜/1783491805587_156510_第七章_斩雪（下）.txt', 4473, 1, 1, 203, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9485, 8, '第八章 腰牌与调令', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805600_181328_第八章_腰牌与调令.txt', 'novel/将夜/1783491805600_181328_第八章_腰牌与调令.txt', 3355, 1, 1, 204, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9486, 8, '第九章 眼中无山，莫山山', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805606_717400_第九章_眼中无山，莫山山.txt', 'novel/将夜/1783491805606_717400_第九章_眼中无山，莫山山.txt', 4338, 1, 1, 205, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9487, 8, '第十章 山后，栅栏后', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805667_904402_第十章_山后，栅栏后.txt', 'novel/将夜/1783491805667_904402_第十章_山后，栅栏后.txt', 4017, 1, 1, 206, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9488, 8, '第十一章 假如光明来临', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805725_74357_第十一章_假如光明来临.txt', 'novel/将夜/1783491805725_74357_第十一章_假如光明来临.txt', 4005, 1, 1, 207, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9489, 8, '第十二章 长安乱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805748_433271_第十二章_长安乱.txt', 'novel/将夜/1783491805748_433271_第十二章_长安乱.txt', 3244, 1, 1, 208, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9490, 8, '第十三章 举世之敌', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805840_335334_第十三章_举世之敌.txt', 'novel/将夜/1783491805840_335334_第十三章_举世之敌.txt', 3408, 1, 1, 209, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9491, 8, '第十四章 将军府外有天罗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805846_76020_第十四章_将军府外有天罗.txt', 'novel/将夜/1783491805846_76020_第十四章_将军府外有天罗.txt', 3161, 1, 1, 210, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9492, 8, '第十五章 后事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805850_151674_第十五章_后事.txt', 'novel/将夜/1783491805850_151674_第十五章_后事.txt', 3253, 1, 1, 211, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9493, 8, '第十六章 机缘', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805917_275638_第十六章_机缘.txt', 'novel/将夜/1783491805917_275638_第十六章_机缘.txt', 3137, 1, 1, 212, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9494, 8, '第十七章 上马为贼（一）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805957_945356_第十七章_上马为贼（一）.txt', 'novel/将夜/1783491805957_945356_第十七章_上马为贼（一）.txt', 3146, 1, 1, 213, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9495, 8, '第十八章 上马为贼（二）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805985_145909_第十八章_上马为贼（二）.txt', 'novel/将夜/1783491805985_145909_第十八章_上马为贼（二）.txt', 3195, 1, 1, 214, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9496, 8, '第十九章 上马为贼（三）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491805996_618093_第十九章_上马为贼（三）.txt', 'novel/将夜/1783491805996_618093_第十九章_上马为贼（三）.txt', 3995, 1, 1, 215, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9497, 8, '第二十章 上马为贼（四）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806038_157049_第二十章_上马为贼（四）.txt', 'novel/将夜/1783491806038_157049_第二十章_上马为贼（四）.txt', 3196, 1, 1, 216, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9498, 8, '第二十一章 上马为贼（五）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806068_423946_第二十一章_上马为贼（五）.txt', 'novel/将夜/1783491806068_423946_第二十一章_上马为贼（五）.txt', 3194, 1, 1, 217, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9499, 8, '第二十二章 上马为贼（六）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806079_830132_第二十二章_上马为贼（六）.txt', 'novel/将夜/1783491806079_830132_第二十二章_上马为贼（六）.txt', 5128, 1, 1, 218, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9500, 8, '第二十三章 上马为贼（七）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806118_710981_第二十三章_上马为贼（七）.txt', 'novel/将夜/1783491806118_710981_第二十三章_上马为贼（七）.txt', 7211, 1, 1, 219, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9501, 8, '第二十四章 耻与为伍，所以留下', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806144_126284_第二十四章_耻与为伍，所以留下.txt', 'novel/将夜/1783491806144_126284_第二十四章_耻与为伍，所以留下.txt', 4084, 1, 1, 220, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9502, 8, '第二十五章 一念杀之，一符破之', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806153_78523_第二十五章_一念杀之，一符破之.txt', 'novel/将夜/1783491806153_78523_第二十五章_一念杀之，一符破之.txt', 4125, 1, 1, 221, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9503, 8, '第二十六章 胜利，与光明无关', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806201_755547_第二十六章_胜利，与光明无关.txt', 'novel/将夜/1783491806201_755547_第二十六章_胜利，与光明无关.txt', 5143, 1, 1, 222, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9504, 8, '第二十七章 不画眉，火焰与海水', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806241_134684_第二十七章_不画眉，火焰与海水.txt', 'novel/将夜/1783491806241_134684_第二十七章_不画眉，火焰与海水.txt', 5194, 1, 1, 223, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9505, 8, '第二十八章 马车上', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806253_981669_第二十八章_马车上.txt', 'novel/将夜/1783491806253_981669_第二十八章_马车上.txt', 6056, 1, 1, 224, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9506, 8, '第二十九章 入王庭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806277_753861_第二十九章_入王庭.txt', 'novel/将夜/1783491806277_753861_第二十九章_入王庭.txt', 4258, 1, 1, 225, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9507, 8, '第三十章 驻营地的选择', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806328_615677_第三十章_驻营地的选择.txt', 'novel/将夜/1783491806328_615677_第三十章_驻营地的选择.txt', 2104, 1, 1, 226, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9508, 8, '第三十一章 大黑与小雪（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806343_893318_第三十一章_大黑与小雪（上）.txt', 'novel/将夜/1783491806343_893318_第三十一章_大黑与小雪（上）.txt', 3186, 1, 1, 227, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9509, 8, '第三十二章 大黑与小雪（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806349_26326_第三十二章_大黑与小雪（下）.txt', 'novel/将夜/1783491806349_26326_第三十二章_大黑与小雪（下）.txt', 5181, 1, 1, 228, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9510, 8, '第三十三章 荒原的夜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806409_617191_第三十三章_荒原的夜.txt', 'novel/将夜/1783491806409_617191_第三十三章_荒原的夜.txt', 6303, 1, 1, 229, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9511, 8, '第三十四章 书痴世界观改造的第一次验收及花痴的伤恸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806419_816621_第三十四章_书痴世界观改造的第一次验收及花痴的伤恸.txt', 'novel/将夜/1783491806419_816621_第三十四章_书痴世界观改造的第一次验收及花痴的伤恸.txt', 4385, 1, 1, 230, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9512, 8, '第三十五章 小密探的前途', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806433_354527_第三十五章_小密探的前途.txt', 'novel/将夜/1783491806433_354527_第三十五章_小密探的前途.txt', 3258, 1, 1, 231, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9513, 8, '第三十六章 与小人物的最终告别', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806512_331984_第三十六章_与小人物的最终告别.txt', 'novel/将夜/1783491806512_331984_第三十六章_与小人物的最终告别.txt', 6060, 1, 1, 232, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9514, 8, '第三十七章 难道我会说假话？（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806520_806167_第三十七章_难道我会说假话？（上）.txt', 'novel/将夜/1783491806520_806167_第三十七章_难道我会说假话？（上）.txt', 3133, 1, 1, 233, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9515, 8, '第三十八章 难道我会说假话？（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806536_781307_第三十八章_难道我会说假话？（中）.txt', 'novel/将夜/1783491806536_781307_第三十八章_难道我会说假话？（中）.txt', 6013, 1, 1, 234, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9516, 8, '第三十九章 难道我会说假话？（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806650_770758_第三十九章_难道我会说假话？（下）.txt', 'novel/将夜/1783491806650_770758_第三十九章_难道我会说假话？（下）.txt', 4221, 1, 1, 235, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9517, 8, '第四十章 棘杖稍吐胸中气', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806660_595753_第四十章_棘杖稍吐胸中气.txt', 'novel/将夜/1783491806660_595753_第四十章_棘杖稍吐胸中气.txt', 3238, 1, 1, 236, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9518, 8, '第四十一章 彼之道，好久不见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806666_782262_第四十一章_彼之道，好久不见.txt', 'novel/将夜/1783491806666_782262_第四十一章_彼之道，好久不见.txt', 4275, 1, 1, 237, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9519, 8, '第四十二章 笔乱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806728_178635_第四十二章_笔乱.txt', 'novel/将夜/1783491806728_178635_第四十二章_笔乱.txt', 3138, 1, 1, 238, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9520, 8, '第四十三章 那些放不下的事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806750_272390_第四十三章_那些放不下的事.txt', 'novel/将夜/1783491806750_272390_第四十三章_那些放不下的事.txt', 5212, 1, 1, 239, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9521, 8, '第四十四章 那些不值钱的事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806764_507266_第四十四章_那些不值钱的事.txt', 'novel/将夜/1783491806764_507266_第四十四章_那些不值钱的事.txt', 2299, 1, 1, 240, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9522, 8, '第四十五章 小停顿', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806822_448710_第四十五章_小停顿.txt', 'novel/将夜/1783491806822_448710_第四十五章_小停顿.txt', 2285, 1, 1, 241, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9523, 8, '第四十六章 黄泥砚，白雪地', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806844_78210_第四十六章_黄泥砚，白雪地.txt', 'novel/将夜/1783491806844_78210_第四十六章_黄泥砚，白雪地.txt', 5187, 1, 1, 242, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9524, 8, '第四十七章 荒人，有点意思', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806874_346701_第四十七章_荒人，有点意思.txt', 'novel/将夜/1783491806874_346701_第四十七章_荒人，有点意思.txt', 4120, 1, 1, 243, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9525, 8, '第四十八章 这事，挺没意思', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806908_664708_第四十八章_这事，挺没意思.txt', 'novel/将夜/1783491806908_664708_第四十八章_这事，挺没意思.txt', 3038, 1, 1, 244, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9526, 8, '第四十九章 睽违千年的裁决', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806923_922951_第四十九章_睽违千年的裁决.txt', 'novel/将夜/1783491806923_922951_第四十九章_睽违千年的裁决.txt', 3104, 1, 1, 245, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9527, 8, '第五十章 一刀破樊笼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806956_902063_第五十章_一刀破樊笼.txt', 'novel/将夜/1783491806956_902063_第五十章_一刀破樊笼.txt', 4329, 1, 1, 246, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9528, 8, '第五十一章 白雪墨眉不相欺', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491806998_393293_第五十一章_白雪墨眉不相欺.txt', 'novel/将夜/1783491806998_393293_第五十一章_白雪墨眉不相欺.txt', 5278, 1, 1, 247, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9529, 8, '第五十二章 有人在山里', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807025_557175_第五十二章_有人在山里.txt', 'novel/将夜/1783491807025_557175_第五十二章_有人在山里.txt', 3150, 1, 1, 248, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9530, 8, '第五十三章 一场修行的开端', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807028_881373_第五十三章_一场修行的开端.txt', 'novel/将夜/1783491807028_881373_第五十三章_一场修行的开端.txt', 6291, 1, 1, 249, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9531, 8, '第五十四章 桃花朵朵开', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807081_951426_第五十四章_桃花朵朵开.txt', 'novel/将夜/1783491807081_951426_第五十四章_桃花朵朵开.txt', 4143, 1, 1, 250, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9532, 8, '第五十五章 因为痴，故不惜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807105_888991_第五十五章_因为痴，故不惜.txt', 'novel/将夜/1783491807105_888991_第五十五章_因为痴，故不惜.txt', 5480, 1, 1, 251, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9533, 8, '第五十六章 雪崖之上怨憎会', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807154_164082_第五十六章_雪崖之上怨憎会.txt', 'novel/将夜/1783491807154_164082_第五十六章_雪崖之上怨憎会.txt', 5042, 1, 1, 252, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9534, 8, '第五十七章 破境之约', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807168_231886_第五十七章_破境之约.txt', 'novel/将夜/1783491807168_231886_第五十七章_破境之约.txt', 4304, 1, 1, 253, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9535, 8, '第五十八章 谷中之湖', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807232_269279_第五十八章_谷中之湖.txt', 'novel/将夜/1783491807232_269279_第五十八章_谷中之湖.txt', 3165, 1, 1, 254, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9536, 8, '第五十九章 大明湖之钓', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807256_922037_第五十九章_大明湖之钓.txt', 'novel/将夜/1783491807256_922037_第五十九章_大明湖之钓.txt', 3163, 1, 1, 255, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9537, 8, '第六十章 有所思', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807271_994166_第六十章_有所思.txt', 'novel/将夜/1783491807271_994166_第六十章_有所思.txt', 3120, 1, 1, 256, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9538, 8, '第六十一章 烹小鲜，得大道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807328_783190_第六十一章_烹小鲜，得大道.txt', 'novel/将夜/1783491807328_783190_第六十一章_烹小鲜，得大道.txt', 3584, 1, 1, 257, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9539, 8, '第六十二章 毁灭人生的一箭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807334_446087_第六十二章_毁灭人生的一箭.txt', 'novel/将夜/1783491807334_446087_第六十二章_毁灭人生的一箭.txt', 4560, 1, 1, 258, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9540, 8, '第六十三章 不知命，知命，宁缺的命', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807388_940558_第六十三章_不知命，知命，宁缺的命.txt', 'novel/将夜/1783491807388_940558_第六十三章_不知命，知命，宁缺的命.txt', 4219, 1, 1, 259, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9541, 8, '第六十四章 痴于道者，歌以咏之', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807420_827613_第六十四章_痴于道者，歌以咏之.txt', 'novel/将夜/1783491807420_827613_第六十四章_痴于道者，歌以咏之.txt', 3332, 1, 1, 260, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9542, 8, '第六十五章 立于冰者，言以杀之', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807432_507551_第六十五章_立于冰者，言以杀之.txt', 'novel/将夜/1783491807432_507551_第六十五章_立于冰者，言以杀之.txt', 3420, 1, 1, 261, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9543, 8, '第六十六章 一鱼万法', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807455_468438_第六十六章_一鱼万法.txt', 'novel/将夜/1783491807455_468438_第六十六章_一鱼万法.txt', 3086, 1, 1, 262, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9544, 8, '第六十七章 大明湖开', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807496_700970_第六十七章_大明湖开.txt', 'novel/将夜/1783491807496_700970_第六十七章_大明湖开.txt', 3288, 1, 1, 263, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9545, 8, '第六十八章 何以浇块垒（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807526_940003_第六十八章_何以浇块垒（上）.txt', 'novel/将夜/1783491807526_940003_第六十八章_何以浇块垒（上）.txt', 3255, 1, 1, 264, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9546, 8, '第六十九章 何以浇块垒（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807531_90673_第六十九章_何以浇块垒（下）.txt', 'novel/将夜/1783491807531_90673_第六十九章_何以浇块垒（下）.txt', 3016, 1, 1, 265, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9547, 8, '第七十章 前人意，后人痴', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807574_91_第七十章_前人意，后人痴.txt', 'novel/将夜/1783491807574_91_第七十章_前人意，后人痴.txt', 3272, 1, 1, 266, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9548, 8, '第七十一章 伟大与渺小的石洞', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807627_150948_第七十一章_伟大与渺小的石洞.txt', 'novel/将夜/1783491807627_150948_第七十一章_伟大与渺小的石洞.txt', 3190, 1, 1, 267, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9549, 8, '第七十二章 当年某人曾来过', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807642_968111_第七十二章_当年某人曾来过.txt', 'novel/将夜/1783491807642_968111_第七十二章_当年某人曾来过.txt', 3082, 1, 1, 268, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9550, 8, '第七十三章 白骨山中一枯僧', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807647_132966_第七十三章_白骨山中一枯僧.txt', 'novel/将夜/1783491807647_132966_第七十三章_白骨山中一枯僧.txt', 3262, 1, 1, 269, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9551, 8, '第七十四章 莲生三十二（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807696_670726_第七十四章_莲生三十二（上）.txt', 'novel/将夜/1783491807696_670726_第七十四章_莲生三十二（上）.txt', 3122, 1, 1, 270, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9552, 8, '第七十五章 莲生三十二（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807712_483166_第七十五章_莲生三十二（下）.txt', 'novel/将夜/1783491807712_483166_第七十五章_莲生三十二（下）.txt', 3215, 1, 1, 271, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9553, 8, '第七十六章 入魔（一）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807719_382209_第七十六章_入魔（一）.txt', 'novel/将夜/1783491807719_382209_第七十六章_入魔（一）.txt', 3231, 1, 1, 272, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9554, 8, '第七十七章 入魔（二）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807778_443974_第七十七章_入魔（二）.txt', 'novel/将夜/1783491807778_443974_第七十七章_入魔（二）.txt', 3444, 1, 1, 273, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9555, 8, '第七十八章 入魔（三）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807800_732054_第七十八章_入魔（三）.txt', 'novel/将夜/1783491807800_732054_第七十八章_入魔（三）.txt', 3206, 1, 1, 274, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9556, 8, '第七十九章 入魔（四）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807812_391137_第七十九章_入魔（四）.txt', 'novel/将夜/1783491807812_391137_第七十九章_入魔（四）.txt', 3084, 1, 1, 275, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9557, 8, '第八十章 入魔（五）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807857_66273_第八十章_入魔（五）.txt', 'novel/将夜/1783491807857_66273_第八十章_入魔（五）.txt', 3414, 1, 1, 276, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9558, 8, '第八十一章 入魔（六）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807890_759715_第八十一章_入魔（六）.txt', 'novel/将夜/1783491807890_759715_第八十一章_入魔（六）.txt', 3279, 1, 1, 277, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9559, 8, '第八十二章 入魔（七）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807917_394363_第八十二章_入魔（七）.txt', 'novel/将夜/1783491807917_394363_第八十二章_入魔（七）.txt', 4050, 1, 1, 278, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9560, 8, '第八十三章 入魔（八）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807935_989565_第八十三章_入魔（八）.txt', 'novel/将夜/1783491807935_989565_第八十三章_入魔（八）.txt', 4077, 1, 1, 279, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9561, 8, '第八十四章 入魔（九）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491807961_12160_第八十四章_入魔（九）.txt', 'novel/将夜/1783491807961_12160_第八十四章_入魔（九）.txt', 3324, 1, 1, 280, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9562, 8, '第八十五章 入魔（十）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808007_561407_第八十五章_入魔（十）.txt', 'novel/将夜/1783491808007_561407_第八十五章_入魔（十）.txt', 3145, 1, 1, 281, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9563, 8, '第八十六章 入魔（十一）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808009_299279_第八十六章_入魔（十一）.txt', 'novel/将夜/1783491808009_299279_第八十六章_入魔（十一）.txt', 4236, 1, 1, 282, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9564, 8, '第八十七章 入魔（十二）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808075_174197_第八十七章_入魔（十二）.txt', 'novel/将夜/1783491808075_174197_第八十七章_入魔（十二）.txt', 3332, 1, 1, 283, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9565, 8, '第八十八章 入魔（十三）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808078_14337_第八十八章_入魔（十三）.txt', 'novel/将夜/1783491808078_14337_第八十八章_入魔（十三）.txt', 4088, 1, 1, 284, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9566, 8, '第八十九章 入魔（十四）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808086_618295_第八十九章_入魔（十四）.txt', 'novel/将夜/1783491808086_618295_第八十九章_入魔（十四）.txt', 2200, 1, 1, 285, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9567, 8, '第九十章 入魔（十五）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808155_157184_第九十章_入魔（十五）.txt', 'novel/将夜/1783491808155_157184_第九十章_入魔（十五）.txt', 3057, 1, 1, 286, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9568, 8, '第九十一章 同一个夜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808166_63316_第九十一章_同一个夜.txt', 'novel/将夜/1783491808166_63316_第九十一章_同一个夜.txt', 2399, 1, 1, 287, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9569, 8, '第九十二章 世间哪里有闲人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808230_976644_第九十二章_世间哪里有闲人.txt', 'novel/将夜/1783491808230_976644_第九十二章_世间哪里有闲人.txt', 4204, 1, 1, 288, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9570, 8, '第九十三章 明日黄花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808239_753876_第九十三章_明日黄花.txt', 'novel/将夜/1783491808239_753876_第九十三章_明日黄花.txt', 4237, 1, 1, 289, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9571, 8, '第九十四章 燃烧的黑眸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808252_362872_第九十四章_燃烧的黑眸.txt', 'novel/将夜/1783491808252_362872_第九十四章_燃烧的黑眸.txt', 4036, 1, 1, 290, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9572, 8, '第九十五章 松烟洗新瓮', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808308_738247_第九十五章_松烟洗新瓮.txt', 'novel/将夜/1783491808308_738247_第九十五章_松烟洗新瓮.txt', 4107, 1, 1, 291, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9573, 8, '第九十六章 该谁走？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808318_183759_第九十六章_该谁走？.txt', 'novel/将夜/1783491808318_183759_第九十六章_该谁走？.txt', 3172, 1, 1, 292, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9574, 8, '第九十七章 来相见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808340_51138_第九十七章_来相见.txt', 'novel/将夜/1783491808340_51138_第九十七章_来相见.txt', 3199, 1, 1, 293, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9575, 8, '第九十八章 何如下棋聊天吃碗面？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808384_128876_第九十八章_何如下棋聊天吃碗面？.txt', 'novel/将夜/1783491808384_128876_第九十八章_何如下棋聊天吃碗面？.txt', 3202, 1, 1, 294, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9576, 8, '第九十九章 偷偷地，在一起', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808394_782953_第九十九章_偷偷地，在一起.txt', 'novel/将夜/1783491808394_782953_第九十九章_偷偷地，在一起.txt', 3070, 1, 1, 295, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9577, 8, '第一百章 围巷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808417_688870_第一百章_围巷.txt', 'novel/将夜/1783491808417_688870_第一百章_围巷.txt', 4203, 1, 1, 296, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9578, 8, '第一百零一章 一步山崖', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808462_716230_第一百零一章_一步山崖.txt', 'novel/将夜/1783491808462_716230_第一百零一章_一步山崖.txt', 3067, 1, 1, 297, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9579, 8, '第一百零二章 在那天之外', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808477_932520_第一百零二章_在那天之外.txt', 'novel/将夜/1783491808477_932520_第一百零二章_在那天之外.txt', 2156, 1, 1, 298, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9580, 8, '第一百零三章 新瓮，旧瓮，灰如雪', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808503_970173_第一百零三章_新瓮，旧瓮，灰如雪.txt', 'novel/将夜/1783491808503_970173_第一百零三章_新瓮，旧瓮，灰如雪.txt', 3125, 1, 1, 299, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9581, 8, '第一百零四章 药酒传人土豆灰', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808547_472901_第一百零四章_药酒传人土豆灰.txt', 'novel/将夜/1783491808547_472901_第一百零四章_药酒传人土豆灰.txt', 4105, 1, 1, 300, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9582, 8, '第一百零五章 不杀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808552_877981_第一百零五章_不杀.txt', 'novel/将夜/1783491808552_877981_第一百零五章_不杀.txt', 3219, 1, 1, 301, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9583, 8, '第一百零六章 各自满足', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808681_404203_第一百零六章_各自满足.txt', 'novel/将夜/1783491808681_404203_第一百零六章_各自满足.txt', 3097, 1, 1, 302, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9584, 8, '第一百零七章 青春作伴好还乡', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808760_231618_第一百零七章_青春作伴好还乡.txt', 'novel/将夜/1783491808760_231618_第一百零七章_青春作伴好还乡.txt', 3120, 1, 1, 303, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9585, 8, '第一百零八章 从天而降的身影', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808858_894193_第一百零八章_从天而降的身影.txt', 'novel/将夜/1783491808858_894193_第一百零八章_从天而降的身影.txt', 3294, 1, 1, 304, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9586, 8, '第一百零九章 书院之耻登上历史舞台的开端', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808893_850899_第一百零九章_书院之耻登上历史舞台的开端.txt', 'novel/将夜/1783491808893_850899_第一百零九章_书院之耻登上历史舞台的开端.txt', 3149, 1, 1, 305, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9587, 8, '第一百一十章 四人行，有人踏湖而行', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808941_16372_第一百一十章_四人行，有人踏湖而行.txt', 'novel/将夜/1783491808941_16372_第一百一十章_四人行，有人踏湖而行.txt', 3245, 1, 1, 306, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9588, 8, '第一百一十一章 一声轻噫，粉墨登场', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808974_688394_第一百一十一章_一声轻噫，粉墨登场.txt', 'novel/将夜/1783491808974_688394_第一百一十一章_一声轻噫，粉墨登场.txt', 3026, 1, 1, 307, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9589, 8, '第一百一十二章 世间对宁缺的欢迎是……', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491808987_223012_第一百一十二章_世间对宁缺的欢迎是…….txt', 'novel/将夜/1783491808987_223012_第一百一十二章_世间对宁缺的欢迎是…….txt', 3248, 1, 1, 308, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9590, 8, '第一百一十三章 一个无法停下的拳头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809017_459278_第一百一十三章_一个无法停下的拳头.txt', 'novel/将夜/1783491809017_459278_第一百一十三章_一个无法停下的拳头.txt', 3042, 1, 1, 309, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9591, 8, '第一百一十四章 书院大师兄', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809046_673282_第一百一十四章_书院大师兄.txt', 'novel/将夜/1783491809046_673282_第一百一十四章_书院大师兄.txt', 2108, 1, 1, 310, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9592, 8, '第一百一十五章 又有个人从天上跳了下来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809072_434347_第一百一十五章_又有个人从天上跳了下来.txt', 'novel/将夜/1783491809072_434347_第一百一十五章_又有个人从天上跳了下来.txt', 3076, 1, 1, 311, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9593, 8, '第一百一十六章 我们只是路人（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809090_829645_第一百一十六章_我们只是路人（上）.txt', 'novel/将夜/1783491809090_829645_第一百一十六章_我们只是路人（上）.txt', 3299, 1, 1, 312, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9594, 8, '第一百一十七章 我们只是路人（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809127_636993_第一百一十七章_我们只是路人（下）.txt', 'novel/将夜/1783491809127_636993_第一百一十七章_我们只是路人（下）.txt', 3392, 1, 1, 313, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9595, 8, '第一百一十八章 人生何其苦', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809155_479497_第一百一十八章_人生何其苦.txt', 'novel/将夜/1783491809155_479497_第一百一十八章_人生何其苦.txt', 3392, 1, 1, 314, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9596, 8, '第一百一十九章 都是别人苦（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809174_333389_第一百一十九章_都是别人苦（上）.txt', 'novel/将夜/1783491809174_333389_第一百一十九章_都是别人苦（上）.txt', 3303, 1, 1, 315, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9597, 8, '第一百二十章 都是别人苦（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809279_703697_第一百二十章_都是别人苦（下）.txt', 'novel/将夜/1783491809279_703697_第一百二十章_都是别人苦（下）.txt', 3356, 1, 1, 316, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9598, 8, '第一百二十一章 天书现世，日后之事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809291_98896_第一百二十一章_天书现世，日后之事.txt', 'novel/将夜/1783491809291_98896_第一百二十一章_天书现世，日后之事.txt', 3046, 1, 1, 317, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9599, 8, '第一百二十二章 车厢里的两个字', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809368_388056_第一百二十二章_车厢里的两个字.txt', 'novel/将夜/1783491809368_388056_第一百二十二章_车厢里的两个字.txt', 3079, 1, 1, 318, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9600, 8, '第一百二十三章 痴于花者，默然随之', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809371_645469_第一百二十三章_痴于花者，默然随之.txt', 'novel/将夜/1783491809371_645469_第一百二十三章_痴于花者，默然随之.txt', 3200, 1, 1, 319, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9601, 8, '第一百二十四章 在荒原的北方呼唤爱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809465_685113_第一百二十四章_在荒原的北方呼唤爱.txt', 'novel/将夜/1783491809465_685113_第一百二十四章_在荒原的北方呼唤爱.txt', 3195, 1, 1, 320, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9602, 8, '第一百二十五章 不如不争，不如不见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809474_623820_第一百二十五章_不如不争，不如不见.txt', 'novel/将夜/1783491809474_623820_第一百二十五章_不如不争，不如不见.txt', 4199, 1, 1, 321, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9603, 8, '第一百二十六章 王子与乞丐', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809541_608858_第一百二十六章_王子与乞丐.txt', 'novel/将夜/1783491809541_608858_第一百二十六章_王子与乞丐.txt', 3153, 1, 1, 322, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9604, 8, '第一百二十七章 血馒头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809574_675934_第一百二十七章_血馒头.txt', 'novel/将夜/1783491809574_675934_第一百二十七章_血馒头.txt', 3033, 1, 1, 323, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9605, 8, '第一百二十八章 土阳城中，黑毫如血', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809615_184424_第一百二十八章_土阳城中，黑毫如血.txt', 'novel/将夜/1783491809615_184424_第一百二十八章_土阳城中，黑毫如血.txt', 3182, 1, 1, 324, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9606, 8, '第一百二十九章 汝虽未老，但请归老', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491809701_255347_第一百二十九章_汝虽未老，但请归老.txt', 'novel/将夜/1783491809701_255347_第一百二十九章_汝虽未老，但请归老.txt', 3304, 1, 1, 325, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9607, 8, '第一百三十章 每个人的颈间都有一根链子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810057_635210_第一百三十章_每个人的颈间都有一根链子.txt', 'novel/将夜/1783491810057_635210_第一百三十章_每个人的颈间都有一根链子.txt', 3129, 1, 1, 326, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9608, 8, '第一百三十一章 心灰意不冷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810071_930514_第一百三十一章_心灰意不冷.txt', 'novel/将夜/1783491810071_930514_第一百三十一章_心灰意不冷.txt', 3157, 1, 1, 327, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9609, 8, '第一百三十二章 那道气醒了过来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810179_301294_第一百三十二章_那道气醒了过来.txt', 'novel/将夜/1783491810179_301294_第一百三十二章_那道气醒了过来.txt', 3108, 1, 1, 328, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9610, 8, '第一百三十三章 那片雪飘了下来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810286_179072_第一百三十三章_那片雪飘了下来.txt', 'novel/将夜/1783491810286_179072_第一百三十三章_那片雪飘了下来.txt', 3159, 1, 1, 329, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9611, 8, '第一百三十四章 那颗头爆了开来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810294_882173_第一百三十四章_那颗头爆了开来.txt', 'novel/将夜/1783491810294_882173_第一百三十四章_那颗头爆了开来.txt', 3487, 1, 1, 330, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9612, 8, '第一百三十五章 初一，巷有雪', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810367_615532_第一百三十五章_初一，巷有雪.txt', 'novel/将夜/1783491810367_615532_第一百三十五章_初一，巷有雪.txt', 3073, 1, 1, 331, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9613, 8, '第一百三十六章 桑桑眼中无血', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810390_936918_第一百三十六章_桑桑眼中无血.txt', 'novel/将夜/1783491810390_936918_第一百三十六章_桑桑眼中无血.txt', 3150, 1, 1, 332, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9614, 8, '第一百三十七章 小手中握着的将来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810486_61351_第一百三十七章_小手中握着的将来.txt', 'novel/将夜/1783491810486_61351_第一百三十七章_小手中握着的将来.txt', 3169, 1, 1, 333, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9615, 8, '第一百三十八章 你终究只是知命以下无敌', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810507_247359_第一百三十八章_你终究只是知命以下无敌.txt', 'novel/将夜/1783491810507_247359_第一百三十八章_你终究只是知命以下无敌.txt', 3295, 1, 1, 334, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9616, 8, '第一百三十九章 来自俗世的警惕', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810542_105540_第一百三十九章_来自俗世的警惕.txt', 'novel/将夜/1783491810542_105540_第一百三十九章_来自俗世的警惕.txt', 3485, 1, 1, 335, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9617, 8, '第一百四十章 不曾疑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810567_138333_第一百四十章_不曾疑.txt', 'novel/将夜/1783491810567_138333_第一百四十章_不曾疑.txt', 3057, 1, 1, 336, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9618, 8, '第一百四十一章 无来由', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810612_660085_第一百四十一章_无来由.txt', 'novel/将夜/1783491810612_660085_第一百四十一章_无来由.txt', 3218, 1, 1, 337, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9619, 8, '第一百四十二章 鸽子汤（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810617_432161_第一百四十二章_鸽子汤（上）.txt', 'novel/将夜/1783491810617_432161_第一百四十二章_鸽子汤（上）.txt', 3196, 1, 1, 338, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9620, 8, '第一百四十三章 鸽子汤（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810654_876896_第一百四十三章_鸽子汤（下）.txt', 'novel/将夜/1783491810654_876896_第一百四十三章_鸽子汤（下）.txt', 3131, 1, 1, 339, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9621, 8, '第一百四十四章 没有你，我困不着觉', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810702_501624_第一百四十四章_没有你，我困不着觉.txt', 'novel/将夜/1783491810702_501624_第一百四十四章_没有你，我困不着觉.txt', 3288, 1, 1, 340, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9622, 8, '第一百四十五章 新友故旧，重逢初看', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810714_708414_第一百四十五章_新友故旧，重逢初看.txt', 'novel/将夜/1783491810714_708414_第一百四十五章_新友故旧，重逢初看.txt', 3280, 1, 1, 341, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9623, 8, '第一百四十六章 埋瓮', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810719_508198_第一百四十六章_埋瓮.txt', 'novel/将夜/1783491810719_508198_第一百四十六章_埋瓮.txt', 3185, 1, 1, 342, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9624, 8, '第一百四十七章 书院之直', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810772_294657_第一百四十七章_书院之直.txt', 'novel/将夜/1783491810772_294657_第一百四十七章_书院之直.txt', 3090, 1, 1, 343, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9625, 8, '第一百四十八章 比刀更重，比箭更快', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810795_70553_第一百四十八章_比刀更重，比箭更快.txt', 'novel/将夜/1783491810795_70553_第一百四十八章_比刀更重，比箭更快.txt', 3379, 1, 1, 344, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9626, 8, '第一百四十九章 入世之人（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810834_669679_第一百四十九章_入世之人（上）.txt', 'novel/将夜/1783491810834_669679_第一百四十九章_入世之人（上）.txt', 3214, 1, 1, 345, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9627, 8, '第一百五十章 入世之人（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810844_29523_第一百五十章_入世之人（中）.txt', 'novel/将夜/1783491810844_29523_第一百五十章_入世之人（中）.txt', 3311, 1, 1, 346, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9628, 8, '第一百五十一章 入世之人（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810919_67455_第一百五十一章_入世之人（下）.txt', 'novel/将夜/1783491810919_67455_第一百五十一章_入世之人（下）.txt', 3234, 1, 1, 347, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9629, 8, '第一百五十二章 来自烂柯寺的邀请', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491810936_750092_第一百五十二章_来自烂柯寺的邀请.txt', 'novel/将夜/1783491810936_750092_第一百五十二章_来自烂柯寺的邀请.txt', 3196, 1, 1, 348, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9630, 8, '第一百五十三章 鱼见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811002_485122_第一百五十三章_鱼见.txt', 'novel/将夜/1783491811002_485122_第一百五十三章_鱼见.txt', 3048, 1, 1, 349, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9631, 8, '第一百五十四章 雾隐', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811061_659050_第一百五十四章_雾隐.txt', 'novel/将夜/1783491811061_659050_第一百五十四章_雾隐.txt', 3101, 1, 1, 350, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9632, 8, '第一百五十五章 花落', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811064_287322_第一百五十五章_花落.txt', 'novel/将夜/1783491811064_287322_第一百五十五章_花落.txt', 3141, 1, 1, 351, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9633, 8, '第一百五十六章 红墙白雪，要你喜欢', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811125_549424_第一百五十六章_红墙白雪，要你喜欢.txt', 'novel/将夜/1783491811125_549424_第一百五十六章_红墙白雪，要你喜欢.txt', 3187, 1, 1, 352, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9634, 8, '第一百五十七章 书，书痴，书院', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811132_367954_第一百五十七章_书，书痴，书院.txt', 'novel/将夜/1783491811132_367954_第一百五十七章_书，书痴，书院.txt', 3147, 1, 1, 353, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9635, 8, '第一百五十八章 书院两条路线的战斗（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811145_688233_第一百五十八章_书院两条路线的战斗（上）.txt', 'novel/将夜/1783491811145_688233_第一百五十八章_书院两条路线的战斗（上）.txt', 3614, 1, 1, 354, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9636, 8, '第一百五十九章 书院两条路线的战斗（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811196_675678_第一百五十九章_书院两条路线的战斗（下）.txt', 'novel/将夜/1783491811196_675678_第一百五十九章_书院两条路线的战斗（下）.txt', 3137, 1, 1, 355, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9637, 8, '第一百六十章 我们都是小孩子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811225_514763_第一百六十章_我们都是小孩子.txt', 'novel/将夜/1783491811225_514763_第一百六十章_我们都是小孩子.txt', 3207, 1, 1, 356, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9638, 8, '第一百六十一章 苦孩子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811270_376256_第一百六十一章_苦孩子.txt', 'novel/将夜/1783491811270_376256_第一百六十一章_苦孩子.txt', 3292, 1, 1, 357, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9639, 8, '第一百六十二章 寻人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811287_749770_第一百六十二章_寻人.txt', 'novel/将夜/1783491811287_749770_第一百六十二章_寻人.txt', 3282, 1, 1, 358, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9640, 8, '第一百六十三章 不喜欢', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811362_33772_第一百六十三章_不喜欢.txt', 'novel/将夜/1783491811362_33772_第一百六十三章_不喜欢.txt', 3111, 1, 1, 359, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9641, 8, '第一百六十四章 骂湖', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811374_330466_第一百六十四章_骂湖.txt', 'novel/将夜/1783491811374_330466_第一百六十四章_骂湖.txt', 3246, 1, 1, 360, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9642, 8, '第一百六十五章 馒头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811400_833847_第一百六十五章_馒头.txt', 'novel/将夜/1783491811400_833847_第一百六十五章_馒头.txt', 3186, 1, 1, 361, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9643, 8, '第一百六十六章 人间云，血面佛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811448_132793_第一百六十六章_人间云，血面佛.txt', 'novel/将夜/1783491811448_132793_第一百六十六章_人间云，血面佛.txt', 3089, 1, 1, 362, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9644, 8, '第一百六十七章 杀人杀己皆因悲悯，骂佛笑佛皆因小脚', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811483_221888_第一百六十七章_杀人杀己皆因悲悯，骂佛笑佛皆因小脚.txt', 'novel/将夜/1783491811483_221888_第一百六十七章_杀人杀己皆因悲悯，骂佛笑佛皆因小脚.txt', 3478, 1, 1, 363, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9645, 8, '第一百六十八章 佛首与肉包', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811511_843198_第一百六十八章_佛首与肉包.txt', 'novel/将夜/1783491811511_843198_第一百六十八章_佛首与肉包.txt', 3222, 1, 1, 364, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9646, 8, '第一百六十九章 圆寂的大师', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811558_745379_第一百六十九章_圆寂的大师.txt', 'novel/将夜/1783491811558_745379_第一百六十九章_圆寂的大师.txt', 3388, 1, 1, 365, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9647, 8, '第一百七十章 剪烛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811567_469963_第一百七十章_剪烛.txt', 'novel/将夜/1783491811567_469963_第一百七十章_剪烛.txt', 3142, 1, 1, 366, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9648, 8, '第一百七十一章 松鹤楼纪事（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811591_365826_第一百七十一章_松鹤楼纪事（上）.txt', 'novel/将夜/1783491811591_365826_第一百七十一章_松鹤楼纪事（上）.txt', 3219, 1, 1, 367, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9649, 8, '第一百七十二章 松鹤楼纪事（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811657_452590_第一百七十二章_松鹤楼纪事（下）.txt', 'novel/将夜/1783491811657_452590_第一百七十二章_松鹤楼纪事（下）.txt', 3099, 1, 1, 368, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9650, 8, '第一百七十三章 不见忧怜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811732_603421_第一百七十三章_不见忧怜.txt', 'novel/将夜/1783491811732_603421_第一百七十三章_不见忧怜.txt', 3096, 1, 1, 369, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9651, 8, '第一百七十四章 粥与信，从前和以后', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811887_806848_第一百七十四章_粥与信，从前和以后.txt', 'novel/将夜/1783491811887_806848_第一百七十四章_粥与信，从前和以后.txt', 3141, 1, 1, 370, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9652, 8, '第一百七十五章 访亲、回京、凳上的小姑娘', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491811955_473585_第一百七十五章_访亲、回京、凳上的小姑娘.txt', 'novel/将夜/1783491811955_473585_第一百七十五章_访亲、回京、凳上的小姑娘.txt', 3348, 1, 1, 371, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9653, 8, '第一百七十六章 薄胸碎大石，厚颜震冬草', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812042_716256_第一百七十六章_薄胸碎大石，厚颜震冬草.txt', 'novel/将夜/1783491812042_716256_第一百七十六章_薄胸碎大石，厚颜震冬草.txt', 3109, 1, 1, 372, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9654, 8, '第一百七十七章 遇师，没有地位的可怜家伙们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812054_389967_第一百七十七章_遇师，没有地位的可怜家伙们.txt', 'novel/将夜/1783491812054_389967_第一百七十七章_遇师，没有地位的可怜家伙们.txt', 3102, 1, 1, 373, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9655, 8, '第一百七十八章 朋友的初见，夫子的惩罚', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812121_584250_第一百七十八章_朋友的初见，夫子的惩罚.txt', 'novel/将夜/1783491812121_584250_第一百七十八章_朋友的初见，夫子的惩罚.txt', 3432, 1, 1, 374, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9656, 8, '第一百七十九章 后山的师生和金兰树', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812137_240099_第一百七十九章_后山的师生和金兰树.txt', 'novel/将夜/1783491812137_240099_第一百七十九章_后山的师生和金兰树.txt', 3374, 1, 1, 375, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9657, 8, '第一百八十章 山崖之上望长安', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812149_318623_第一百八十章_山崖之上望长安.txt', 'novel/将夜/1783491812149_318623_第一百八十章_山崖之上望长安.txt', 3133, 1, 1, 376, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9658, 8, '第一百八十一章 崖洞囚徒的第一次越狱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812200_663614_第一百八十一章_崖洞囚徒的第一次越狱.txt', 'novel/将夜/1783491812200_663614_第一百八十一章_崖洞囚徒的第一次越狱.txt', 3186, 1, 1, 377, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9659, 8, '第一百八十二章 洗菜与挑担', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812242_821556_第一百八十二章_洗菜与挑担.txt', 'novel/将夜/1783491812242_821556_第一百八十二章_洗菜与挑担.txt', 3271, 1, 1, 378, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9660, 8, '第一百八十三章 曾欺天，须瞒地', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812273_705961_第一百八十三章_曾欺天，须瞒地.txt', 'novel/将夜/1783491812273_705961_第一百八十三章_曾欺天，须瞒地.txt', 3225, 1, 1, 379, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9661, 8, '第一百八十四章 解决问题有三种方法，或者一种', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812277_407673_第一百八十四章_解决问题有三种方法，或者一种.txt', 'novel/将夜/1783491812277_407673_第一百八十四章_解决问题有三种方法，或者一种.txt', 3162, 1, 1, 380, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9662, 8, '第一百八十五章 三本书（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812324_215340_第一百八十五章_三本书（上）.txt', 'novel/将夜/1783491812324_215340_第一百八十五章_三本书（上）.txt', 3183, 1, 1, 381, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9663, 8, '第一百八十六章 三本书（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812353_85849_第一百八十六章_三本书（下）.txt', 'novel/将夜/1783491812353_85849_第一百八十六章_三本书（下）.txt', 3158, 1, 1, 382, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9664, 8, '第一百八十七章 囚而养之（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812357_33051_第一百八十七章_囚而养之（上）.txt', 'novel/将夜/1783491812357_33051_第一百八十七章_囚而养之（上）.txt', 2291, 1, 1, 383, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9665, 8, '第一百八十八章 囚而养之（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812424_71815_第一百八十八章_囚而养之（下）.txt', 'novel/将夜/1783491812424_71815_第一百八十八章_囚而养之（下）.txt', 3098, 1, 1, 384, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9666, 8, '第一百八十九章 旧崖生新绿', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812435_50180_第一百八十九章_旧崖生新绿.txt', 'novel/将夜/1783491812435_50180_第一百八十九章_旧崖生新绿.txt', 3369, 1, 1, 385, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9667, 8, '第一百九十章 新东西，新学生', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812505_42811_第一百九十章_新东西，新学生.txt', 'novel/将夜/1783491812505_42811_第一百九十章_新东西，新学生.txt', 3120, 1, 1, 386, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9668, 8, '第一百九十一章 新一代的小师叔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812524_919893_第一百九十一章_新一代的小师叔.txt', 'novel/将夜/1783491812524_919893_第一百九十一章_新一代的小师叔.txt', 3149, 1, 1, 387, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9669, 8, '第一百九十二章 跳瀑布，说禽兽', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812605_249686_第一百九十二章_跳瀑布，说禽兽.txt', 'novel/将夜/1783491812605_249686_第一百九十二章_跳瀑布，说禽兽.txt', 3057, 1, 1, 388, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9670, 8, '第一百九十三章 书院来了位挑战者', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812629_171543_第一百九十三章_书院来了位挑战者.txt', 'novel/将夜/1783491812629_171543_第一百九十三章_书院来了位挑战者.txt', 3266, 1, 1, 389, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9671, 8, '第一百九十四章 扫地的老妇人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812631_397069_第一百九十四章_扫地的老妇人.txt', 'novel/将夜/1783491812631_397069_第一百九十四章_扫地的老妇人.txt', 5149, 1, 1, 390, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9672, 8, '第一百九十五章 穷举', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812690_934813_第一百九十五章_穷举.txt', 'novel/将夜/1783491812690_934813_第一百九十五章_穷举.txt', 3137, 1, 1, 391, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9673, 8, '第一百九十六章 春意等人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812770_990754_第一百九十六章_春意等人.txt', 'novel/将夜/1783491812770_990754_第一百九十六章_春意等人.txt', 3120, 1, 1, 392, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9674, 8, '第一百九十七章 最后一口气', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812773_598112_第一百九十七章_最后一口气.txt', 'novel/将夜/1783491812773_598112_第一百九十七章_最后一口气.txt', 5259, 1, 1, 393, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9675, 8, '第一百九十八章 第三本书', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812796_798033_第一百九十八章_第三本书.txt', 'novel/将夜/1783491812796_798033_第一百九十八章_第三本书.txt', 2143, 1, 1, 394, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9676, 8, '第一百九十九章 看天书', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812859_75531_第一百九十九章_看天书.txt', 'novel/将夜/1783491812859_75531_第一百九十九章_看天书.txt', 3112, 1, 1, 395, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9677, 8, '第二百章 夫子论夜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812872_918841_第二百章_夫子论夜.txt', 'novel/将夜/1783491812872_918841_第二百章_夫子论夜.txt', 3010, 1, 1, 396, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9678, 8, '第二百零一章 如果真有天道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812940_825628_第二百零一章_如果真有天道.txt', 'novel/将夜/1783491812940_825628_第二百零一章_如果真有天道.txt', 3175, 1, 1, 397, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9679, 8, '第二百零二章 不肯登场的书院之耻', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812960_489152_第二百零二章_不肯登场的书院之耻.txt', 'novel/将夜/1783491812960_489152_第二百零二章_不肯登场的书院之耻.txt', 3296, 1, 1, 398, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9680, 8, '第二百零三章 大热闹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491812966_435916_第二百零三章_大热闹.txt', 'novel/将夜/1783491812966_435916_第二百零三章_大热闹.txt', 3235, 1, 1, 399, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9681, 8, '第二百零四章 世间最强的……', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813035_157704_第二百零四章_世间最强的…….txt', 'novel/将夜/1783491813035_157704_第二百零四章_世间最强的…….txt', 3280, 1, 1, 400, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9682, 8, '第二百零五章 因为认得，所以拔刀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813048_632810_第二百零五章_因为认得，所以拔刀.txt', 'novel/将夜/1783491813048_632810_第二百零五章_因为认得，所以拔刀.txt', 3088, 1, 1, 401, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9683, 8, '第二百零六章 真正简单的一刀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813066_185909_第二百零六章_真正简单的一刀.txt', 'novel/将夜/1783491813066_185909_第二百零六章_真正简单的一刀.txt', 3105, 1, 1, 402, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9684, 8, '第二百零七章 凭什么不服？（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813135_651193_第二百零七章_凭什么不服？（上）.txt', 'novel/将夜/1783491813135_651193_第二百零七章_凭什么不服？（上）.txt', 2067, 1, 1, 403, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9685, 8, '第二百零八章 凭什么不服？（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813139_952273_第二百零八章_凭什么不服？（下）.txt', 'novel/将夜/1783491813139_952273_第二百零八章_凭什么不服？（下）.txt', 2014, 1, 1, 404, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9686, 8, '第二百零九章 书院一向有礼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813159_898860_第二百零九章_书院一向有礼.txt', 'novel/将夜/1783491813159_898860_第二百零九章_书院一向有礼.txt', 3073, 1, 1, 405, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9687, 8, '第二百一十章 如何证明', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813221_737143_第二百一十章_如何证明.txt', 'novel/将夜/1783491813221_737143_第二百一十章_如何证明.txt', 3103, 1, 1, 406, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9688, 8, '第二百一十一章 跪在神座前的少女', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813223_202699_第二百一十一章_跪在神座前的少女.txt', 'novel/将夜/1783491813223_202699_第二百一十一章_跪在神座前的少女.txt', 3071, 1, 1, 407, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9689, 8, '第二百一十二章 神座的继任者们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813240_282169_第二百一十二章_神座的继任者们.txt', 'novel/将夜/1783491813240_282169_第二百一十二章_神座的继任者们.txt', 3185, 1, 1, 408, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9690, 8, '第二百一十三章 不好糊弄的男人们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813291_856936_第二百一十三章_不好糊弄的男人们.txt', 'novel/将夜/1783491813291_856936_第二百一十三章_不好糊弄的男人们.txt', 3183, 1, 1, 409, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9691, 8, '第二百一十四章 借剑（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813309_300625_第二百一十四章_借剑（上）.txt', 'novel/将夜/1783491813309_300625_第二百一十四章_借剑（上）.txt', 3154, 1, 1, 410, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9692, 8, '第二百一十五章 借剑（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813326_380609_第二百一十五章_借剑（中）.txt', 'novel/将夜/1783491813326_380609_第二百一十五章_借剑（中）.txt', 3028, 1, 1, 411, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9693, 8, '第二百一十六章 借剑（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813386_573460_第二百一十六章_借剑（下）.txt', 'novel/将夜/1783491813386_573460_第二百一十六章_借剑（下）.txt', 2276, 1, 1, 412, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9694, 8, '第二百一十七章 舷畔的黑色桃花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813400_544123_第二百一十七章_舷畔的黑色桃花.txt', 'novel/将夜/1783491813400_544123_第二百一十七章_舷畔的黑色桃花.txt', 2222, 1, 1, 413, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9695, 8, '第二百一十八章 榕树下，池塘边', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813868_937084_第二百一十八章_榕树下，池塘边.txt', 'novel/将夜/1783491813868_937084_第二百一十八章_榕树下，池塘边.txt', 3155, 1, 1, 414, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9696, 8, '第二百一十九章 走吧，走吧', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813877_834518_第二百一十九章_走吧，走吧.txt', 'novel/将夜/1783491813877_834518_第二百一十九章_走吧，走吧.txt', 3150, 1, 1, 415, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9697, 8, '第二百二十章 三年后，西陵见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813896_131522_第二百二十章_三年后，西陵见.txt', 'novel/将夜/1783491813896_131522_第二百二十章_三年后，西陵见.txt', 3312, 1, 1, 416, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9698, 8, '第二百二十一章 小楼传说（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813944_702480_第二百二十一章_小楼传说（上）.txt', 'novel/将夜/1783491813944_702480_第二百二十一章_小楼传说（上）.txt', 3116, 1, 1, 417, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9699, 8, '第二百二十二章 小楼传说（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813972_345146_第二百二十二章_小楼传说（下）.txt', 'novel/将夜/1783491813972_345146_第二百二十二章_小楼传说（下）.txt', 3052, 1, 1, 418, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9700, 8, '第二百二十三章 拿得住，放不下', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491813989_234869_第二百二十三章_拿得住，放不下.txt', 'novel/将夜/1783491813989_234869_第二百二十三章_拿得住，放不下.txt', 3197, 1, 1, 419, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9701, 8, '第二百二十四章 将军（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814016_92304_第二百二十四章_将军（上）.txt', 'novel/将夜/1783491814016_92304_第二百二十四章_将军（上）.txt', 4074, 1, 1, 420, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9702, 8, '第二百二十五章 将军（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814066_307563_第二百二十五章_将军（下）.txt', 'novel/将夜/1783491814066_307563_第二百二十五章_将军（下）.txt', 2145, 1, 1, 421, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9703, 8, '第二百二十六章 朱雀认主', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814113_80640_第二百二十六章_朱雀认主.txt', 'novel/将夜/1783491814113_80640_第二百二十六章_朱雀认主.txt', 3099, 1, 1, 422, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9704, 8, '第二百二十七章 雨街，燃烧的人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814123_215818_第二百二十七章_雨街，燃烧的人.txt', 'novel/将夜/1783491814123_215818_第二百二十七章_雨街，燃烧的人.txt', 3169, 1, 1, 423, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9705, 8, '第二百二十八章 有阁无墙', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814181_854768_第二百二十八章_有阁无墙.txt', 'novel/将夜/1783491814181_854768_第二百二十八章_有阁无墙.txt', 3056, 1, 1, 424, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9706, 8, '第二百二十九章 你又在哪里？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814195_605904_第二百二十九章_你又在哪里？.txt', 'novel/将夜/1783491814195_605904_第二百二十九章_你又在哪里？.txt', 3150, 1, 1, 425, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9707, 8, '第二百三十章 不要脸之争，以及吹牛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814216_124579_第二百三十章_不要脸之争，以及吹牛.txt', 'novel/将夜/1783491814216_124579_第二百三十章_不要脸之争，以及吹牛.txt', 3198, 1, 1, 426, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9708, 8, '第二百三十一章 蓝花布包裹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814251_475467_第二百三十一章_蓝花布包裹.txt', 'novel/将夜/1783491814251_475467_第二百三十一章_蓝花布包裹.txt', 3285, 1, 1, 427, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9709, 8, '第二百三十二章 真迹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814283_324492_第二百三十二章_真迹.txt', 'novel/将夜/1783491814283_324492_第二百三十二章_真迹.txt', 3161, 1, 1, 428, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9710, 8, '第二百三十三章 卖书者言', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814311_662737_第二百三十三章_卖书者言.txt', 'novel/将夜/1783491814311_662737_第二百三十三章_卖书者言.txt', 4063, 1, 1, 429, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9711, 8, '第二百三十四章 来自南晋的买家', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814333_116588_第二百三十四章_来自南晋的买家.txt', 'novel/将夜/1783491814333_116588_第二百三十四章_来自南晋的买家.txt', 3095, 1, 1, 430, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9712, 8, '第二百三十五章 钱多了不起啊？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814382_788942_第二百三十五章_钱多了不起啊？.txt', 'novel/将夜/1783491814382_788942_第二百三十五章_钱多了不起啊？.txt', 3434, 1, 1, 431, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9713, 8, '第二百三十六章 买湖', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814487_495187_第二百三十六章_买湖.txt', 'novel/将夜/1783491814487_495187_第二百三十六章_买湖.txt', 3099, 1, 1, 432, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9714, 8, '第二百三十七章 斩草', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814574_647997_第二百三十七章_斩草.txt', 'novel/将夜/1783491814574_647997_第二百三十七章_斩草.txt', 3239, 1, 1, 433, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9715, 8, '第二百三十八章 破甲', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814649_417423_第二百三十八章_破甲.txt', 'novel/将夜/1783491814649_417423_第二百三十八章_破甲.txt', 4107, 1, 1, 434, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9716, 8, '第二百三十九章 炸溪', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814675_276673_第二百三十九章_炸溪.txt', 'novel/将夜/1783491814675_276673_第二百三十九章_炸溪.txt', 2361, 1, 1, 435, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9717, 8, '第二百四十章 绣花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814693_152510_第二百四十章_绣花.txt', 'novel/将夜/1783491814693_152510_第二百四十章_绣花.txt', 3072, 1, 1, 436, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9718, 8, '第二百四十一章 撕纸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814729_415461_第二百四十一章_撕纸.txt', 'novel/将夜/1783491814729_415461_第二百四十一章_撕纸.txt', 3136, 1, 1, 437, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9719, 8, '第二百四十二章 敛雷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814750_572085_第二百四十二章_敛雷.txt', 'novel/将夜/1783491814750_572085_第二百四十二章_敛雷.txt', 3055, 1, 1, 438, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9720, 8, '第二百四十三章 移树', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814772_497951_第二百四十三章_移树.txt', 'novel/将夜/1783491814772_497951_第二百四十三章_移树.txt', 3175, 1, 1, 439, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9721, 8, '第二百四十四章 种荷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814806_903763_第二百四十四章_种荷.txt', 'novel/将夜/1783491814806_903763_第二百四十四章_种荷.txt', 3202, 1, 1, 440, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9722, 8, '第二百四十五章 举伞', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814846_972349_第二百四十五章_举伞.txt', 'novel/将夜/1783491814846_972349_第二百四十五章_举伞.txt', 3238, 1, 1, 441, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9723, 8, '第二百四十六章 熬鹰', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814852_912938_第二百四十六章_熬鹰.txt', 'novel/将夜/1783491814852_912938_第二百四十六章_熬鹰.txt', 3416, 1, 1, 442, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9724, 8, '第二百四十七章 织柳', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814897_634387_第二百四十七章_织柳.txt', 'novel/将夜/1783491814897_634387_第二百四十七章_织柳.txt', 3137, 1, 1, 443, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9725, 8, '第二百四十八章 雨中院门外来了位浑身湿漉的少女道士', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814913_526234_第二百四十八章_雨中院门外来了位浑身湿漉的少女道士.txt', 'novel/将夜/1783491814913_526234_第二百四十八章_雨中院门外来了位浑身湿漉的少女道士.txt', 3076, 1, 1, 444, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9726, 8, '第二百四十九章 客至主不安', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814947_314072_第二百四十九章_客至主不安.txt', 'novel/将夜/1783491814947_314072_第二百四十九章_客至主不安.txt', 3318, 1, 1, 445, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9727, 8, '第二百五十章 粉笔，粉冰，粉遗憾', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814981_995549_第二百五十章_粉笔，粉冰，粉遗憾.txt', 'novel/将夜/1783491814981_995549_第二百五十章_粉笔，粉冰，粉遗憾.txt', 3218, 1, 1, 446, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9728, 8, '第二百五十一章 总有群星坠落的那时', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491814994_611276_第二百五十一章_总有群星坠落的那时.txt', 'novel/将夜/1783491814994_611276_第二百五十一章_总有群星坠落的那时.txt', 3300, 1, 1, 447, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9729, 8, '第二百五十二章 都有不堪回首的童年', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815041_692727_第二百五十二章_都有不堪回首的童年.txt', 'novel/将夜/1783491815041_692727_第二百五十二章_都有不堪回首的童年.txt', 2075, 1, 1, 448, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9730, 8, '第二百五十三章 夏意浓时人疲惫', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815061_272308_第二百五十三章_夏意浓时人疲惫.txt', 'novel/将夜/1783491815061_272308_第二百五十三章_夏意浓时人疲惫.txt', 3180, 1, 1, 449, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9731, 8, '第二百五十四章 我们一起修行吧（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815079_381001_第二百五十四章_我们一起修行吧（上）.txt', 'novel/将夜/1783491815079_381001_第二百五十四章_我们一起修行吧（上）.txt', 3091, 1, 1, 450, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9732, 8, '第二百五十五章 我们一起修行吧（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815153_570281_第二百五十五章_我们一起修行吧（下）.txt', 'novel/将夜/1783491815153_570281_第二百五十五章_我们一起修行吧（下）.txt', 3027, 1, 1, 451, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9733, 8, '第二百五十六章 何以越境而战之？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815189_942820_第二百五十六章_何以越境而战之？.txt', 'novel/将夜/1783491815189_942820_第二百五十六章_何以越境而战之？.txt', 3037, 1, 1, 452, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9734, 8, '第二百五十七章 一夜观剑遂画之', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815204_207193_第二百五十七章_一夜观剑遂画之.txt', 'novel/将夜/1783491815204_207193_第二百五十七章_一夜观剑遂画之.txt', 4194, 1, 1, 453, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9735, 8, '第二百五十八章 秋归', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815378_254205_第二百五十八章_秋归.txt', 'novel/将夜/1783491815378_254205_第二百五十八章_秋归.txt', 2297, 1, 1, 454, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9736, 8, '第二百五十九章 终归，已老', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815445_291782_第二百五十九章_终归，已老.txt', 'novel/将夜/1783491815445_291782_第二百五十九章_终归，已老.txt', 3415, 1, 1, 455, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9737, 8, '第二百六十章 当年事，如今如何？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815524_779213_第二百六十章_当年事，如今如何？.txt', 'novel/将夜/1783491815524_779213_第二百六十章_当年事，如今如何？.txt', 3169, 1, 1, 456, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9738, 8, '第二百六十一章 清河郡诸姓', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815567_514396_第二百六十一章_清河郡诸姓.txt', 'novel/将夜/1783491815567_514396_第二百六十一章_清河郡诸姓.txt', 3292, 1, 1, 457, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9739, 8, '第二百六十二章 渔翁与邀约', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815610_435817_第二百六十二章_渔翁与邀约.txt', 'novel/将夜/1783491815610_435817_第二百六十二章_渔翁与邀约.txt', 3366, 1, 1, 458, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9740, 8, '第二百六十三章 黄叶与白棋', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815623_78180_第二百六十三章_黄叶与白棋.txt', 'novel/将夜/1783491815623_78180_第二百六十三章_黄叶与白棋.txt', 3372, 1, 1, 459, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9741, 8, '第二百六十四章 看长安，别有法', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815644_247318_第二百六十四章_看长安，别有法.txt', 'novel/将夜/1783491815644_247318_第二百六十四章_看长安，别有法.txt', 3105, 1, 1, 460, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9742, 8, '第二百六十五章 街头论道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815762_871022_第二百六十五章_街头论道.txt', 'novel/将夜/1783491815762_871022_第二百六十五章_街头论道.txt', 3125, 1, 1, 461, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9743, 8, '第二百六十六章 小道观，真自在', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815781_713876_第二百六十六章_小道观，真自在.txt', 'novel/将夜/1783491815781_713876_第二百六十六章_小道观，真自在.txt', 3114, 1, 1, 462, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9744, 8, '第二百六十七章 秋意浓', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815793_315570_第二百六十七章_秋意浓.txt', 'novel/将夜/1783491815793_315570_第二百六十七章_秋意浓.txt', 3251, 1, 1, 463, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9745, 8, '第二百六十八章 传道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815906_768585_第二百六十八章_传道.txt', 'novel/将夜/1783491815906_768585_第二百六十八章_传道.txt', 3045, 1, 1, 464, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9746, 8, '第二百六十九章 授业', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491815930_942832_第二百六十九章_授业.txt', 'novel/将夜/1783491815930_942832_第二百六十九章_授业.txt', 3078, 1, 1, 465, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9747, 8, '第二百七十章 解惑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816022_931092_第二百七十章_解惑.txt', 'novel/将夜/1783491816022_931092_第二百七十章_解惑.txt', 3070, 1, 1, 466, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9748, 8, '第二百七十一章 冬至也', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816037_153870_第二百七十一章_冬至也.txt', 'novel/将夜/1783491816037_153870_第二百七十一章_冬至也.txt', 3067, 1, 1, 467, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9749, 8, '第二百七十二章 观雪怅然', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816050_288410_第二百七十二章_观雪怅然.txt', 'novel/将夜/1783491816050_288410_第二百七十二章_观雪怅然.txt', 3146, 1, 1, 468, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9750, 8, '第二百七十三章 这何尝不是一种领悟', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816104_798306_第二百七十三章_这何尝不是一种领悟.txt', 'novel/将夜/1783491816104_798306_第二百七十三章_这何尝不是一种领悟.txt', 3138, 1, 1, 469, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9751, 8, '第二百七十四章 唯一的选择', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816118_221265_第二百七十四章_唯一的选择.txt', 'novel/将夜/1783491816118_221265_第二百七十四章_唯一的选择.txt', 3490, 1, 1, 470, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9752, 8, '第二百七十五章 掌间有血，桥上有人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816130_940457_第二百七十五章_掌间有血，桥上有人.txt', 'novel/将夜/1783491816130_940457_第二百七十五章_掌间有血，桥上有人.txt', 3205, 1, 1, 471, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9753, 8, '第二百七十六章 那些被遗忘的名字', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816241_191482_第二百七十六章_那些被遗忘的名字.txt', 'novel/将夜/1783491816241_191482_第二百七十六章_那些被遗忘的名字.txt', 4152, 1, 1, 472, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9754, 8, '第二百七十七章 这不是书上写的故事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816306_889096_第二百七十七章_这不是书上写的故事.txt', 'novel/将夜/1783491816306_889096_第二百七十七章_这不是书上写的故事.txt', 2643, 1, 1, 473, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9755, 8, '第二百七十八章 旗展', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816511_71034_第二百七十八章_旗展.txt', 'novel/将夜/1783491816511_71034_第二百七十八章_旗展.txt', 3021, 1, 1, 474, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9756, 8, '第二百七十九章 雪落', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816561_371672_第二百七十九章_雪落.txt', 'novel/将夜/1783491816561_371672_第二百七十九章_雪落.txt', 3115, 1, 1, 475, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9757, 8, '第二百八十章 蝉鸣', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816569_390015_第二百八十章_蝉鸣.txt', 'novel/将夜/1783491816569_390015_第二百八十章_蝉鸣.txt', 3243, 1, 1, 476, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9758, 8, '第二百八十一章 霜降', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816625_211767_第二百八十一章_霜降.txt', 'novel/将夜/1783491816625_211767_第二百八十一章_霜降.txt', 3114, 1, 1, 477, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9759, 8, '第二百八十二章 井里井外', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816671_62268_第二百八十二章_井里井外.txt', 'novel/将夜/1783491816671_62268_第二百八十二章_井里井外.txt', 3294, 1, 1, 478, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9760, 8, '第二百八十三章 向来不是一人战', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816676_502862_第二百八十三章_向来不是一人战.txt', 'novel/将夜/1783491816676_502862_第二百八十三章_向来不是一人战.txt', 3126, 1, 1, 479, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9761, 8, '第二百八十四章 铁花铁箭相见欢', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816721_118973_第二百八十四章_铁花铁箭相见欢.txt', 'novel/将夜/1783491816721_118973_第二百八十四章_铁花铁箭相见欢.txt', 2167, 1, 1, 480, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9762, 8, '第二百八十五章 血旗不倒', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816765_181870_第二百八十五章_血旗不倒.txt', 'novel/将夜/1783491816765_181870_第二百八十五章_血旗不倒.txt', 4243, 1, 1, 481, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9763, 8, '第二百八十六章 枪', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816768_2793_第二百八十六章_枪.txt', 'novel/将夜/1783491816768_2793_第二百八十六章_枪.txt', 3237, 1, 1, 482, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9764, 8, '第二百八十七章 明枪', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816798_182142_第二百八十七章_明枪.txt', 'novel/将夜/1783491816798_182142_第二百八十七章_明枪.txt', 3237, 1, 1, 483, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9765, 8, '第二百八十八章 暗剑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816846_300750_第二百八十八章_暗剑.txt', 'novel/将夜/1783491816846_300750_第二百八十八章_暗剑.txt', 4859, 1, 1, 484, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9766, 8, '第二百八十九章 将军一战白头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816866_661780_第二百八十九章_将军一战白头.txt', 'novel/将夜/1783491816866_661780_第二百八十九章_将军一战白头.txt', 3138, 1, 1, 485, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9767, 8, '第二百九十章 摇篮曲', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816919_251127_第二百九十章_摇篮曲.txt', 'novel/将夜/1783491816919_251127_第二百九十章_摇篮曲.txt', 3124, 1, 1, 486, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9768, 8, '第二百九十一章 本命，桑桑唱歌给冬湖听', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816944_743438_第二百九十一章_本命，桑桑唱歌给冬湖听.txt', 'novel/将夜/1783491816944_743438_第二百九十一章_本命，桑桑唱歌给冬湖听.txt', 4870, 1, 1, 487, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9769, 8, '第二百九十二章 你死以后', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491816989_491440_第二百九十二章_你死以后.txt', 'novel/将夜/1783491816989_491440_第二百九十二章_你死以后.txt', 3121, 1, 1, 488, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9770, 8, '第二百九十三章 雪墙同门，冬林死敌', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817126_185572_第二百九十三章_雪墙同门，冬林死敌.txt', 'novel/将夜/1783491817126_185572_第二百九十三章_雪墙同门，冬林死敌.txt', 3453, 1, 1, 489, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9771, 8, '第二百九十四章 同一个世界，不同的想法', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817127_466493_第二百九十四章_同一个世界，不同的想法.txt', 'novel/将夜/1783491817127_466493_第二百九十四章_同一个世界，不同的想法.txt', 3319, 1, 1, 490, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9772, 8, '第二百九十五章 论剑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817202_713812_第二百九十五章_论剑.txt', 'novel/将夜/1783491817202_713812_第二百九十五章_论剑.txt', 3137, 1, 1, 491, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9773, 8, '第二百九十六章 扫墓', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817213_926513_第二百九十六章_扫墓.txt', 'novel/将夜/1783491817213_926513_第二百九十六章_扫墓.txt', 2186, 1, 1, 492, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9774, 8, '第二百九十七章 新生、落石以及崖畔的春游', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817283_789585_第二百九十七章_新生、落石以及崖畔的春游.txt', 'novel/将夜/1783491817283_789585_第二百九十七章_新生、落石以及崖畔的春游.txt', 6611, 1, 1, 493, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9775, 8, '第一章 春天的故事（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817414_211302_第一章_春天的故事（上）.txt', 'novel/将夜/1783491817414_211302_第一章_春天的故事（上）.txt', 3344, 1, 1, 494, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9776, 8, '第二章 春天的故事（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817418_978345_第二章_春天的故事（中）.txt', 'novel/将夜/1783491817418_978345_第二章_春天的故事（中）.txt', 3347, 1, 1, 495, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9777, 8, '第三章 春天的故事（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817444_42008_第三章_春天的故事（下）.txt', 'novel/将夜/1783491817444_42008_第三章_春天的故事（下）.txt', 3607, 1, 1, 496, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9778, 8, '第四章 又一个梦', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817575_750695_第四章_又一个梦.txt', 'novel/将夜/1783491817575_750695_第四章_又一个梦.txt', 3410, 1, 1, 497, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9779, 8, '第五章 桑桑的病', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817753_878137_第五章_桑桑的病.txt', 'novel/将夜/1783491817753_878137_第五章_桑桑的病.txt', 3264, 1, 1, 498, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9780, 8, '第六章 我们都看见了路尽头的夜色（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817836_617036_第六章_我们都看见了路尽头的夜色（上）.txt', 'novel/将夜/1783491817836_617036_第六章_我们都看见了路尽头的夜色（上）.txt', 3282, 1, 1, 499, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9781, 8, '第七章 我们都看见了路尽头的夜色（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491817885_885415_第七章_我们都看见了路尽头的夜色（下）.txt', 'novel/将夜/1783491817885_885415_第七章_我们都看见了路尽头的夜色（下）.txt', 3262, 1, 1, 500, '2026-07-08 14:23:38', '2026-07-08 14:23:38');
INSERT INTO `chapters` VALUES (9782, 8, '第八章 此去拜佛好不好', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491818905_663423_第八章_此去拜佛好不好.txt', 'novel/将夜/1783491818905_663423_第八章_此去拜佛好不好.txt', 3090, 1, 1, 501, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9783, 8, '第九章 日后夜临谁来罩？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491818906_378905_第九章_日后夜临谁来罩？.txt', 'novel/将夜/1783491818906_378905_第九章_日后夜临谁来罩？.txt', 3260, 1, 1, 502, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9784, 8, '第十章 只因为在人群中多看了你一眼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491818907_106426_第十章_只因为在人群中多看了你一眼.txt', 'novel/将夜/1783491818907_106426_第十章_只因为在人群中多看了你一眼.txt', 3414, 1, 1, 503, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9785, 8, '第十一章 小瓷瓶', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491818907_620445_第十一章_小瓷瓶.txt', 'novel/将夜/1783491818907_620445_第十一章_小瓷瓶.txt', 3097, 1, 1, 504, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9786, 8, '第十二章 小药丸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491818907_454654_第十二章_小药丸.txt', 'novel/将夜/1783491818907_454654_第十二章_小药丸.txt', 3186, 1, 1, 505, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9787, 8, '第十三章 临别惘然', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819084_390752_第十三章_临别惘然.txt', 'novel/将夜/1783491819084_390752_第十三章_临别惘然.txt', 3237, 1, 1, 506, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9788, 8, '第十四章 开天窗的黑色马车', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819231_71396_第十四章_开天窗的黑色马车.txt', 'novel/将夜/1783491819231_71396_第十四章_开天窗的黑色马车.txt', 3186, 1, 1, 507, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9789, 8, '第十五章 路遇', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819330_871321_第十五章_路遇.txt', 'novel/将夜/1783491819330_871321_第十五章_路遇.txt', 3122, 1, 1, 508, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9790, 8, '第十六章 心血', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819364_232640_第十六章_心血.txt', 'novel/将夜/1783491819364_232640_第十六章_心血.txt', 3333, 1, 1, 509, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9791, 8, '第十七章 堕落骑士', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819473_190098_第十七章_堕落骑士.txt', 'novel/将夜/1783491819473_190098_第十七章_堕落骑士.txt', 3103, 1, 1, 510, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9792, 8, '第十八章 青山寂寞待人来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819500_722968_第十八章_青山寂寞待人来.txt', 'novel/将夜/1783491819500_722968_第十八章_青山寂寞待人来.txt', 3390, 1, 1, 511, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9793, 8, '第十九章 清河郡到了', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819691_265386_第十九章_清河郡到了.txt', 'novel/将夜/1783491819691_265386_第十九章_清河郡到了.txt', 3002, 1, 1, 512, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9794, 8, '第二十章 不要有想法', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819774_850688_第二十章_不要有想法.txt', 'novel/将夜/1783491819774_850688_第二十章_不要有想法.txt', 3056, 1, 1, 513, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9795, 8, '第二十一章 崔家的反应很有意思', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819871_60063_第二十一章_崔家的反应很有意思.txt', 'novel/将夜/1783491819871_60063_第二十一章_崔家的反应很有意思.txt', 3277, 1, 1, 514, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9796, 8, '第二十二章 史书的开端', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819909_824931_第二十二章_史书的开端.txt', 'novel/将夜/1783491819909_824931_第二十二章_史书的开端.txt', 4047, 1, 1, 515, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9797, 8, '第二十三章 断梁之谶', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819943_46261_第二十三章_断梁之谶.txt', 'novel/将夜/1783491819943_46261_第二十三章_断梁之谶.txt', 3197, 1, 1, 516, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9798, 8, '第二十四章 未来的，我们的', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819972_227839_第二十四章_未来的，我们的.txt', 'novel/将夜/1783491819972_227839_第二十四章_未来的，我们的.txt', 3156, 1, 1, 517, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9799, 8, '第二十五章 这是病吗？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491819999_384097_第二十五章_这是病吗？.txt', 'novel/将夜/1783491819999_384097_第二十五章_这是病吗？.txt', 3117, 1, 1, 518, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9800, 8, '第二十六章 没有屁股的道士', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820051_736217_第二十六章_没有屁股的道士.txt', 'novel/将夜/1783491820051_736217_第二十六章_没有屁股的道士.txt', 3492, 1, 1, 519, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9801, 8, '第二十七章 灰眼的幼兽', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820061_72461_第二十七章_灰眼的幼兽.txt', 'novel/将夜/1783491820061_72461_第二十七章_灰眼的幼兽.txt', 3193, 1, 1, 520, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9802, 8, '第二十八章 天谕以幽暗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820072_317891_第二十八章_天谕以幽暗.txt', 'novel/将夜/1783491820072_317891_第二十八章_天谕以幽暗.txt', 3546, 1, 1, 521, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9803, 8, '第二十九章 我可以沉沦', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820122_917090_第二十九章_我可以沉沦.txt', 'novel/将夜/1783491820122_917090_第二十九章_我可以沉沦.txt', 3126, 1, 1, 522, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9804, 8, '第三十章 生命的糖果', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820131_27735_第三十章_生命的糖果.txt', 'novel/将夜/1783491820131_27735_第三十章_生命的糖果.txt', 3053, 1, 1, 523, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9805, 8, '第三十一章 青山不得出', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820184_9469_第三十一章_青山不得出.txt', 'novel/将夜/1783491820184_9469_第三十一章_青山不得出.txt', 3313, 1, 1, 524, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9806, 8, '第三十二章 昊天的影子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820251_576560_第三十二章_昊天的影子.txt', 'novel/将夜/1783491820251_576560_第三十二章_昊天的影子.txt', 3198, 1, 1, 525, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9807, 8, '第三十三章 坐地成魔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820278_186453_第三十三章_坐地成魔.txt', 'novel/将夜/1783491820278_186453_第三十三章_坐地成魔.txt', 3236, 1, 1, 526, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9808, 8, '第三十四章 秋天里的破庙', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820350_10480_第三十四章_秋天里的破庙.txt', 'novel/将夜/1783491820350_10480_第三十四章_秋天里的破庙.txt', 3283, 1, 1, 527, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9809, 8, '第三十五章 霜叶红，黑骑至', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820376_442883_第三十五章_霜叶红，黑骑至.txt', 'novel/将夜/1783491820376_442883_第三十五章_霜叶红，黑骑至.txt', 3113, 1, 1, 528, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9810, 8, '第三十六章 铁箭黑花终相见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820382_939111_第三十六章_铁箭黑花终相见.txt', 'novel/将夜/1783491820382_939111_第三十六章_铁箭黑花终相见.txt', 3172, 1, 1, 529, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9811, 8, '第三十七章 七箭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820422_213142_第三十七章_七箭.txt', 'novel/将夜/1783491820422_213142_第三十七章_七箭.txt', 3094, 1, 1, 530, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9812, 8, '第三十八章 奔散的马头，离散的人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820454_476241_第三十八章_奔散的马头，离散的人.txt', 'novel/将夜/1783491820454_476241_第三十八章_奔散的马头，离散的人.txt', 3011, 1, 1, 531, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9813, 8, '第三十九章 秋雨杀人，秋风笑人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820470_297637_第三十九章_秋雨杀人，秋风笑人.txt', 'novel/将夜/1783491820470_297637_第三十九章_秋雨杀人，秋风笑人.txt', 3159, 1, 1, 532, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9814, 8, '第四十章 以辩发难', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820530_2972_第四十章_以辩发难.txt', 'novel/将夜/1783491820530_2972_第四十章_以辩发难.txt', 3229, 1, 1, 533, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9815, 8, '第四十一章 火烧红莲寺', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820534_697204_第四十一章_火烧红莲寺.txt', 'novel/将夜/1783491820534_697204_第四十一章_火烧红莲寺.txt', 3128, 1, 1, 534, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9816, 8, '第四十二章 借光明一瞬', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820543_67910_第四十二章_借光明一瞬.txt', 'novel/将夜/1783491820543_67910_第四十二章_借光明一瞬.txt', 4202, 1, 1, 535, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9817, 8, '第四十三章 谁能知命', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820610_278342_第四十三章_谁能知命.txt', 'novel/将夜/1783491820610_278342_第四十三章_谁能知命.txt', 4613, 1, 1, 536, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9818, 8, '第四十四章 暮光下，拖着车，牵着马', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820616_475744_第四十四章_暮光下，拖着车，牵着马.txt', 'novel/将夜/1783491820616_475744_第四十四章_暮光下，拖着车，牵着马.txt', 2393, 1, 1, 537, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9819, 8, '第四十五章 找药', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820625_591162_第四十五章_找药.txt', 'novel/将夜/1783491820625_591162_第四十五章_找药.txt', 3285, 1, 1, 538, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9820, 8, '第四十六章 终于听到了您的声音', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820713_73997_第四十六章_终于听到了您的声音.txt', 'novel/将夜/1783491820713_73997_第四十六章_终于听到了您的声音.txt', 2163, 1, 1, 539, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9821, 8, '第四十七章 光明的药（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820728_258096_第四十七章_光明的药（上）.txt', 'novel/将夜/1783491820728_258096_第四十七章_光明的药（上）.txt', 3237, 1, 1, 540, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9822, 8, '第四十八章 光明的药（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820744_243250_第四十八章_光明的药（中）.txt', 'novel/将夜/1783491820744_243250_第四十八章_光明的药（中）.txt', 2121, 1, 1, 541, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9823, 8, '第四十九章 光明的药（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820804_866072_第四十九章_光明的药（下）.txt', 'novel/将夜/1783491820804_866072_第四十九章_光明的药（下）.txt', 3749, 1, 1, 542, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9824, 8, '第五十章 昏暗石壁上镶着的两颗明珠', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820818_573405_第五十章_昏暗石壁上镶着的两颗明珠.txt', 'novel/将夜/1783491820818_573405_第五十章_昏暗石壁上镶着的两颗明珠.txt', 4090, 1, 1, 543, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9825, 8, '第五十一章 神辇北行', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820841_612662_第五十一章_神辇北行.txt', 'novel/将夜/1783491820841_612662_第五十一章_神辇北行.txt', 3186, 1, 1, 544, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9826, 8, '第五十二章 神袍挥展', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820874_265642_第五十二章_神袍挥展.txt', 'novel/将夜/1783491820874_265642_第五十二章_神袍挥展.txt', 3156, 1, 1, 545, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9827, 8, '第五十三章 风景', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820882_741844_第五十三章_风景.txt', 'novel/将夜/1783491820882_741844_第五十三章_风景.txt', 6252, 1, 1, 546, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9828, 8, '第五十四章 瓦山小镇', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820909_18138_第五十四章_瓦山小镇.txt', 'novel/将夜/1783491820909_18138_第五十四章_瓦山小镇.txt', 3077, 1, 1, 547, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9829, 8, '第五十五章 歧山大师', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820949_927730_第五十五章_歧山大师.txt', 'novel/将夜/1783491820949_927730_第五十五章_歧山大师.txt', 2036, 1, 1, 548, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9830, 8, '第五十六章 墓上青痕', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491820966_455588_第五十六章_墓上青痕.txt', 'novel/将夜/1783491820966_455588_第五十六章_墓上青痕.txt', 3239, 1, 1, 549, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9831, 8, '第五十七章 不识真佛在眼前', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821084_941077_第五十七章_不识真佛在眼前.txt', 'novel/将夜/1783491821084_941077_第五十七章_不识真佛在眼前.txt', 3110, 1, 1, 550, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9832, 8, '第五十八章 殿前私语', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821138_408051_第五十八章_殿前私语.txt', 'novel/将夜/1783491821138_408051_第五十八章_殿前私语.txt', 3196, 1, 1, 551, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9833, 8, '第五十九章 竹下见故人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821177_264715_第五十九章_竹下见故人.txt', 'novel/将夜/1783491821177_264715_第五十九章_竹下见故人.txt', 2498, 1, 1, 552, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9834, 8, '第六十章 涧畔句句错，不想错过', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821252_158111_第六十章_涧畔句句错，不想错过.txt', 'novel/将夜/1783491821252_158111_第六十章_涧畔句句错，不想错过.txt', 4875, 1, 1, 553, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9835, 8, '第六十一章 两次强硬的发言', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821269_712322_第六十一章_两次强硬的发言.txt', 'novel/将夜/1783491821269_712322_第六十一章_两次强硬的发言.txt', 7067, 1, 1, 554, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9836, 8, '第六十二章 雀跃', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821658_270528_第六十二章_雀跃.txt', 'novel/将夜/1783491821658_270528_第六十二章_雀跃.txt', 2140, 1, 1, 555, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9837, 8, '第六十三章 鸦雀无声', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821708_564437_第六十三章_鸦雀无声.txt', 'novel/将夜/1783491821708_564437_第六十三章_鸦雀无声.txt', 3053, 1, 1, 556, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9838, 8, '第六十四章 警兆', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821729_802835_第六十四章_警兆.txt', 'novel/将夜/1783491821729_802835_第六十四章_警兆.txt', 3041, 1, 1, 557, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9839, 8, '第六十五章 夹生熊掌与血肉模糊的首级，桑桑落的棋', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821802_37517_第六十五章_夹生熊掌与血肉模糊的首级，桑桑落的棋.txt', 'novel/将夜/1783491821802_37517_第六十五章_夹生熊掌与血肉模糊的首级，桑桑落的棋.txt', 3528, 1, 1, 558, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9840, 8, '第六十六章 棋枰之上有意思', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821818_97213_第六十六章_棋枰之上有意思.txt', 'novel/将夜/1783491821818_97213_第六十六章_棋枰之上有意思.txt', 4177, 1, 1, 559, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9841, 8, '第六十七章 天算', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821829_882839_第六十七章_天算.txt', 'novel/将夜/1783491821829_882839_第六十七章_天算.txt', 3343, 1, 1, 560, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9842, 8, '第六十八章 不起眼的叶子有很多种颜色', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821893_245556_第六十八章_不起眼的叶子有很多种颜色.txt', 'novel/将夜/1783491821893_245556_第六十八章_不起眼的叶子有很多种颜色.txt', 2120, 1, 1, 561, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9843, 8, '第六十九章 桑桑说', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821907_805208_第六十九章_桑桑说.txt', 'novel/将夜/1783491821907_805208_第六十九章_桑桑说.txt', 3094, 1, 1, 562, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9844, 8, '第七十章 弹疼红叶，掐断黄花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821922_840119_第七十章_弹疼红叶，掐断黄花.txt', 'novel/将夜/1783491821922_840119_第七十章_弹疼红叶，掐断黄花.txt', 3102, 1, 1, 563, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9845, 8, '第七十一章 欲择何色？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821969_966717_第七十一章_欲择何色？.txt', 'novel/将夜/1783491821969_966717_第七十一章_欲择何色？.txt', 3162, 1, 1, 564, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9846, 8, '第七十二章 书院，胜在有桑桑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821989_956481_第七十二章_书院，胜在有桑桑.txt', 'novel/将夜/1783491821989_956481_第七十二章_书院，胜在有桑桑.txt', 3432, 1, 1, 565, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9847, 8, '第七十三章 一颗青梨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491821993_670680_第七十三章_一颗青梨.txt', 'novel/将夜/1783491821993_670680_第七十三章_一颗青梨.txt', 3040, 1, 1, 566, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9848, 8, '第七十四章 在山上等着你', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822053_247458_第七十四章_在山上等着你.txt', 'novel/将夜/1783491822053_247458_第七十四章_在山上等着你.txt', 3081, 1, 1, 567, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9849, 8, '第七十五章 棋枰之间说黑白', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822061_614564_第七十五章_棋枰之间说黑白.txt', 'novel/将夜/1783491822061_614564_第七十五章_棋枰之间说黑白.txt', 3168, 1, 1, 568, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9850, 8, '第七十六章 有求必应', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822069_871072_第七十六章_有求必应.txt', 'novel/将夜/1783491822069_871072_第七十六章_有求必应.txt', 4380, 1, 1, 569, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9851, 8, '第七十七章 一朵名为大千世界的花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822146_809447_第七十七章_一朵名为大千世界的花.txt', 'novel/将夜/1783491822146_809447_第七十七章_一朵名为大千世界的花.txt', 2031, 1, 1, 570, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9852, 8, '第七十八章 你想白，就能白', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822151_549776_第七十八章_你想白，就能白.txt', 'novel/将夜/1783491822151_549776_第七十八章_你想白，就能白.txt', 2130, 1, 1, 571, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9853, 8, '第七十九章 悬空寺的因果', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822179_948239_第七十九章_悬空寺的因果.txt', 'novel/将夜/1783491822179_948239_第七十九章_悬空寺的因果.txt', 4149, 1, 1, 572, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9854, 8, '第八十章 重重秋雾锁未来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822222_990295_第八十章_重重秋雾锁未来.txt', 'novel/将夜/1783491822222_990295_第八十章_重重秋雾锁未来.txt', 3033, 1, 1, 573, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9855, 8, '第八十一章 学佛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822228_651389_第八十一章_学佛.txt', 'novel/将夜/1783491822228_651389_第八十一章_学佛.txt', 4094, 1, 1, 574, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9856, 8, '第八十二章 诸境之上', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822257_994395_第八十二章_诸境之上.txt', 'novel/将夜/1783491822257_994395_第八十二章_诸境之上.txt', 2166, 1, 1, 575, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9857, 8, '第八十三章 佛祖的笔记', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822307_722834_第八十三章_佛祖的笔记.txt', 'novel/将夜/1783491822307_722834_第八十三章_佛祖的笔记.txt', 3024, 1, 1, 576, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9858, 8, '第八十四章 夜观石尊者像有感', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822327_698984_第八十四章_夜观石尊者像有感.txt', 'novel/将夜/1783491822327_698984_第八十四章_夜观石尊者像有感.txt', 3138, 1, 1, 577, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9859, 8, '第八十五章 秋雨里的掌印，寺前的舞', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822343_626936_第八十五章_秋雨里的掌印，寺前的舞.txt', 'novel/将夜/1783491822343_626936_第八十五章_秋雨里的掌印，寺前的舞.txt', 3290, 1, 1, 578, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9860, 8, '第八十六章 一场盛会', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822378_259042_第八十六章_一场盛会.txt', 'novel/将夜/1783491822378_259042_第八十六章_一场盛会.txt', 3139, 1, 1, 579, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9861, 8, '第八十七章 一杯花茶', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822406_706385_第八十七章_一杯花茶.txt', 'novel/将夜/1783491822406_706385_第八十七章_一杯花茶.txt', 3100, 1, 1, 580, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9862, 8, '第八十八章 一个花痴', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822423_204941_第八十八章_一个花痴.txt', 'novel/将夜/1783491822423_204941_第八十八章_一个花痴.txt', 3203, 1, 1, 581, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9863, 8, '第八十九章 一块石头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822458_655937_第八十九章_一块石头.txt', 'novel/将夜/1783491822458_655937_第八十九章_一块石头.txt', 3140, 1, 1, 582, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9864, 8, '第九十章 一道铃声', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822508_791436_第九十章_一道铃声.txt', 'novel/将夜/1783491822508_791436_第九十章_一道铃声.txt', 3202, 1, 1, 583, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9865, 8, '第九十一章 行走在佛光里', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822527_801036_第九十一章_行走在佛光里.txt', 'novel/将夜/1783491822527_801036_第九十一章_行走在佛光里.txt', 2973, 1, 1, 584, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9866, 8, '第九十二章 冥王的女儿（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822539_93403_第九十二章_冥王的女儿（上）.txt', 'novel/将夜/1783491822539_93403_第九十二章_冥王的女儿（上）.txt', 3055, 1, 1, 585, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9867, 8, '第九十三章 冥王的女儿（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822599_222219_第九十三章_冥王的女儿（下）.txt', 'novel/将夜/1783491822599_222219_第九十三章_冥王的女儿（下）.txt', 2358, 1, 1, 586, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9868, 8, '第九十四章 我们都在抵抗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822601_694647_第九十四章_我们都在抵抗.txt', 'novel/将夜/1783491822601_694647_第九十四章_我们都在抵抗.txt', 3157, 1, 1, 587, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9869, 8, '第九十五章 救人杀人皆佛心', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822676_41868_第九十五章_救人杀人皆佛心.txt', 'novel/将夜/1783491822676_41868_第九十五章_救人杀人皆佛心.txt', 4228, 1, 1, 588, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9870, 8, '第九十六章 刀石箭，新一代的强者', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822680_187034_第九十六章_刀石箭，新一代的强者.txt', 'novel/将夜/1783491822680_187034_第九十六章_刀石箭，新一代的强者.txt', 2976, 1, 1, 589, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9871, 8, '第九十七章 行走人间的佛子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822691_630357_第九十七章_行走人间的佛子.txt', 'novel/将夜/1783491822691_630357_第九十七章_行走人间的佛子.txt', 3070, 1, 1, 590, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9872, 8, '第九十八章 战斗，胜佛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822747_408544_第九十八章_战斗，胜佛.txt', 'novel/将夜/1783491822747_408544_第九十八章_战斗，胜佛.txt', 3092, 1, 1, 591, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9873, 8, '第九十九章 枝蔓', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822764_319637_第九十九章_枝蔓.txt', 'novel/将夜/1783491822764_319637_第九十九章_枝蔓.txt', 3084, 1, 1, 592, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9874, 8, '第一百章 风落烂柯寺', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822776_883991_第一百章_风落烂柯寺.txt', 'novel/将夜/1783491822776_883991_第一百章_风落烂柯寺.txt', 3192, 1, 1, 593, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9875, 8, '第一百零一章 破阵！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822840_807637_第一百零一章_破阵！.txt', 'novel/将夜/1783491822840_807637_第一百零一章_破阵！.txt', 3190, 1, 1, 594, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9876, 8, '第一百零二章 书院之二', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822853_934967_第一百零二章_书院之二.txt', 'novel/将夜/1783491822853_934967_第一百零二章_书院之二.txt', 4014, 1, 1, 595, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9877, 8, '第一百零三章 最快的剑，最慢的人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822872_396883_第一百零三章_最快的剑，最慢的人.txt', 'novel/将夜/1783491822872_396883_第一百零三章_最快的剑，最慢的人.txt', 2990, 1, 1, 596, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9878, 8, '第一百零四章 铁剑，木剑，一念间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822919_821339_第一百零四章_铁剑，木剑，一念间.txt', 'novel/将夜/1783491822919_821339_第一百零四章_铁剑，木剑，一念间.txt', 3100, 1, 1, 597, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9879, 8, '第一百零五章 书院有理，君子持方', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822936_215393_第一百零五章_书院有理，君子持方.txt', 'novel/将夜/1783491822936_215393_第一百零五章_书院有理，君子持方.txt', 3060, 1, 1, 598, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9880, 8, '第一百零六章 断井颓垣', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491822941_182598_第一百零六章_断井颓垣.txt', 'novel/将夜/1783491822941_182598_第一百零六章_断井颓垣.txt', 3115, 1, 1, 599, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9881, 8, '第一百零七章 残寺乱山人不见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823011_383319_第一百零七章_残寺乱山人不见.txt', 'novel/将夜/1783491823011_383319_第一百零七章_残寺乱山人不见.txt', 2019, 1, 1, 600, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9882, 8, '第一百零八章 又是一年秋风至', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823012_962692_第一百零八章_又是一年秋风至.txt', 'novel/将夜/1783491823012_962692_第一百零八章_又是一年秋风至.txt', 3171, 1, 1, 601, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9883, 8, '第一百零九章 永远的生与死', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823084_417459_第一百零九章_永远的生与死.txt', 'novel/将夜/1783491823084_417459_第一百零九章_永远的生与死.txt', 3096, 1, 1, 602, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9884, 8, '第一百一十章 不变的人与事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823105_110136_第一百一十章_不变的人与事.txt', 'novel/将夜/1783491823105_110136_第一百一十章_不变的人与事.txt', 3277, 1, 1, 603, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9885, 8, '第一百一十一章 三人问案', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823157_81619_第一百一十一章_三人问案.txt', 'novel/将夜/1783491823157_81619_第一百一十一章_三人问案.txt', 3068, 1, 1, 604, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9886, 8, '第一百一十二章 归去来兮', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823181_558887_第一百一十二章_归去来兮.txt', 'novel/将夜/1783491823181_558887_第一百一十二章_归去来兮.txt', 5130, 1, 1, 605, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9887, 8, '第一百一十三章 车落荒原赴土丘', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823197_773799_第一百一十三章_车落荒原赴土丘.txt', 'novel/将夜/1783491823197_773799_第一百一十三章_车落荒原赴土丘.txt', 4053, 1, 1, 606, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9888, 8, '第一百一十四章 云端之上，地面之下', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823230_873153_第一百一十四章_云端之上，地面之下.txt', 'novel/将夜/1783491823230_873153_第一百一十四章_云端之上，地面之下.txt', 2065, 1, 1, 607, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9889, 8, '第一百一十五章 到此一游，拦路者死', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823262_163794_第一百一十五章_到此一游，拦路者死.txt', 'novel/将夜/1783491823262_163794_第一百一十五章_到此一游，拦路者死.txt', 4126, 1, 1, 608, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9890, 8, '第一百一十六章 悬空寺的钟声', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823276_953470_第一百一十六章_悬空寺的钟声.txt', 'novel/将夜/1783491823276_953470_第一百一十六章_悬空寺的钟声.txt', 2062, 1, 1, 609, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9891, 8, '第一百一十七章 荒原没有新鲜事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823333_367237_第一百一十七章_荒原没有新鲜事.txt', 'novel/将夜/1783491823333_367237_第一百一十七章_荒原没有新鲜事.txt', 4224, 1, 1, 610, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9892, 8, '第一百一十八章 一觉醒来敌灭，重拾当年皮靴', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823337_206548_第一百一十八章_一觉醒来敌灭，重拾当年皮靴.txt', 'novel/将夜/1783491823337_206548_第一百一十八章_一觉醒来敌灭，重拾当年皮靴.txt', 3217, 1, 1, 611, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9893, 8, '第一百一十九章 风雪不能阻，佛指亦能隐', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823360_77857_第一百一十九章_风雪不能阻，佛指亦能隐.txt', 'novel/将夜/1783491823360_77857_第一百一十九章_风雪不能阻，佛指亦能隐.txt', 3257, 1, 1, 612, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9894, 8, '第一百二十章 云现', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823403_508443_第一百二十章_云现.txt', 'novel/将夜/1783491823403_508443_第一百二十章_云现.txt', 3161, 1, 1, 613, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9895, 8, '第一百二十一章 影随', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823408_96914_第一百二十一章_影随.txt', 'novel/将夜/1783491823408_96914_第一百二十一章_影随.txt', 3043, 1, 1, 614, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9896, 8, '第一百二十二章 朝阳城并不朝阳', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823431_568549_第一百二十二章_朝阳城并不朝阳.txt', 'novel/将夜/1783491823431_568549_第一百二十二章_朝阳城并不朝阳.txt', 3216, 1, 1, 615, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9897, 8, '第一百二十三章 两个秋天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823482_645257_第一百二十三章_两个秋天.txt', 'novel/将夜/1783491823482_645257_第一百二十三章_两个秋天.txt', 4165, 1, 1, 616, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9898, 8, '第一章 云集朝阳城（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823488_728520_第一章_云集朝阳城（上）.txt', 'novel/将夜/1783491823488_728520_第一章_云集朝阳城（上）.txt', 3095, 1, 1, 617, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9899, 8, '第二章 云集朝阳城（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823508_860592_第二章_云集朝阳城（下）.txt', 'novel/将夜/1783491823508_860592_第二章_云集朝阳城（下）.txt', 5220, 1, 1, 618, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9900, 8, '第三章 勺子，何时见勺子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823561_508769_第三章_勺子，何时见勺子.txt', 'novel/将夜/1783491823561_508769_第三章_勺子，何时见勺子.txt', 2242, 1, 1, 619, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9901, 8, '第四章 我家桑桑不可能这么可爱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823565_454389_第四章_我家桑桑不可能这么可爱.txt', 'novel/将夜/1783491823565_454389_第四章_我家桑桑不可能这么可爱.txt', 2145, 1, 1, 620, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9902, 8, '第五章 杀意浓', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823589_638755_第五章_杀意浓.txt', 'novel/将夜/1783491823589_638755_第五章_杀意浓.txt', 3094, 1, 1, 621, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9903, 8, '第六章 山倒瀑乱，堤毁河溢', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823646_884258_第六章_山倒瀑乱，堤毁河溢.txt', 'novel/将夜/1783491823646_884258_第六章_山倒瀑乱，堤毁河溢.txt', 3251, 1, 1, 622, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9904, 8, '第七章 吹笛未闻声，伞下是何人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823672_414079_第七章_吹笛未闻声，伞下是何人.txt', 'novel/将夜/1783491823672_414079_第七章_吹笛未闻声，伞下是何人.txt', 4866, 1, 1, 623, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9905, 8, '第八章 断墙之前，捆着你', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823700_31602_第八章_断墙之前，捆着你.txt', 'novel/将夜/1783491823700_31602_第八章_断墙之前，捆着你.txt', 2120, 1, 1, 624, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9906, 8, '第九章 同境无敌', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823710_280589_第九章_同境无敌.txt', 'novel/将夜/1783491823710_280589_第九章_同境无敌.txt', 4122, 1, 1, 625, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9907, 8, '第十章 佛至人间，我正在与人间战', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823741_43379_第十章_佛至人间，我正在与人间战.txt', 'novel/将夜/1783491823741_43379_第十章_佛至人间，我正在与人间战.txt', 4089, 1, 1, 626, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9908, 8, '第十一章 困兽', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823771_851972_第十一章_困兽.txt', 'novel/将夜/1783491823771_851972_第十一章_困兽.txt', 2127, 1, 1, 627, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9909, 8, '第十二章 闯庵', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823791_616919_第十二章_闯庵.txt', 'novel/将夜/1783491823791_616919_第十二章_闯庵.txt', 2115, 1, 1, 628, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9910, 8, '第十三章 黑色乌鸦，红衣神官', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823824_475091_第十三章_黑色乌鸦，红衣神官.txt', 'novel/将夜/1783491823824_475091_第十三章_黑色乌鸦，红衣神官.txt', 4055, 1, 1, 629, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9911, 8, '第十四章 谈情份，说是非', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823879_451509_第十四章_谈情份，说是非.txt', 'novel/将夜/1783491823879_451509_第十四章_谈情份，说是非.txt', 4218, 1, 1, 630, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9912, 8, '第十五章 湖的彼岸，血的世界', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823899_327257_第十五章_湖的彼岸，血的世界.txt', 'novel/将夜/1783491823899_327257_第十五章_湖的彼岸，血的世界.txt', 2231, 1, 1, 631, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9913, 8, '第十六章 杀生的石头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823910_948095_第十六章_杀生的石头.txt', 'novel/将夜/1783491823910_948095_第十六章_杀生的石头.txt', 3123, 1, 1, 632, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9914, 8, '第十七章 不杀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823961_448041_第十七章_不杀.txt', 'novel/将夜/1783491823961_448041_第十七章_不杀.txt', 2027, 1, 1, 633, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9915, 8, '第十八章 讲经首座', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823981_624891_第十八章_讲经首座.txt', 'novel/将夜/1783491823981_624891_第十八章_讲经首座.txt', 3077, 1, 1, 634, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9916, 8, '第十九章 弦断琴骤，我来了', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491823983_484137_第十九章_弦断琴骤，我来了.txt', 'novel/将夜/1783491823983_484137_第十九章_弦断琴骤，我来了.txt', 3147, 1, 1, 635, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9917, 8, '第二十章 老师让我给您带句话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824028_931156_第二十章_老师让我给您带句话.txt', 'novel/将夜/1783491824028_931156_第二十章_老师让我给您带句话.txt', 2063, 1, 1, 636, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9918, 8, '第二十一章 大师兄与小师弟', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824054_253969_第二十一章_大师兄与小师弟.txt', 'novel/将夜/1783491824054_253969_第二十一章_大师兄与小师弟.txt', 3142, 1, 1, 637, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9919, 8, '第二十二章 佛言', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824111_451387_第二十二章_佛言.txt', 'novel/将夜/1783491824111_451387_第二十二章_佛言.txt', 3063, 1, 1, 638, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9920, 8, '第二十三章 子曰', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824126_578933_第二十三章_子曰.txt', 'novel/将夜/1783491824126_578933_第二十三章_子曰.txt', 4135, 1, 1, 639, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9921, 8, '第二十四章 圣火焚我残躯', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824182_885543_第二十四章_圣火焚我残躯.txt', 'novel/将夜/1783491824182_885543_第二十四章_圣火焚我残躯.txt', 2043, 1, 1, 640, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9922, 8, '第二十五章 燃烧的马车', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824208_70883_第二十五章_燃烧的马车.txt', 'novel/将夜/1783491824208_70883_第二十五章_燃烧的马车.txt', 3075, 1, 1, 641, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9923, 8, '第二十六章 有道，便能上道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824254_223808_第二十六章_有道，便能上道.txt', 'novel/将夜/1783491824254_223808_第二十六章_有道，便能上道.txt', 3229, 1, 1, 642, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9924, 8, '第二十七章 血腥归座之路的开端', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824294_379905_第二十七章_血腥归座之路的开端.txt', 'novel/将夜/1783491824294_379905_第二十七章_血腥归座之路的开端.txt', 3258, 1, 1, 643, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9925, 8, '第二十八章 泥塘里', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824337_331009_第二十八章_泥塘里.txt', 'novel/将夜/1783491824337_331009_第二十八章_泥塘里.txt', 3121, 1, 1, 644, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9926, 8, '第二十九章 雾散现红衣', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824396_538201_第二十九章_雾散现红衣.txt', 'novel/将夜/1783491824396_538201_第二十九章_雾散现红衣.txt', 3139, 1, 1, 645, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9927, 8, '第三十章 最精彩的一次', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824414_731307_第三十章_最精彩的一次.txt', 'novel/将夜/1783491824414_731307_第三十章_最精彩的一次.txt', 3235, 1, 1, 646, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9928, 8, '第三十一章 善战', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824441_124961_第三十一章_善战.txt', 'novel/将夜/1783491824441_124961_第三十一章_善战.txt', 2169, 1, 1, 647, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9929, 8, '第三十二章 擅战', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824480_394407_第三十二章_擅战.txt', 'novel/将夜/1783491824480_394407_第三十二章_擅战.txt', 3215, 1, 1, 648, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9930, 8, '第三十三章 这才是战斗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824518_563918_第三十三章_这才是战斗.txt', 'novel/将夜/1783491824518_563918_第三十三章_这才是战斗.txt', 3298, 1, 1, 649, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9931, 8, '第三十四章 横行沼泽的嘎嘎', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824550_834677_第三十四章_横行沼泽的嘎嘎.txt', 'novel/将夜/1783491824550_834677_第三十四章_横行沼泽的嘎嘎.txt', 3358, 1, 1, 650, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9932, 8, '第三十五章 黑驴，无人敢骑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824552_841694_第三十五章_黑驴，无人敢骑.txt', 'novel/将夜/1783491824552_841694_第三十五章_黑驴，无人敢骑.txt', 3104, 1, 1, 651, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9933, 8, '第三十六章 碧湖近了', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824586_890563_第三十六章_碧湖近了.txt', 'novel/将夜/1783491824586_890563_第三十六章_碧湖近了.txt', 3066, 1, 1, 652, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9934, 8, '第三十七章 回到梳碧湖的砍柴人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824643_140890_第三十七章_回到梳碧湖的砍柴人.txt', 'novel/将夜/1783491824643_140890_第三十七章_回到梳碧湖的砍柴人.txt', 3276, 1, 1, 653, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9935, 8, '第三十八章 渭城醉', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824651_147832_第三十八章_渭城醉.txt', 'novel/将夜/1783491824651_147832_第三十八章_渭城醉.txt', 3270, 1, 1, 654, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9936, 8, '第三十九章 贺兰山缺', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824655_103695_第三十九章_贺兰山缺.txt', 'novel/将夜/1783491824655_103695_第三十九章_贺兰山缺.txt', 3055, 1, 1, 655, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9937, 8, '第四十章 让他去', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824709_520914_第四十章_让他去.txt', 'novel/将夜/1783491824709_520914_第四十章_让他去.txt', 3062, 1, 1, 656, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9938, 8, '第四十一章 乌云落在银色面具上', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824738_545837_第四十一章_乌云落在银色面具上.txt', 'novel/将夜/1783491824738_545837_第四十一章_乌云落在银色面具上.txt', 3080, 1, 1, 657, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9939, 8, '第四十二章 痛饮', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824749_252036_第四十二章_痛饮.txt', 'novel/将夜/1783491824749_252036_第四十二章_痛饮.txt', 3106, 1, 1, 658, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9940, 8, '第四十三章 战争，始于一张腰牌', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824808_351332_第四十三章_战争，始于一张腰牌.txt', 'novel/将夜/1783491824808_351332_第四十三章_战争，始于一张腰牌.txt', 3124, 1, 1, 659, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9941, 8, '第四十四章 朕在城楼道未来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824819_69141_第四十四章_朕在城楼道未来.txt', 'novel/将夜/1783491824819_69141_第四十四章_朕在城楼道未来.txt', 3249, 1, 1, 660, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9942, 8, '第四十五章 夏天将要到来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824829_91343_第四十五章_夏天将要到来.txt', 'novel/将夜/1783491824829_91343_第四十五章_夏天将要到来.txt', 3079, 1, 1, 661, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9943, 8, '第四十六章 永不消失的冬天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824892_474965_第四十六章_永不消失的冬天.txt', 'novel/将夜/1783491824892_474965_第四十六章_永不消失的冬天.txt', 2086, 1, 1, 662, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9944, 8, '第四十七章 赴死', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824909_559245_第四十七章_赴死.txt', 'novel/将夜/1783491824909_559245_第四十七章_赴死.txt', 3134, 1, 1, 663, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9945, 8, '第四十八章 从天而降的尸与剑，来到荒原的巨辇', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824910_584034_第四十八章_从天而降的尸与剑，来到荒原的巨辇.txt', 'novel/将夜/1783491824910_584034_第四十八章_从天而降的尸与剑，来到荒原的巨辇.txt', 3030, 1, 1, 664, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9946, 8, '第四十九章 苍鹰', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824975_173641_第四十九章_苍鹰.txt', 'novel/将夜/1783491824975_173641_第四十九章_苍鹰.txt', 3110, 1, 1, 665, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9947, 8, '第五十章 荒人的呐喊', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824978_142961_第五十章_荒人的呐喊.txt', 'novel/将夜/1783491824978_142961_第五十章_荒人的呐喊.txt', 3068, 1, 1, 666, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9948, 8, '第五十一章 歌以送箭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491824993_669346_第五十一章_歌以送箭.txt', 'novel/将夜/1783491824993_669346_第五十一章_歌以送箭.txt', 3210, 1, 1, 667, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9949, 8, '第五十二章 射与不射之间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825045_241036_第五十二章_射与不射之间.txt', 'novel/将夜/1783491825045_241036_第五十二章_射与不射之间.txt', 3061, 1, 1, 668, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9950, 8, '第五十三章 南方天空的光明', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825063_842251_第五十三章_南方天空的光明.txt', 'novel/将夜/1783491825063_842251_第五十三章_南方天空的光明.txt', 3091, 1, 1, 669, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9951, 8, '第五十四章 北方天空的黑暗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825071_519563_第五十四章_北方天空的黑暗.txt', 'novel/将夜/1783491825071_519563_第五十四章_北方天空的黑暗.txt', 2148, 1, 1, 670, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9952, 8, '第五十五章 黑梦（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825127_899863_第五十五章_黑梦（上）.txt', 'novel/将夜/1783491825127_899863_第五十五章_黑梦（上）.txt', 3169, 1, 1, 671, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9953, 8, '第五十六章 黑梦（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825132_98184_第五十六章_黑梦（下）.txt', 'novel/将夜/1783491825132_98184_第五十六章_黑梦（下）.txt', 3001, 1, 1, 672, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9954, 8, '第五十七章 黄金龙首，且射之', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825174_294751_第五十七章_黄金龙首，且射之.txt', 'novel/将夜/1783491825174_294751_第五十七章_黄金龙首，且射之.txt', 3111, 1, 1, 673, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9955, 8, '第五十八章 伸向天空的一只手', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825218_745928_第五十八章_伸向天空的一只手.txt', 'novel/将夜/1783491825218_745928_第五十八章_伸向天空的一只手.txt', 3052, 1, 1, 674, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9956, 8, '第五十九章 人间之剑（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825230_717538_第五十九章_人间之剑（上）.txt', 'novel/将夜/1783491825230_717538_第五十九章_人间之剑（上）.txt', 3231, 1, 1, 675, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9957, 8, '第六十章 人间之剑（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825246_239904_第六十章_人间之剑（下）.txt', 'novel/将夜/1783491825246_239904_第六十章_人间之剑（下）.txt', 3527, 1, 1, 676, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9958, 8, '第六十一章 大意思', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825296_253694_第六十一章_大意思.txt', 'novel/将夜/1783491825296_253694_第六十一章_大意思.txt', 3345, 1, 1, 677, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9959, 8, '第六十二章 桑桑的笑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825303_853108_第六十二章_桑桑的笑.txt', 'novel/将夜/1783491825303_853108_第六十二章_桑桑的笑.txt', 2104, 1, 1, 678, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9960, 8, '第六十三章 夫子的恼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825356_836167_第六十三章_夫子的恼.txt', 'novel/将夜/1783491825356_836167_第六十三章_夫子的恼.txt', 3122, 1, 1, 679, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9961, 8, '第六十四章 万里之行只为吃', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825369_402992_第六十四章_万里之行只为吃.txt', 'novel/将夜/1783491825369_402992_第六十四章_万里之行只为吃.txt', 3154, 1, 1, 680, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9962, 8, '第六十五章 盘中窥天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825376_581893_第六十五章_盘中窥天.txt', 'novel/将夜/1783491825376_581893_第六十五章_盘中窥天.txt', 3226, 1, 1, 681, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9963, 8, '第六十六章 这是一个问题', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825429_187562_第六十六章_这是一个问题.txt', 'novel/将夜/1783491825429_187562_第六十六章_这是一个问题.txt', 4274, 1, 1, 682, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9964, 8, '第六十七章 雪海拾鱼及遗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825441_922151_第六十七章_雪海拾鱼及遗.txt', 'novel/将夜/1783491825441_922151_第六十七章_雪海拾鱼及遗.txt', 3077, 1, 1, 683, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9965, 8, '第六十八章 夜海泛粥及舟', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825480_603082_第六十八章_夜海泛粥及舟.txt', 'novel/将夜/1783491825480_603082_第六十八章_夜海泛粥及舟.txt', 3269, 1, 1, 684, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9966, 8, '第六十九章 那一定很美', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825510_41814_第六十九章_那一定很美.txt', 'novel/将夜/1783491825510_41814_第六十九章_那一定很美.txt', 3178, 1, 1, 685, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9967, 8, '第七十章 摘秧休妻换新天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825531_91874_第七十章_摘秧休妻换新天.txt', 'novel/将夜/1783491825531_91874_第七十章_摘秧休妻换新天.txt', 3107, 1, 1, 686, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9968, 8, '第七十一章 夫子的故事（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825593_648729_第七十一章_夫子的故事（上）.txt', 'novel/将夜/1783491825593_648729_第七十一章_夫子的故事（上）.txt', 3057, 1, 1, 687, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9969, 8, '第七十二章 夫子的故事（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825607_725742_第七十二章_夫子的故事（中）.txt', 'novel/将夜/1783491825607_725742_第七十二章_夫子的故事（中）.txt', 3325, 1, 1, 688, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9970, 8, '第七十三章 夫子的故事（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825617_15619_第七十三章_夫子的故事（下）.txt', 'novel/将夜/1783491825617_15619_第七十三章_夫子的故事（下）.txt', 2995, 1, 1, 689, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9971, 8, '第七十四章 那些年，我们一起逆的天（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825670_348787_第七十四章_那些年，我们一起逆的天（上）.txt', 'novel/将夜/1783491825670_348787_第七十四章_那些年，我们一起逆的天（上）.txt', 3080, 1, 1, 690, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9972, 8, '第七十五章 那些年，我们一起逆的天（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825673_882523_第七十五章_那些年，我们一起逆的天（下）.txt', 'novel/将夜/1783491825673_882523_第七十五章_那些年，我们一起逆的天（下）.txt', 3117, 1, 1, 691, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9973, 8, '第七十六章 身在黑暗，脚踩光明', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825753_145305_第七十六章_身在黑暗，脚踩光明.txt', 'novel/将夜/1783491825753_145305_第七十六章_身在黑暗，脚踩光明.txt', 3204, 1, 1, 692, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9974, 8, '第七十七章 登天（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825763_361230_第七十七章_登天（上）.txt', 'novel/将夜/1783491825763_361230_第七十七章_登天（上）.txt', 3055, 1, 1, 693, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9975, 8, '第七十八章 登天（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825768_792105_第七十八章_登天（下）.txt', 'novel/将夜/1783491825768_792105_第七十八章_登天（下）.txt', 3140, 1, 1, 694, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9976, 8, '第七十九章 不战而别亦无憾', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825835_240341_第七十九章_不战而别亦无憾.txt', 'novel/将夜/1783491825835_240341_第七十九章_不战而别亦无憾.txt', 3071, 1, 1, 695, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9977, 8, '第八十章 故事新编（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825858_494188_第八十章_故事新编（上）.txt', 'novel/将夜/1783491825858_494188_第八十章_故事新编（上）.txt', 3101, 1, 1, 696, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9978, 8, '第八十一章 故事新编（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825883_690215_第八十一章_故事新编（下）.txt', 'novel/将夜/1783491825883_690215_第八十一章_故事新编（下）.txt', 3025, 1, 1, 697, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9979, 8, '第八十二章 秋宫凉', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825908_60663_第八十二章_秋宫凉.txt', 'novel/将夜/1783491825908_60663_第八十二章_秋宫凉.txt', 4088, 1, 1, 698, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9980, 8, '第八十三章 夜宫静', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825956_551126_第八十三章_夜宫静.txt', 'novel/将夜/1783491825956_551126_第八十三章_夜宫静.txt', 2057, 1, 1, 699, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9981, 8, '第八十四章 长安城的关键', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825970_549119_第八十四章_长安城的关键.txt', 'novel/将夜/1783491825970_549119_第八十四章_长安城的关键.txt', 3296, 1, 1, 700, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9982, 8, '第八十五章 有人在等，有人在拦', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491825989_603201_第八十五章_有人在等，有人在拦.txt', 'novel/将夜/1783491825989_603201_第八十五章_有人在等，有人在拦.txt', 3068, 1, 1, 701, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9983, 8, '第八十六章 大幕缓缓开启', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826043_672867_第八十六章_大幕缓缓开启.txt', 'novel/将夜/1783491826043_672867_第八十六章_大幕缓缓开启.txt', 3035, 1, 1, 702, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9984, 8, '第八十七章 成京之战（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826054_603350_第八十七章_成京之战（上）.txt', 'novel/将夜/1783491826054_603350_第八十七章_成京之战（上）.txt', 4228, 1, 1, 703, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9985, 8, '第八十八章 成京之战（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826057_145720_第八十八章_成京之战（下）.txt', 'novel/将夜/1783491826057_145720_第八十八章_成京之战（下）.txt', 2016, 1, 1, 704, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9986, 8, '第八十九章 败在一时', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826119_768803_第八十九章_败在一时.txt', 'novel/将夜/1783491826119_768803_第八十九章_败在一时.txt', 4209, 1, 1, 705, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9987, 8, '第九十章 胜在千世', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826127_536290_第九十章_胜在千世.txt', 'novel/将夜/1783491826127_536290_第九十章_胜在千世.txt', 2117, 1, 1, 706, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9988, 8, '第九十一章 燕事续', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826147_411828_第九十一章_燕事续.txt', 'novel/将夜/1783491826147_411828_第九十一章_燕事续.txt', 2252, 1, 1, 707, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9989, 8, '第九十二章 渭，我心忧', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826198_698530_第九十二章_渭，我心忧.txt', 'novel/将夜/1783491826198_698530_第九十二章_渭，我心忧.txt', 3214, 1, 1, 708, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9990, 8, '第九十三章 渭，无所留', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826199_88812_第九十三章_渭，无所留.txt', 'novel/将夜/1783491826199_88812_第九十三章_渭，无所留.txt', 2114, 1, 1, 709, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9991, 8, '第九十四章 举世伐唐', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826221_372964_第九十四章_举世伐唐.txt', 'novel/将夜/1783491826221_372964_第九十四章_举世伐唐.txt', 2163, 1, 1, 710, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9992, 8, '第九十五章 唐不乱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826263_910745_第九十五章_唐不乱.txt', 'novel/将夜/1783491826263_910745_第九十五章_唐不乱.txt', 4037, 1, 1, 711, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9993, 8, '第九十六章 崤山夜雨，清河水红', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826280_185714_第九十六章_崤山夜雨，清河水红.txt', 'novel/将夜/1783491826280_185714_第九十六章_崤山夜雨，清河水红.txt', 4207, 1, 1, 712, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9994, 8, '第九十七章 南归', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826308_554958_第九十七章_南归.txt', 'novel/将夜/1783491826308_554958_第九十七章_南归.txt', 4014, 1, 1, 713, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9995, 8, '第九十八章 娘娘万岁！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826333_105638_第九十八章_娘娘万岁！.txt', 'novel/将夜/1783491826333_105638_第九十八章_娘娘万岁！.txt', 3189, 1, 1, 714, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9996, 8, '第九十九章 拳重如山，衣带如铁', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826370_752593_第九十九章_拳重如山，衣带如铁.txt', 'novel/将夜/1783491826370_752593_第九十九章_拳重如山，衣带如铁.txt', 2151, 1, 1, 715, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9997, 8, '第一百章 我来过渭城', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826396_427100_第一百章_我来过渭城.txt', 'novel/将夜/1783491826396_427100_第一百章_我来过渭城.txt', 4118, 1, 1, 716, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9998, 8, '第一百零一章 镇北军的态度', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826412_255382_第一百零一章_镇北军的态度.txt', 'novel/将夜/1783491826412_255382_第一百零一章_镇北军的态度.txt', 2131, 1, 1, 717, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (9999, 8, '第一百零二章 身灰心亦灰', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826466_109240_第一百零二章_身灰心亦灰.txt', 'novel/将夜/1783491826466_109240_第一百零二章_身灰心亦灰.txt', 3050, 1, 1, 718, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10000, 8, '第一百零三章 京城夜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826467_248825_第一百零三章_京城夜.txt', 'novel/将夜/1783491826467_248825_第一百零三章_京城夜.txt', 3046, 1, 1, 719, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10001, 8, '第一百零四章 上官扬羽', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826528_51714_第一百零四章_上官扬羽.txt', 'novel/将夜/1783491826528_51714_第一百零四章_上官扬羽.txt', 3159, 1, 1, 720, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10002, 8, '第一百零五章 何明池', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826541_328686_第一百零五章_何明池.txt', 'novel/将夜/1783491826541_328686_第一百零五章_何明池.txt', 2211, 1, 1, 721, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10003, 8, '第一百零六章 大驾，光临', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826545_751869_第一百零六章_大驾，光临.txt', 'novel/将夜/1783491826545_751869_第一百零六章_大驾，光临.txt', 4223, 1, 1, 722, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10004, 8, '第一百零七章 书院的教育', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826608_441085_第一百零七章_书院的教育.txt', 'novel/将夜/1783491826608_441085_第一百零七章_书院的教育.txt', 2182, 1, 1, 723, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10005, 8, '第一百零八章 撕了旧纸，归京', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826616_566233_第一百零八章_撕了旧纸，归京.txt', 'novel/将夜/1783491826616_566233_第一百零八章_撕了旧纸，归京.txt', 2115, 1, 1, 724, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10006, 8, '第一百零九章 为君分忧，与君共勉', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826629_181388_第一百零九章_为君分忧，与君共勉.txt', 'novel/将夜/1783491826629_181388_第一百零九章_为君分忧，与君共勉.txt', 4031, 1, 1, 725, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10007, 8, '第一百一十章 冷酷自今日始', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826680_312879_第一百一十章_冷酷自今日始.txt', 'novel/将夜/1783491826680_312879_第一百一十章_冷酷自今日始.txt', 3052, 1, 1, 726, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10008, 8, '第一百一十一章 去打仗哩', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826697_592980_第一百一十一章_去打仗哩.txt', 'novel/将夜/1783491826697_592980_第一百一十一章_去打仗哩.txt', 3104, 1, 1, 727, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10009, 8, '第一百一十二章 农夫的反击', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826698_53456_第一百一十二章_农夫的反击.txt', 'novel/将夜/1783491826698_53456_第一百一十二章_农夫的反击.txt', 3155, 1, 1, 728, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10010, 8, '第一百一十三章 杨二喜和他的同伴们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826757_654821_第一百一十三章_杨二喜和他的同伴们.txt', 'novel/将夜/1783491826757_654821_第一百一十三章_杨二喜和他的同伴们.txt', 2247, 1, 1, 729, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10011, 8, '第一百一十四章 一步杀一人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826771_883976_第一百一十四章_一步杀一人.txt', 'novel/将夜/1783491826771_883976_第一百一十四章_一步杀一人.txt', 3110, 1, 1, 730, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10012, 8, '第一百一十五章 书院正年少', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826779_137513_第一百一十五章_书院正年少.txt', 'novel/将夜/1783491826779_137513_第一百一十五章_书院正年少.txt', 3089, 1, 1, 731, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10013, 8, '第一百一十六章 二十三年听蝉声', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826861_319246_第一百一十六章_二十三年听蝉声.txt', 'novel/将夜/1783491826861_319246_第一百一十六章_二十三年听蝉声.txt', 3082, 1, 1, 732, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10014, 8, '第一百一十七章 书院依然', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826871_776271_第一百一十七章_书院依然.txt', 'novel/将夜/1783491826871_776271_第一百一十七章_书院依然.txt', 2288, 1, 1, 733, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10015, 8, '第一百一十八章 城头说旧论堵疏', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826908_199393_第一百一十八章_城头说旧论堵疏.txt', 'novel/将夜/1783491826908_199393_第一百一十八章_城头说旧论堵疏.txt', 3081, 1, 1, 734, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10016, 8, '第一百一十九章 七天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826933_807400_第一百一十九章_七天.txt', 'novel/将夜/1783491826933_807400_第一百一十九章_七天.txt', 3120, 1, 1, 735, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10017, 8, '第一百二十章 青峡来袭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491826958_319961_第一百二十章_青峡来袭.txt', 'novel/将夜/1783491826958_319961_第一百二十章_青峡来袭.txt', 3116, 1, 1, 736, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10018, 8, '第一百二十一章 明月出青山', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827007_689803_第一百二十一章_明月出青山.txt', 'novel/将夜/1783491827007_689803_第一百二十一章_明月出青山.txt', 2727, 1, 1, 737, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10019, 8, '第一百二十二章 来战！', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827011_69284_第一百二十二章_来战！.txt', 'novel/将夜/1783491827011_69284_第一百二十二章_来战！.txt', 2650, 1, 1, 738, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10020, 8, '第一百二十三章 此时无声胜有声', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827074_319506_第一百二十三章_此时无声胜有声.txt', 'novel/将夜/1783491827074_319506_第一百二十三章_此时无声胜有声.txt', 3062, 1, 1, 739, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10021, 8, '第一百二十四章 箭雨与红线，来一剑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827078_942103_第一百二十四章_箭雨与红线，来一剑.txt', 'novel/将夜/1783491827078_942103_第一百二十四章_箭雨与红线，来一剑.txt', 3195, 1, 1, 740, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10022, 8, '第一百二十五章 筑篱打铁', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827160_970477_第一百二十五章_筑篱打铁.txt', 'novel/将夜/1783491827160_970477_第一百二十五章_筑篱打铁.txt', 3090, 1, 1, 741, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10023, 8, '第一百二十六章 重音', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827163_334765_第一百二十六章_重音.txt', 'novel/将夜/1783491827163_334765_第一百二十六章_重音.txt', 3281, 1, 1, 742, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10024, 8, '第一百二十七章 第一日', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827211_981674_第一百二十七章_第一日.txt', 'novel/将夜/1783491827211_981674_第一百二十七章_第一日.txt', 3316, 1, 1, 743, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10025, 8, '第一百二十八章 平静的来源（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827238_493017_第一百二十八章_平静的来源（上）.txt', 'novel/将夜/1783491827238_493017_第一百二十八章_平静的来源（上）.txt', 3090, 1, 1, 744, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10026, 8, '第一百二十九章 平静的来源（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827281_984305_第一百二十九章_平静的来源（下）.txt', 'novel/将夜/1783491827281_984305_第一百二十九章_平静的来源（下）.txt', 3099, 1, 1, 745, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10027, 8, '第一百三十章 铁剑请你哭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827282_796796_第一百三十章_铁剑请你哭.txt', 'novel/将夜/1783491827282_796796_第一百三十章_铁剑请你哭.txt', 3221, 1, 1, 746, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10028, 8, '第一百三十一章 此事无关慷慨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827331_219083_第一百三十一章_此事无关慷慨.txt', 'novel/将夜/1783491827331_219083_第一百三十一章_此事无关慷慨.txt', 3277, 1, 1, 747, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10029, 8, '第一百三十二章 万剑成囚', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827343_533577_第一百三十二章_万剑成囚.txt', 'novel/将夜/1783491827343_533577_第一百三十二章_万剑成囚.txt', 3007, 1, 1, 748, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10030, 8, '第一百三十三章 自信者众', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827352_235243_第一百三十三章_自信者众.txt', 'novel/将夜/1783491827352_235243_第一百三十三章_自信者众.txt', 3055, 1, 1, 749, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10031, 8, '第一百三十四章 各种最强', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827405_67373_第一百三十四章_各种最强.txt', 'novel/将夜/1783491827405_67373_第一百三十四章_各种最强.txt', 3173, 1, 1, 750, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10032, 8, '第一百三十五章 当头一棒', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827415_10277_第一百三十五章_当头一棒.txt', 'novel/将夜/1783491827415_10277_第一百三十五章_当头一棒.txt', 2029, 1, 1, 751, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10033, 8, '第一百三十六章 一片黄沙，一场局', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827454_201119_第一百三十六章_一片黄沙，一场局.txt', 'novel/将夜/1783491827454_201119_第一百三十六章_一片黄沙，一场局.txt', 4192, 1, 1, 752, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10034, 8, '第一百三十七章 一夜不眠（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827487_319174_第一百三十七章_一夜不眠（上）.txt', 'novel/将夜/1783491827487_319174_第一百三十七章_一夜不眠（上）.txt', 3240, 1, 1, 753, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10035, 8, '第一百三十八章 一夜不眠（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827508_662124_第一百三十八章_一夜不眠（下）.txt', 'novel/将夜/1783491827508_662124_第一百三十八章_一夜不眠（下）.txt', 2094, 1, 1, 754, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10036, 8, '第一百三十九章 何事秋风落黄叶', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827524_860355_第一百三十九章_何事秋风落黄叶.txt', 'novel/将夜/1783491827524_860355_第一百三十九章_何事秋风落黄叶.txt', 3064, 1, 1, 755, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10037, 8, '第一百四十章 看长安（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827568_827351_第一百四十章_看长安（上）.txt', 'novel/将夜/1783491827568_827351_第一百四十章_看长安（上）.txt', 4054, 1, 1, 756, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10038, 8, '第一百四十一章 看长安（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827578_828821_第一百四十一章_看长安（下）.txt', 'novel/将夜/1783491827578_828821_第一百四十一章_看长安（下）.txt', 2075, 1, 1, 757, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10039, 8, '第一百四十二章 二师兄的规矩（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827598_73332_第一百四十二章_二师兄的规矩（上）.txt', 'novel/将夜/1783491827598_73332_第一百四十二章_二师兄的规矩（上）.txt', 4050, 1, 1, 758, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10040, 8, '第一百四十三章 二师兄的规矩（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827638_966192_第一百四十三章_二师兄的规矩（下）.txt', 'novel/将夜/1783491827638_966192_第一百四十三章_二师兄的规矩（下）.txt', 2231, 1, 1, 759, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10041, 8, '第一百四十四章 木已成舟', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827671_869322_第一百四十四章_木已成舟.txt', 'novel/将夜/1783491827671_869322_第一百四十四章_木已成舟.txt', 3162, 1, 1, 760, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10042, 8, '第一百四十五章 没有如果', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827686_256881_第一百四十五章_没有如果.txt', 'novel/将夜/1783491827686_256881_第一百四十五章_没有如果.txt', 3168, 1, 1, 761, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10043, 8, '第一百四十六章 废而不歇', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827712_724855_第一百四十六章_废而不歇.txt', 'novel/将夜/1783491827712_724855_第一百四十六章_废而不歇.txt', 3093, 1, 1, 762, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10044, 8, '第一百四十七章 青峡论剑（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827743_449937_第一百四十七章_青峡论剑（上）.txt', 'novel/将夜/1783491827743_449937_第一百四十七章_青峡论剑（上）.txt', 3060, 1, 1, 763, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10045, 8, '第一百四十八章 青峡论剑（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827783_363778_第一百四十八章_青峡论剑（下）.txt', 'novel/将夜/1783491827783_363778_第一百四十八章_青峡论剑（下）.txt', 3038, 1, 1, 764, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10046, 8, '第一百四十九章 前来的咫尺，或者天涯', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827841_195935_第一百四十九章_前来的咫尺，或者天涯.txt', 'novel/将夜/1783491827841_195935_第一百四十九章_前来的咫尺，或者天涯.txt', 2270, 1, 1, 765, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10047, 8, '第一百五十章 君不见，黄河之水天上来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827855_616422_第一百五十章_君不见，黄河之水天上来.txt', 'novel/将夜/1783491827855_616422_第一百五十章_君不见，黄河之水天上来.txt', 3141, 1, 1, 766, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10048, 8, '第一百五十一章 千百剑里取一剑，至清至浅', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827857_446460_第一百五十一章_千百剑里取一剑，至清至浅.txt', 'novel/将夜/1783491827857_446460_第一百五十一章_千百剑里取一剑，至清至浅.txt', 2199, 1, 1, 767, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10049, 8, '第一百五十二章 我见青山多妩媚', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827920_706023_第一百五十二章_我见青山多妩媚.txt', 'novel/将夜/1783491827920_706023_第一百五十二章_我见青山多妩媚.txt', 6094, 1, 1, 768, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10050, 8, '第一百五十三章 长安城的敌人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827928_392418_第一百五十三章_长安城的敌人.txt', 'novel/将夜/1783491827928_392418_第一百五十三章_长安城的敌人.txt', 3058, 1, 1, 769, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10051, 8, '第一百五十四章 长安，落雪如幕', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491827930_914801_第一百五十四章_长安，落雪如幕.txt', 'novel/将夜/1783491827930_914801_第一百五十四章_长安，落雪如幕.txt', 3113, 1, 1, 770, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10052, 8, '第一百五十五章 袖卷风雪入城去', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828004_124641_第一百五十五章_袖卷风雪入城去.txt', 'novel/将夜/1783491828004_124641_第一百五十五章_袖卷风雪入城去.txt', 3033, 1, 1, 771, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10053, 8, '第一百五十六章 观主无量', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828018_5846_第一百五十六章_观主无量.txt', 'novel/将夜/1783491828018_5846_第一百五十六章_观主无量.txt', 3252, 1, 1, 772, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10054, 8, '第一百五十七章 雪在烧', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828024_191691_第一百五十七章_雪在烧.txt', 'novel/将夜/1783491828024_191691_第一百五十七章_雪在烧.txt', 3062, 1, 1, 773, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10055, 8, '第一百五十八章 因为伤心，所以尽心', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828082_342891_第一百五十八章_因为伤心，所以尽心.txt', 'novel/将夜/1783491828082_342891_第一百五十八章_因为伤心，所以尽心.txt', 2515, 1, 1, 774, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10056, 8, '第一百五十九章 知守', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828103_201411_第一百五十九章_知守.txt', 'novel/将夜/1783491828103_201411_第一百五十九章_知守.txt', 3127, 1, 1, 775, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10057, 8, '第一百六十章 此路不通', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828147_954656_第一百六十章_此路不通.txt', 'novel/将夜/1783491828147_954656_第一百六十章_此路不通.txt', 2031, 1, 1, 776, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10058, 8, '第一百六十一章 神符，针眼，残荷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828150_338728_第一百六十一章_神符，针眼，残荷.txt', 'novel/将夜/1783491828150_338728_第一百六十一章_神符，针眼，残荷.txt', 2203, 1, 1, 777, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10059, 8, '第一百六十二章 随行随斩', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828178_106292_第一百六十二章_随行随斩.txt', 'novel/将夜/1783491828178_106292_第一百六十二章_随行随斩.txt', 2102, 1, 1, 778, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10060, 8, '第一百六十三章 斩过往', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828221_306752_第一百六十三章_斩过往.txt', 'novel/将夜/1783491828221_306752_第一百六十三章_斩过往.txt', 2177, 1, 1, 779, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10061, 8, '第一百六十四章 可惜', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828225_544044_第一百六十四章_可惜.txt', 'novel/将夜/1783491828225_544044_第一百六十四章_可惜.txt', 2074, 1, 1, 780, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10062, 8, '第一百六十五章 我以长安战无敌（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828246_186695_第一百六十五章_我以长安战无敌（上）.txt', 'novel/将夜/1783491828246_186695_第一百六十五章_我以长安战无敌（上）.txt', 2049, 1, 1, 781, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10063, 8, '第一百六十六章 我以长安战无敌（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828295_286814_第一百六十六章_我以长安战无敌（下）.txt', 'novel/将夜/1783491828295_286814_第一百六十六章_我以长安战无敌（下）.txt', 2144, 1, 1, 782, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10064, 8, '第一百六十七章 冰封（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828329_830910_第一百六十七章_冰封（上）.txt', 'novel/将夜/1783491828329_830910_第一百六十七章_冰封（上）.txt', 2033, 1, 1, 783, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10065, 8, '第一百六十八章 冰封（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828338_993303_第一百六十八章_冰封（下）.txt', 'novel/将夜/1783491828338_993303_第一百六十八章_冰封（下）.txt', 2122, 1, 1, 784, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10066, 8, '第一百六十九章 三元里的少年（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828408_13657_第一百六十九章_三元里的少年（上）.txt', 'novel/将夜/1783491828408_13657_第一百六十九章_三元里的少年（上）.txt', 2162, 1, 1, 785, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10067, 8, '第一百七十章 三元里的少年（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828425_312143_第一百七十章_三元里的少年（下）.txt', 'novel/将夜/1783491828425_312143_第一百七十章_三元里的少年（下）.txt', 2064, 1, 1, 786, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10068, 8, '第一百七十一章 罪恶之城（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828429_607345_第一百七十一章_罪恶之城（上）.txt', 'novel/将夜/1783491828429_607345_第一百七十一章_罪恶之城（上）.txt', 2162, 1, 1, 787, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10069, 8, '第一百七十二章 罪恶之城（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828492_774164_第一百七十二章_罪恶之城（下）.txt', 'novel/将夜/1783491828492_774164_第一百七十二章_罪恶之城（下）.txt', 3142, 1, 1, 788, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10070, 8, '第一百七十三章 赴死', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828510_649439_第一百七十三章_赴死.txt', 'novel/将夜/1783491828510_649439_第一百七十三章_赴死.txt', 2030, 1, 1, 789, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10071, 8, '第一百七十四章 君子国的不甘（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828515_683524_第一百七十四章_君子国的不甘（上）.txt', 'novel/将夜/1783491828515_683524_第一百七十四章_君子国的不甘（上）.txt', 2167, 1, 1, 790, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10072, 8, '第一百七十五章 君子国的不甘（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828561_988154_第一百七十五章_君子国的不甘（中）.txt', 'novel/将夜/1783491828561_988154_第一百七十五章_君子国的不甘（中）.txt', 2070, 1, 1, 791, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10073, 8, '第一百七十六章 君子国的不甘（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828601_125438_第一百七十六章_君子国的不甘（下）.txt', 'novel/将夜/1783491828601_125438_第一百七十六章_君子国的不甘（下）.txt', 3091, 1, 1, 792, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10074, 8, '第一百七十七章 如果天不能容我', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828636_61226_第一百七十七章_如果天不能容我.txt', 'novel/将夜/1783491828636_61226_第一百七十七章_如果天不能容我.txt', 3103, 1, 1, 793, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10075, 8, '第一百七十八章 千万人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828637_621249_第一百七十八章_千万人.txt', 'novel/将夜/1783491828637_621249_第一百七十八章_千万人.txt', 3196, 1, 1, 794, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10076, 8, '第一百七十九章 千万刀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828685_651972_第一百七十九章_千万刀.txt', 'novel/将夜/1783491828685_651972_第一百七十九章_千万刀.txt', 3019, 1, 1, 795, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10077, 8, '第一百八十章 在青天上写字', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828731_176446_第一百八十章_在青天上写字.txt', 'novel/将夜/1783491828731_176446_第一百八十章_在青天上写字.txt', 3013, 1, 1, 796, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10078, 8, '第一百八十一章 请受千刀万剐', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828737_825953_第一百八十一章_请受千刀万剐.txt', 'novel/将夜/1783491828737_825953_第一百八十一章_请受千刀万剐.txt', 3009, 1, 1, 797, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10079, 8, '第一百八十二章 为人间所破（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828759_793592_第一百八十二章_为人间所破（上）.txt', 'novel/将夜/1783491828759_793592_第一百八十二章_为人间所破（上）.txt', 3042, 1, 1, 798, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10080, 8, '第一百八十三章 为人间所破（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828842_362508_第一百八十三章_为人间所破（下）.txt', 'novel/将夜/1783491828842_362508_第一百八十三章_为人间所破（下）.txt', 3602, 1, 1, 799, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10081, 8, '第一百八十四章 放声而笑（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828851_626027_第一百八十四章_放声而笑（上）.txt', 'novel/将夜/1783491828851_626027_第一百八十四章_放声而笑（上）.txt', 2146, 1, 1, 800, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10082, 8, '第一百八十五章 放声而笑（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828877_563863_第一百八十五章_放声而笑（下）.txt', 'novel/将夜/1783491828877_563863_第一百八十五章_放声而笑（下）.txt', 4061, 1, 1, 801, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10083, 8, '第一百八十六章 归来（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828925_832635_第一百八十六章_归来（上）.txt', 'novel/将夜/1783491828925_832635_第一百八十六章_归来（上）.txt', 3199, 1, 1, 802, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10084, 8, '第一百八十七章 归来（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828949_244461_第一百八十七章_归来（中）.txt', 'novel/将夜/1783491828949_244461_第一百八十七章_归来（中）.txt', 3116, 1, 1, 803, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10085, 8, '第一百八十八章 归来（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828954_530960_第一百八十八章_归来（下）.txt', 'novel/将夜/1783491828954_530960_第一百八十八章_归来（下）.txt', 3071, 1, 1, 804, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10086, 8, '第一百八十九章 茶叙汤言', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491828999_906924_第一百八十九章_茶叙汤言.txt', 'novel/将夜/1783491828999_906924_第一百八十九章_茶叙汤言.txt', 3085, 1, 1, 805, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10087, 8, '第一百九十章 府中灯如豆，扶拐笑披风', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829025_303828_第一百九十章_府中灯如豆，扶拐笑披风.txt', 'novel/将夜/1783491829025_303828_第一百九十章_府中灯如豆，扶拐笑披风.txt', 3145, 1, 1, 806, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10088, 8, '第一百九十一章 断弩断刀断念想', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829034_347557_第一百九十一章_断弩断刀断念想.txt', 'novel/将夜/1783491829034_347557_第一百九十一章_断弩断刀断念想.txt', 3021, 1, 1, 807, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10089, 8, '第一百九十二章 想生想死想杀人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829073_6649_第一百九十二章_想生想死想杀人.txt', 'novel/将夜/1783491829073_6649_第一百九十二章_想生想死想杀人.txt', 2089, 1, 1, 808, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10090, 8, '第一百九十三章 天上人间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829095_681829_第一百九十三章_天上人间.txt', 'novel/将夜/1783491829095_681829_第一百九十三章_天上人间.txt', 3038, 1, 1, 809, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10091, 8, '第一百九十四章 世内事外', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829133_659183_第一百九十四章_世内事外.txt', 'novel/将夜/1783491829133_659183_第一百九十四章_世内事外.txt', 3112, 1, 1, 810, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10092, 8, '第一百九十五章 与春雨一道来临的女子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829139_613609_第一百九十五章_与春雨一道来临的女子.txt', 'novel/将夜/1783491829139_613609_第一百九十五章_与春雨一道来临的女子.txt', 3093, 1, 1, 811, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10093, 8, '第一百九十六章 谈判可以不是战斗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829168_119327_第一百九十六章_谈判可以不是战斗.txt', 'novel/将夜/1783491829168_119327_第一百九十六章_谈判可以不是战斗.txt', 3171, 1, 1, 812, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10094, 8, '第一百九十七章 有人来到长安城', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829212_556126_第一百九十七章_有人来到长安城.txt', 'novel/将夜/1783491829212_556126_第一百九十七章_有人来到长安城.txt', 3057, 1, 1, 813, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10095, 8, '第一百九十八章 那人饮酒', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829227_501319_第一百九十八章_那人饮酒.txt', 'novel/将夜/1783491829227_501319_第一百九十八章_那人饮酒.txt', 3019, 1, 1, 814, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10096, 8, '第一百九十九章 请进', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829266_390044_第一百九十九章_请进.txt', 'novel/将夜/1783491829266_390044_第一百九十九章_请进.txt', 2062, 1, 1, 815, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10097, 8, '第二百章 有人来到人间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829322_368488_第二百章_有人来到人间.txt', 'novel/将夜/1783491829322_368488_第二百章_有人来到人间.txt', 3192, 1, 1, 816, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10098, 8, '第二百零一章 那人说了一句话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829335_641235_第二百零一章_那人说了一句话.txt', 'novel/将夜/1783491829335_641235_第二百零一章_那人说了一句话.txt', 2222, 1, 1, 817, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10099, 8, '第二百零二章 关于愤怒和勇气的抉择', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829366_687848_第二百零二章_关于愤怒和勇气的抉择.txt', 'novel/将夜/1783491829366_687848_第二百零二章_关于愤怒和勇气的抉择.txt', 3107, 1, 1, 818, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10100, 8, '第二百零三章 向月而歌，等待着', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829403_919921_第二百零三章_向月而歌，等待着.txt', 'novel/将夜/1783491829403_919921_第二百零三章_向月而歌，等待着.txt', 2488, 1, 1, 819, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10101, 8, '第二百零四章 春雨中的白幡', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829417_270459_第二百零四章_春雨中的白幡.txt', 'novel/将夜/1783491829417_270459_第二百零四章_春雨中的白幡.txt', 3105, 1, 1, 820, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10102, 8, '第二百零五章 不借春雨洗我血', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829450_663175_第二百零五章_不借春雨洗我血.txt', 'novel/将夜/1783491829450_663175_第二百零五章_不借春雨洗我血.txt', 3149, 1, 1, 821, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10103, 8, '第二百零六章 坐困愁城', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829480_919134_第二百零六章_坐困愁城.txt', 'novel/将夜/1783491829480_919134_第二百零六章_坐困愁城.txt', 3083, 1, 1, 822, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10104, 8, '第二百零七章 生死之间有大物', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829512_485593_第二百零七章_生死之间有大物.txt', 'novel/将夜/1783491829512_485593_第二百零七章_生死之间有大物.txt', 3040, 1, 1, 823, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10105, 8, '第二百零八章 城外春雨如浊泪', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829527_820484_第二百零八章_城外春雨如浊泪.txt', 'novel/将夜/1783491829527_820484_第二百零八章_城外春雨如浊泪.txt', 2730, 1, 1, 824, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10106, 8, '第一章 她', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829564_405896_第一章_她.txt', 'novel/将夜/1783491829564_405896_第一章_她.txt', 3107, 1, 1, 825, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10107, 8, '第二章 它', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829574_417869_第二章_它.txt', 'novel/将夜/1783491829574_417869_第二章_它.txt', 3120, 1, 1, 826, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10108, 8, '第三章 他们', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829608_535646_第三章_他们.txt', 'novel/将夜/1783491829608_535646_第三章_他们.txt', 3031, 1, 1, 827, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10109, 8, '第四章 我爱世人（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829653_928281_第四章_我爱世人（上）.txt', 'novel/将夜/1783491829653_928281_第四章_我爱世人（上）.txt', 3012, 1, 1, 828, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10110, 8, '第五章 我爱世人（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829667_502661_第五章_我爱世人（下）.txt', 'novel/将夜/1783491829667_502661_第五章_我爱世人（下）.txt', 3085, 1, 1, 829, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10111, 8, '第六章 父子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829697_466659_第六章_父子.txt', 'novel/将夜/1783491829697_466659_第六章_父子.txt', 3077, 1, 1, 830, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10112, 8, '第七章 满山桃花开遍', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829725_243237_第七章_满山桃花开遍.txt', 'novel/将夜/1783491829725_243237_第七章_满山桃花开遍.txt', 2677, 1, 1, 831, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10113, 8, '第八章 曾经的同窗', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829740_629928_第八章_曾经的同窗.txt', 'novel/将夜/1783491829740_629928_第八章_曾经的同窗.txt', 3214, 1, 1, 832, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10114, 8, '第九章 青荷渐圆人思见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829792_539148_第九章_青荷渐圆人思见.txt', 'novel/将夜/1783491829792_539148_第九章_青荷渐圆人思见.txt', 3060, 1, 1, 833, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10115, 8, '第十章 去接她', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829810_152415_第十章_去接她.txt', 'novel/将夜/1783491829810_152415_第十章_去接她.txt', 3282, 1, 1, 834, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10116, 8, '第十一章 富春江也洗不尽', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829833_256649_第十一章_富春江也洗不尽.txt', 'novel/将夜/1783491829833_256649_第十一章_富春江也洗不尽.txt', 3121, 1, 1, 835, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10117, 8, '第十二章 阳州城外一破庙', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829882_859141_第十二章_阳州城外一破庙.txt', 'novel/将夜/1783491829882_859141_第十二章_阳州城外一破庙.txt', 3063, 1, 1, 836, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10118, 8, '第十三章 前事如尘', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829926_501766_第十三章_前事如尘.txt', 'novel/将夜/1783491829926_501766_第十三章_前事如尘.txt', 4067, 1, 1, 837, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10119, 8, '第十四章 难以入眠', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829934_329022_第十四章_难以入眠.txt', 'novel/将夜/1783491829934_329022_第十四章_难以入眠.txt', 2069, 1, 1, 838, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10120, 8, '第十五章 破屋里的男子', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491829955_110097_第十五章_破屋里的男子.txt', 'novel/将夜/1783491829955_110097_第十五章_破屋里的男子.txt', 3371, 1, 1, 839, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10121, 8, '第十六章 市井之中，自有圣人（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830004_349937_第十六章_市井之中，自有圣人（上）.txt', 'novel/将夜/1783491830004_349937_第十六章_市井之中，自有圣人（上）.txt', 3120, 1, 1, 840, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10122, 8, '第十七章 市井之中，自有圣人（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830011_183702_第十七章_市井之中，自有圣人（下）.txt', 'novel/将夜/1783491830011_183702_第十七章_市井之中，自有圣人（下）.txt', 3125, 1, 1, 841, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10123, 8, '第十八章 月缺', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830045_251492_第十八章_月缺.txt', 'novel/将夜/1783491830045_251492_第十八章_月缺.txt', 3109, 1, 1, 842, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10124, 8, '第十九章 一骑红尘入神国', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830071_705344_第十九章_一骑红尘入神国.txt', 'novel/将夜/1783491830071_705344_第十九章_一骑红尘入神国.txt', 3127, 1, 1, 843, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10125, 8, '第二十章 无人知是故人来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830084_411883_第二十章_无人知是故人来.txt', 'novel/将夜/1783491830084_411883_第二十章_无人知是故人来.txt', 3427, 1, 1, 844, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10126, 8, '第二十一章 相看两厌（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830133_4402_第二十一章_相看两厌（上）.txt', 'novel/将夜/1783491830133_4402_第二十一章_相看两厌（上）.txt', 3136, 1, 1, 845, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10127, 8, '第二十二章 相看两厌（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830162_172783_第二十二章_相看两厌（中）.txt', 'novel/将夜/1783491830162_172783_第二十二章_相看两厌（中）.txt', 3154, 1, 1, 846, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10128, 8, '第二十三章 相看两厌（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830179_281276_第二十三章_相看两厌（下）.txt', 'novel/将夜/1783491830179_281276_第二十三章_相看两厌（下）.txt', 3204, 1, 1, 847, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10129, 8, '第二十四章 去念', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830217_231648_第二十四章_去念.txt', 'novel/将夜/1783491830217_231648_第二十四章_去念.txt', 3121, 1, 1, 848, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10130, 8, '第二十五章 海雨天风，往来不独', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830247_649305_第二十五章_海雨天风，往来不独.txt', 'novel/将夜/1783491830247_649305_第二十五章_海雨天风，往来不独.txt', 3273, 1, 1, 849, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10131, 8, '第二十六章 花前月下（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830253_37031_第二十六章_花前月下（上）.txt', 'novel/将夜/1783491830253_37031_第二十六章_花前月下（上）.txt', 3024, 1, 1, 850, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10132, 8, '第二十七章 花前月下（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830288_847332_第二十七章_花前月下（下）.txt', 'novel/将夜/1783491830288_847332_第二十七章_花前月下（下）.txt', 3434, 1, 1, 851, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10133, 8, '第二十八章 能当祭品的废物都不是废物', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830319_93663_第二十八章_能当祭品的废物都不是废物.txt', 'novel/将夜/1783491830319_93663_第二十八章_能当祭品的废物都不是废物.txt', 3194, 1, 1, 852, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10134, 8, '第二十九章 红薯易冷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830326_66857_第二十九章_红薯易冷.txt', 'novel/将夜/1783491830326_66857_第二十九章_红薯易冷.txt', 3076, 1, 1, 853, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10135, 8, '第三十章 南海少女', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830372_208470_第三十章_南海少女.txt', 'novel/将夜/1783491830372_208470_第三十章_南海少女.txt', 3192, 1, 1, 854, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10136, 8, '第三十一章 七进知守观', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830404_84253_第三十一章_七进知守观.txt', 'novel/将夜/1783491830404_84253_第三十一章_七进知守观.txt', 3081, 1, 1, 855, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10137, 8, '第三十二章 清静的废人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830434_927728_第三十二章_清静的废人.txt', 'novel/将夜/1783491830434_927728_第三十二章_清静的废人.txt', 3053, 1, 1, 856, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10138, 8, '第三十三章 道门的赌博', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830483_945620_第三十三章_道门的赌博.txt', 'novel/将夜/1783491830483_945620_第三十三章_道门的赌博.txt', 3010, 1, 1, 857, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10139, 8, '第三十四章 断发', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830515_19208_第三十四章_断发.txt', 'novel/将夜/1783491830515_19208_第三十四章_断发.txt', 3373, 1, 1, 858, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10140, 8, '第三十五章 明志', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830538_203349_第三十五章_明志.txt', 'novel/将夜/1783491830538_203349_第三十五章_明志.txt', 3242, 1, 1, 859, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10141, 8, '第三十六章 生死相许', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830551_733541_第三十六章_生死相许.txt', 'novel/将夜/1783491830551_733541_第三十六章_生死相许.txt', 3000, 1, 1, 860, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10142, 8, '第三十七章 光明祭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830590_236030_第三十七章_光明祭.txt', 'novel/将夜/1783491830590_236030_第三十七章_光明祭.txt', 3037, 1, 1, 861, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10143, 8, '第三十八章 桃花雨里等人来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830620_385256_第三十八章_桃花雨里等人来.txt', 'novel/将夜/1783491830620_385256_第三十八章_桃花雨里等人来.txt', 3187, 1, 1, 862, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10144, 8, '第三十九章 乐天的祭品', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830658_339165_第三十九章_乐天的祭品.txt', 'novel/将夜/1783491830658_339165_第三十九章_乐天的祭品.txt', 3523, 1, 1, 863, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10145, 8, '第四十章 不一样的奉天篇', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830675_411596_第四十章_不一样的奉天篇.txt', 'novel/将夜/1783491830675_411596_第四十章_不一样的奉天篇.txt', 3128, 1, 1, 864, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10146, 8, '第四十一章 南海神官', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830692_988272_第四十一章_南海神官.txt', 'novel/将夜/1783491830692_988272_第四十一章_南海神官.txt', 3130, 1, 1, 865, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10147, 8, '第四十二章 桃山之乱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830743_148245_第四十二章_桃山之乱.txt', 'novel/将夜/1783491830743_148245_第四十二章_桃山之乱.txt', 3053, 1, 1, 866, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10148, 8, '第四十三章 裁决的剑（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830759_655531_第四十三章_裁决的剑（上）.txt', 'novel/将夜/1783491830759_655531_第四十三章_裁决的剑（上）.txt', 3201, 1, 1, 867, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10149, 8, '第四十四章 裁决的剑（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830781_790120_第四十四章_裁决的剑（下）.txt', 'novel/将夜/1783491830781_790120_第四十四章_裁决的剑（下）.txt', 3160, 1, 1, 868, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10150, 8, '第四十五章 大戏里的男人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830835_90211_第四十五章_大戏里的男人.txt', 'novel/将夜/1783491830835_90211_第四十五章_大戏里的男人.txt', 4099, 1, 1, 869, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10151, 8, '第四十六章 有人闯山', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830872_163885_第四十六章_有人闯山.txt', 'novel/将夜/1783491830872_163885_第四十六章_有人闯山.txt', 2046, 1, 1, 870, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10152, 8, '第四十七章 唱支山歌给你听，我自威风凛凛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830894_818907_第四十七章_唱支山歌给你听，我自威风凛凛.txt', 'novel/将夜/1783491830894_818907_第四十七章_唱支山歌给你听，我自威风凛凛.txt', 3298, 1, 1, 871, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10153, 8, '第四十八章 你想战，那便战（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830907_360951_第四十八章_你想战，那便战（上）.txt', 'novel/将夜/1783491830907_360951_第四十八章_你想战，那便战（上）.txt', 3157, 1, 1, 872, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10154, 8, '第四十九章 你想战，那便战（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830948_965730_第四十九章_你想战，那便战（下）.txt', 'novel/将夜/1783491830948_965730_第四十九章_你想战，那便战（下）.txt', 3159, 1, 1, 873, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10155, 8, '第五十章 书院算天（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830975_122304_第五十章_书院算天（上）.txt', 'novel/将夜/1783491830975_122304_第五十章_书院算天（上）.txt', 3133, 1, 1, 874, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10156, 8, '第五十一章 书院算天（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491830983_340697_第五十一章_书院算天（下）.txt', 'novel/将夜/1783491830983_340697_第五十一章_书院算天（下）.txt', 2040, 1, 1, 875, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10157, 8, '第五十二章 斩尘缘', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831028_249017_第五十二章_斩尘缘.txt', 'novel/将夜/1783491831028_249017_第五十二章_斩尘缘.txt', 3182, 1, 1, 876, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10158, 8, '第五十三章 剑起时，你我在桥的两头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831049_427081_第五十三章_剑起时，你我在桥的两头.txt', 'novel/将夜/1783491831049_427081_第五十三章_剑起时，你我在桥的两头.txt', 4345, 1, 1, 877, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10159, 8, '第五十四章 斩不断', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831068_63237_第五十四章_斩不断.txt', 'novel/将夜/1783491831068_63237_第五十四章_斩不断.txt', 3076, 1, 1, 878, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10160, 8, '第五十五章 蚍蜉撼树谈何易，我于人间全无敌！（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831110_959819_第五十五章_蚍蜉撼树谈何易，我于人间全无敌！（上）.txt', 'novel/将夜/1783491831110_959819_第五十五章_蚍蜉撼树谈何易，我于人间全无敌！（上）.txt', 3515, 1, 1, 879, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10161, 8, '第五十六章 蚍蜉撼树谈何易，我于人间全无敌！（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831129_953845_第五十六章_蚍蜉撼树谈何易，我于人间全无敌！（中）.txt', 'novel/将夜/1783491831129_953845_第五十六章_蚍蜉撼树谈何易，我于人间全无敌！（中）.txt', 3017, 1, 1, 880, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10162, 8, '第五十七章 蚍蜉撼树谈何易，我于人间全无敌！（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831136_105489_第五十七章_蚍蜉撼树谈何易，我于人间全无敌！（下）.txt', 'novel/将夜/1783491831136_105489_第五十七章_蚍蜉撼树谈何易，我于人间全无敌！（下）.txt', 4136, 1, 1, 881, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10163, 8, '第五十八章 天人交战', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831190_210944_第五十八章_天人交战.txt', 'novel/将夜/1783491831190_210944_第五十八章_天人交战.txt', 3159, 1, 1, 882, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10164, 8, '第五十九章 昊天在怀，我观人间如沧海', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831197_408135_第五十九章_昊天在怀，我观人间如沧海.txt', 'novel/将夜/1783491831197_408135_第五十九章_昊天在怀，我观人间如沧海.txt', 2124, 1, 1, 883, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10165, 8, '第六十章 君陌一步，南来一箭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831208_48589_第六十章_君陌一步，南来一箭.txt', 'novel/将夜/1783491831208_48589_第六十章_君陌一步，南来一箭.txt', 4172, 1, 1, 884, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10166, 8, '第六十一章 曾经黄河滔滔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831262_148347_第六十一章_曾经黄河滔滔.txt', 'novel/将夜/1783491831262_148347_第六十一章_曾经黄河滔滔.txt', 3100, 1, 1, 885, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10167, 8, '第六十二章 理还乱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831267_141005_第六十二章_理还乱.txt', 'novel/将夜/1783491831267_141005_第六十二章_理还乱.txt', 3130, 1, 1, 886, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10168, 8, '第六十三章 登桃山', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831277_429126_第六十三章_登桃山.txt', 'novel/将夜/1783491831277_429126_第六十三章_登桃山.txt', 3462, 1, 1, 887, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10169, 8, '第六十四章 问天（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831346_346626_第六十四章_问天（上）.txt', 'novel/将夜/1783491831346_346626_第六十四章_问天（上）.txt', 2136, 1, 1, 888, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10170, 8, '第六十五章 问天（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831363_172976_第六十五章_问天（下）.txt', 'novel/将夜/1783491831363_172976_第六十五章_问天（下）.txt', 3111, 1, 1, 889, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10171, 8, '第六十六章 桑桑虐我千百遍（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831415_143601_第六十六章_桑桑虐我千百遍（上）.txt', 'novel/将夜/1783491831415_143601_第六十六章_桑桑虐我千百遍（上）.txt', 3233, 1, 1, 890, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10172, 8, '第六十七章 桑桑虐我千百遍（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831420_795880_第六十七章_桑桑虐我千百遍（下）.txt', 'novel/将夜/1783491831420_795880_第六十七章_桑桑虐我千百遍（下）.txt', 3352, 1, 1, 891, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10173, 8, '第六十八章 这种感觉', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831429_582665_第六十八章_这种感觉.txt', 'novel/将夜/1783491831429_582665_第六十八章_这种感觉.txt', 3220, 1, 1, 892, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10174, 8, '第六十九章 辗转反侧', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831484_227695_第六十九章_辗转反侧.txt', 'novel/将夜/1783491831484_227695_第六十九章_辗转反侧.txt', 3232, 1, 1, 893, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10175, 8, '第七十章 那些你们所不能了解的事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831557_566760_第七十章_那些你们所不能了解的事.txt', 'novel/将夜/1783491831557_566760_第七十章_那些你们所不能了解的事.txt', 3161, 1, 1, 894, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10176, 8, '第七十一章 三件小事之一', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831572_958877_第七十一章_三件小事之一.txt', 'novel/将夜/1783491831572_958877_第七十一章_三件小事之一.txt', 3116, 1, 1, 895, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10177, 8, '第七十二章 三件小事之二', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831584_355911_第七十二章_三件小事之二.txt', 'novel/将夜/1783491831584_355911_第七十二章_三件小事之二.txt', 3148, 1, 1, 896, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10178, 8, '第七十三章 这样有意思吗？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831634_577531_第七十三章_这样有意思吗？.txt', 'novel/将夜/1783491831634_577531_第七十三章_这样有意思吗？.txt', 3264, 1, 1, 897, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10179, 8, '第七十四章 光明神殿里的日子（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831652_381566_第七十四章_光明神殿里的日子（上）.txt', 'novel/将夜/1783491831652_381566_第七十四章_光明神殿里的日子（上）.txt', 3119, 1, 1, 898, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10180, 8, '第七十五章 光明神殿里的日子（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831664_229741_第七十五章_光明神殿里的日子（下）.txt', 'novel/将夜/1783491831664_229741_第七十五章_光明神殿里的日子（下）.txt', 3204, 1, 1, 899, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10181, 8, '第七十六章 颤栗（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831703_535164_第七十六章_颤栗（上）.txt', 'novel/将夜/1783491831703_535164_第七十六章_颤栗（上）.txt', 3169, 1, 1, 900, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10182, 8, '第七十七章 颤栗（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831733_234991_第七十七章_颤栗（下）.txt', 'novel/将夜/1783491831733_234991_第七十七章_颤栗（下）.txt', 3141, 1, 1, 901, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10183, 8, '第七十八章 同赴深渊', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831770_892378_第七十八章_同赴深渊.txt', 'novel/将夜/1783491831770_892378_第七十八章_同赴深渊.txt', 3142, 1, 1, 902, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10184, 8, '第七十九章 出渊见观', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831775_865135_第七十九章_出渊见观.txt', 'novel/将夜/1783491831775_865135_第七十九章_出渊见观.txt', 3106, 1, 1, 903, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10185, 8, '第八十章 桃山雪乱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831801_995434_第八十章_桃山雪乱.txt', 'novel/将夜/1783491831801_995434_第八十章_桃山雪乱.txt', 2166, 1, 1, 904, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10186, 8, '第八十一章 黄河之前想太多', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831861_383661_第八十一章_黄河之前想太多.txt', 'novel/将夜/1783491831861_383661_第八十一章_黄河之前想太多.txt', 3210, 1, 1, 905, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10187, 8, '第八十二章 黯然销魂者，过河与棉花糖', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831890_696293_第八十二章_黯然销魂者，过河与棉花糖.txt', 'novel/将夜/1783491831890_696293_第八十二章_黯然销魂者，过河与棉花糖.txt', 3241, 1, 1, 906, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10188, 8, '第八十三章 那些谁都不明白的事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831918_374910_第八十三章_那些谁都不明白的事.txt', 'novel/将夜/1783491831918_374910_第八十三章_那些谁都不明白的事.txt', 3114, 1, 1, 907, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10189, 8, '第八十四章 人至贱', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831937_688737_第八十四章_人至贱.txt', 'novel/将夜/1783491831937_688737_第八十四章_人至贱.txt', 3466, 1, 1, 908, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10190, 8, '第八十五章 闯宫', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491831965_562334_第八十五章_闯宫.txt', 'novel/将夜/1783491831965_562334_第八十五章_闯宫.txt', 3153, 1, 1, 909, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10191, 8, '第八十六章 云上的草书', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832014_582611_第八十六章_云上的草书.txt', 'novel/将夜/1783491832014_582611_第八十六章_云上的草书.txt', 3157, 1, 1, 910, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10192, 8, '第八十七章 大泼墨，云有些脏', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832030_204848_第八十七章_大泼墨，云有些脏.txt', 'novel/将夜/1783491832030_204848_第八十七章_大泼墨，云有些脏.txt', 3267, 1, 1, 911, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10193, 8, '第八十八章 一些小事', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832045_400552_第八十八章_一些小事.txt', 'novel/将夜/1783491832045_400552_第八十八章_一些小事.txt', 3299, 1, 1, 912, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10194, 8, '第八十九章 她的身影', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832109_490813_第八十九章_她的身影.txt', 'novel/将夜/1783491832109_490813_第八十九章_她的身影.txt', 3120, 1, 1, 913, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10195, 8, '第九十章 无题', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832116_161855_第九十章_无题.txt', 'novel/将夜/1783491832116_161855_第九十章_无题.txt', 3601, 1, 1, 914, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10196, 8, '第九十一章 我要去看海', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832118_485207_第九十一章_我要去看海.txt', 'novel/将夜/1783491832118_485207_第九十一章_我要去看海.txt', 4231, 1, 1, 915, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10197, 8, '第九十二章 我想我是海', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832179_274718_第九十二章_我想我是海.txt', 'novel/将夜/1783491832179_274718_第九十二章_我想我是海.txt', 2173, 1, 1, 916, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10198, 8, '第九十三章 我不在众生之中', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832203_429220_第九十三章_我不在众生之中.txt', 'novel/将夜/1783491832203_429220_第九十三章_我不在众生之中.txt', 3216, 1, 1, 917, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10199, 8, '第九十四章 天亦病（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832221_207921_第九十四章_天亦病（上）.txt', 'novel/将夜/1783491832221_207921_第九十四章_天亦病（上）.txt', 2072, 1, 1, 918, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10200, 8, '第九十五章 天亦病（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832253_476717_第九十五章_天亦病（中）.txt', 'novel/将夜/1783491832253_476717_第九十五章_天亦病（中）.txt', 3384, 1, 1, 919, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10201, 8, '第九十六章 天亦病（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832296_791810_第九十六章_天亦病（下）.txt', 'novel/将夜/1783491832296_791810_第九十六章_天亦病（下）.txt', 3105, 1, 1, 920, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10202, 8, '第九十七章 月有圆缺，人有老病', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832329_187116_第九十七章_月有圆缺，人有老病.txt', 'novel/将夜/1783491832329_187116_第九十七章_月有圆缺，人有老病.txt', 3231, 1, 1, 921, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10203, 8, '第九十八章 陋巷', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832353_602978_第九十八章_陋巷.txt', 'novel/将夜/1783491832353_602978_第九十八章_陋巷.txt', 3121, 1, 1, 922, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10204, 8, '第九十九章 陋室', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832378_839166_第九十九章_陋室.txt', 'novel/将夜/1783491832378_839166_第九十九章_陋室.txt', 3465, 1, 1, 923, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10205, 8, '第一百章 好久不见', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832408_504770_第一百章_好久不见.txt', 'novel/将夜/1783491832408_504770_第一百章_好久不见.txt', 4006, 1, 1, 924, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10206, 8, '第一百零一章 替天行道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832424_981943_第一百零一章_替天行道.txt', 'novel/将夜/1783491832424_981943_第一百零一章_替天行道.txt', 3033, 1, 1, 925, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10207, 8, '第一百零二章 人生就是一场修行', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832482_519672_第一百零二章_人生就是一场修行.txt', 'novel/将夜/1783491832482_519672_第一百零二章_人生就是一场修行.txt', 3196, 1, 1, 926, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10208, 8, '第一百零三章 人世间（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832488_42303_第一百零三章_人世间（上）.txt', 'novel/将夜/1783491832488_42303_第一百零三章_人世间（上）.txt', 3055, 1, 1, 927, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10209, 8, '第一百零四章 人世间（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832527_933936_第一百零四章_人世间（下）.txt', 'novel/将夜/1783491832527_933936_第一百零四章_人世间（下）.txt', 3027, 1, 1, 928, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10210, 8, '第一百零五章 泥沼里问天，玉树下拾物', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832560_880346_第一百零五章_泥沼里问天，玉树下拾物.txt', 'novel/将夜/1783491832560_880346_第一百零五章_泥沼里问天，玉树下拾物.txt', 3068, 1, 1, 929, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10211, 8, '第一百零六章 菩提树下踏山行', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832567_402713_第一百零六章_菩提树下踏山行.txt', 'novel/将夜/1783491832567_402713_第一百零六章_菩提树下踏山行.txt', 3064, 1, 1, 930, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10212, 8, '第一百零七章 坐井观天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832631_100858_第一百零七章_坐井观天.txt', 'novel/将夜/1783491832631_100858_第一百零七章_坐井观天.txt', 3065, 1, 1, 931, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10213, 8, '第一百零八章 真好看', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832647_722094_第一百零八章_真好看.txt', 'novel/将夜/1783491832647_722094_第一百零八章_真好看.txt', 3207, 1, 1, 932, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10214, 8, '第一百零九章 真难看', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832653_239140_第一百零九章_真难看.txt', 'novel/将夜/1783491832653_239140_第一百零九章_真难看.txt', 3152, 1, 1, 933, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10215, 8, '第一百一十章 崖壁上的雪莲花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832716_648712_第一百一十章_崖壁上的雪莲花.txt', 'novel/将夜/1783491832716_648712_第一百一十章_崖壁上的雪莲花.txt', 3114, 1, 1, 934, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10216, 8, '第一百一十一章 君陌修佛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832729_41149_第一百一十一章_君陌修佛.txt', 'novel/将夜/1783491832729_41149_第一百一十一章_君陌修佛.txt', 3252, 1, 1, 935, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10217, 8, '第一百一十二章 晨钟惊心，有佛光再至', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832732_924173_第一百一十二章_晨钟惊心，有佛光再至.txt', 'novel/将夜/1783491832732_924173_第一百一十二章_晨钟惊心，有佛光再至.txt', 4058, 1, 1, 936, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10218, 8, '第一百一十三章 佛的手掌心', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832787_823989_第一百一十三章_佛的手掌心.txt', 'novel/将夜/1783491832787_823989_第一百一十三章_佛的手掌心.txt', 3019, 1, 1, 937, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10219, 8, '第一百一十四章 西方世界，宁缺极乐', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832807_436476_第一百一十四章_西方世界，宁缺极乐.txt', 'novel/将夜/1783491832807_436476_第一百一十四章_西方世界，宁缺极乐.txt', 3121, 1, 1, 938, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10220, 8, '第一百一十五章 白塔出云', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832824_435811_第一百一十五章_白塔出云.txt', 'novel/将夜/1783491832824_435811_第一百一十五章_白塔出云.txt', 3071, 1, 1, 939, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10221, 8, '第一百一十六章 一颗青梨五百年', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832882_856570_第一百一十六章_一颗青梨五百年.txt', 'novel/将夜/1783491832882_856570_第一百一十六章_一颗青梨五百年.txt', 3138, 1, 1, 940, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10222, 8, '第一百一十七章 棋盘的那头', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832893_553633_第一百一十七章_棋盘的那头.txt', 'novel/将夜/1783491832893_553633_第一百一十七章_棋盘的那头.txt', 3198, 1, 1, 941, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10223, 8, '第一百一十八章 贪', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491832963_20865_第一百一十八章_贪.txt', 'novel/将夜/1783491832963_20865_第一百一十八章_贪.txt', 4197, 1, 1, 942, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10224, 8, '第一百一十九章 嗔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833030_190320_第一百一十九章_嗔.txt', 'novel/将夜/1783491833030_190320_第一百一十九章_嗔.txt', 5120, 1, 1, 943, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10225, 8, '第一百二十章 痴', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833067_827821_第一百二十章_痴.txt', 'novel/将夜/1783491833067_827821_第一百二十章_痴.txt', 2063, 1, 1, 944, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10226, 8, '第一百二十一章 燎原', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833081_8346_第一百二十一章_燎原.txt', 'novel/将夜/1783491833081_8346_第一百二十一章_燎原.txt', 3252, 1, 1, 945, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10227, 8, '第一百二十二章 敲骨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833149_346970_第一百二十二章_敲骨.txt', 'novel/将夜/1783491833149_346970_第一百二十二章_敲骨.txt', 3134, 1, 1, 946, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10228, 8, '第一百二十三章 士不可以不弘毅', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833164_221498_第一百二十三章_士不可以不弘毅.txt', 'novel/将夜/1783491833164_221498_第一百二十三章_士不可以不弘毅.txt', 2082, 1, 1, 947, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10229, 8, '第一百二十四章 反正，都是剑（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833170_440652_第一百二十四章_反正，都是剑（上）.txt', 'novel/将夜/1783491833170_440652_第一百二十四章_反正，都是剑（上）.txt', 3118, 1, 1, 948, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10230, 8, '第一百二十五章 反正，都是剑（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833226_234492_第一百二十五章_反正，都是剑（中）.txt', 'novel/将夜/1783491833226_234492_第一百二十五章_反正，都是剑（中）.txt', 3646, 1, 1, 949, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10231, 8, '第一百二十六章 反正，都是剑（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833240_734745_第一百二十六章_反正，都是剑（下）.txt', 'novel/将夜/1783491833240_734745_第一百二十六章_反正，都是剑（下）.txt', 3178, 1, 1, 950, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10232, 8, '第一百二十七章 齐至', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833245_500100_第一百二十七章_齐至.txt', 'novel/将夜/1783491833245_500100_第一百二十七章_齐至.txt', 3063, 1, 1, 951, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10233, 8, '第一百二十八章 并肩', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833304_145931_第一百二十八章_并肩.txt', 'novel/将夜/1783491833304_145931_第一百二十八章_并肩.txt', 3015, 1, 1, 952, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10234, 8, '第一百二十九章 携手', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833313_359740_第一百二十九章_携手.txt', 'novel/将夜/1783491833313_359740_第一百二十九章_携手.txt', 4035, 1, 1, 953, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10235, 8, '第一百三十章 总有花开时', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833327_939253_第一百三十章_总有花开时.txt', 'novel/将夜/1783491833327_939253_第一百三十章_总有花开时.txt', 3140, 1, 1, 954, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10236, 8, '第一百三十一章 满载而回', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833379_81850_第一百三十一章_满载而回.txt', 'novel/将夜/1783491833379_81850_第一百三十一章_满载而回.txt', 2110, 1, 1, 955, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10237, 8, '第一百三十二章 何时', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833395_52793_第一百三十二章_何时.txt', 'novel/将夜/1783491833395_52793_第一百三十二章_何时.txt', 3112, 1, 1, 956, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10238, 8, '第一百三十三章 何人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833427_426548_第一百三十三章_何人.txt', 'novel/将夜/1783491833427_426548_第一百三十三章_何人.txt', 3085, 1, 1, 957, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10239, 8, '第一百三十四章 影子与钟声', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833449_497316_第一百三十四章_影子与钟声.txt', 'novel/将夜/1783491833449_497316_第一百三十四章_影子与钟声.txt', 3169, 1, 1, 958, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10240, 8, '第一百三十五章 天要劈你', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833473_819375_第一百三十五章_天要劈你.txt', 'novel/将夜/1783491833473_819375_第一百三十五章_天要劈你.txt', 3113, 1, 1, 959, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10241, 8, '第一百三十六章 劈你是因为想你，所以很响', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833497_371295_第一百三十六章_劈你是因为想你，所以很响.txt', 'novel/将夜/1783491833497_371295_第一百三十六章_劈你是因为想你，所以很响.txt', 3064, 1, 1, 960, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10242, 8, '第一百三十七章 看破天，佛掩面', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833518_554866_第一百三十七章_看破天，佛掩面.txt', 'novel/将夜/1783491833518_554866_第一百三十七章_看破天，佛掩面.txt', 3067, 1, 1, 961, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10243, 8, '第一百三十八章 开黑伞，相离难', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833578_774214_第一百三十八章_开黑伞，相离难.txt', 'novel/将夜/1783491833578_774214_第一百三十八章_开黑伞，相离难.txt', 3143, 1, 1, 962, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10244, 8, '第一百三十九章 中毒', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833594_867881_第一百三十九章_中毒.txt', 'novel/将夜/1783491833594_867881_第一百三十九章_中毒.txt', 3106, 1, 1, 963, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10245, 8, '第一百四十章 杀佛与陈年老坛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833603_528795_第一百四十章_杀佛与陈年老坛.txt', 'novel/将夜/1783491833603_528795_第一百四十章_杀佛与陈年老坛.txt', 3059, 1, 1, 964, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10246, 8, '第一百四十一章 乌鸦落在猪背上', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833666_35382_第一百四十一章_乌鸦落在猪背上.txt', 'novel/将夜/1783491833666_35382_第一百四十一章_乌鸦落在猪背上.txt', 3134, 1, 1, 965, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10247, 8, '第一百四十二章 见便是杀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833681_4738_第一百四十二章_见便是杀.txt', 'novel/将夜/1783491833681_4738_第一百四十二章_见便是杀.txt', 3617, 1, 1, 966, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10248, 8, '第一百四十三章 横刀前行', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833700_370498_第一百四十三章_横刀前行.txt', 'novel/将夜/1783491833700_370498_第一百四十三章_横刀前行.txt', 2010, 1, 1, 967, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10249, 8, '第一百四十四章 天人合一谁能敌', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833776_744586_第一百四十四章_天人合一谁能敌.txt', 'novel/将夜/1783491833776_744586_第一百四十四章_天人合一谁能敌.txt', 4093, 1, 1, 968, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10250, 8, '第一百四十五章 河底的魔与鬼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833785_475911_第一百四十五章_河底的魔与鬼.txt', 'novel/将夜/1783491833785_475911_第一百四十五章_河底的魔与鬼.txt', 3210, 1, 1, 969, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10251, 8, '第一百四十六章 那菩萨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833791_942559_第一百四十六章_那菩萨.txt', 'novel/将夜/1783491833791_942559_第一百四十六章_那菩萨.txt', 3148, 1, 1, 970, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10252, 8, '第一百四十七章 这次我来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833845_801376_第一百四十七章_这次我来.txt', 'novel/将夜/1783491833845_801376_第一百四十七章_这次我来.txt', 3248, 1, 1, 971, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10253, 8, '第一百四十八章 杀菩萨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833874_595850_第一百四十八章_杀菩萨.txt', 'novel/将夜/1783491833874_595850_第一百四十八章_杀菩萨.txt', 3210, 1, 1, 972, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10254, 8, '第一百四十九章 在佛的世界里狂奔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833877_285316_第一百四十九章_在佛的世界里狂奔.txt', 'novel/将夜/1783491833877_285316_第一百四十九章_在佛的世界里狂奔.txt', 3033, 1, 1, 973, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10255, 8, '第一百五十章 见佛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833911_229203_第一百五十章_见佛.txt', 'novel/将夜/1783491833911_229203_第一百五十章_见佛.txt', 2239, 1, 1, 974, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10256, 8, '第一百五十一章 修佛（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833955_367646_第一百五十一章_修佛（上）.txt', 'novel/将夜/1783491833955_367646_第一百五十一章_修佛（上）.txt', 3058, 1, 1, 975, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10257, 8, '第一百五十二章 修佛（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833975_88020_第一百五十二章_修佛（中）.txt', 'novel/将夜/1783491833975_88020_第一百五十二章_修佛（中）.txt', 3124, 1, 1, 976, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10258, 8, '第一百五十三章 修佛（再中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491833991_964801_第一百五十三章_修佛（再中）.txt', 'novel/将夜/1783491833991_964801_第一百五十三章_修佛（再中）.txt', 3173, 1, 1, 977, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10259, 8, '第一百五十四章 修佛（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834040_849247_第一百五十四章_修佛（下）.txt', 'novel/将夜/1783491834040_849247_第一百五十四章_修佛（下）.txt', 3084, 1, 1, 978, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10260, 8, '第一百五十五章 慈航的船，无理的佛', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834063_734216_第一百五十五章_慈航的船，无理的佛.txt', 'novel/将夜/1783491834063_734216_第一百五十五章_慈航的船，无理的佛.txt', 3173, 1, 1, 979, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10261, 8, '第一百五十六章 人间春雷，佛国拈花', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834081_433616_第一百五十六章_人间春雷，佛国拈花.txt', 'novel/将夜/1783491834081_433616_第一百五十六章_人间春雷，佛国拈花.txt', 3290, 1, 1, 980, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10262, 8, '第一百五十七章 摘星', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834122_956533_第一百五十七章_摘星.txt', 'novel/将夜/1783491834122_956533_第一百五十七章_摘星.txt', 3157, 1, 1, 981, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10263, 8, '第一百五十八章 人归来，棋盘归去', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834137_492695_第一百五十八章_人归来，棋盘归去.txt', 'novel/将夜/1783491834137_492695_第一百五十八章_人归来，棋盘归去.txt', 3282, 1, 1, 982, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10264, 8, '第一百五十九章 崭新的一笔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834145_164084_第一百五十九章_崭新的一笔.txt', 'novel/将夜/1783491834145_164084_第一百五十九章_崭新的一笔.txt', 3238, 1, 1, 983, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10265, 8, '第一百六十章 喝了这杯茶，再来问问啥', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834215_457267_第一百六十章_喝了这杯茶，再来问问啥.txt', 'novel/将夜/1783491834215_457267_第一百六十章_喝了这杯茶，再来问问啥.txt', 3039, 1, 1, 984, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10266, 8, '第一百六十一章 亲爱的，你怎么不明白呢？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834223_796187_第一百六十一章_亲爱的，你怎么不明白呢？.txt', 'novel/将夜/1783491834223_796187_第一百六十一章_亲爱的，你怎么不明白呢？.txt', 3256, 1, 1, 985, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10267, 8, '第一百六十二章 春风化雨，慈航普渡', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834252_7732_第一百六十二章_春风化雨，慈航普渡.txt', 'novel/将夜/1783491834252_7732_第一百六十二章_春风化雨，慈航普渡.txt', 4115, 1, 1, 986, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10268, 8, '第一百六十三章 我不想你走', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834288_700179_第一百六十三章_我不想你走.txt', 'novel/将夜/1783491834288_700179_第一百六十三章_我不想你走.txt', 2155, 1, 1, 987, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10269, 8, '第一百六十四章 彼岸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834326_376414_第一百六十四章_彼岸.txt', 'novel/将夜/1783491834326_376414_第一百六十四章_彼岸.txt', 3033, 1, 1, 988, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10270, 8, '第一章 昊天留给人间的礼物（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834332_723188_第一章_昊天留给人间的礼物（上）.txt', 'novel/将夜/1783491834332_723188_第一章_昊天留给人间的礼物（上）.txt', 2071, 1, 1, 989, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10271, 8, '第二章 昊天留给人间的礼物（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834372_911944_第二章_昊天留给人间的礼物（下）.txt', 'novel/将夜/1783491834372_911944_第二章_昊天留给人间的礼物（下）.txt', 2209, 1, 1, 990, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10272, 8, '第三章 一个人掀幕', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834405_795889_第三章_一个人掀幕.txt', 'novel/将夜/1783491834405_795889_第三章_一个人掀幕.txt', 2162, 1, 1, 991, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10273, 8, '第四章 青衣少年', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834436_837502_第四章_青衣少年.txt', 'novel/将夜/1783491834436_837502_第四章_青衣少年.txt', 2253, 1, 1, 992, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10274, 8, '第五章 看与不看', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834461_804852_第五章_看与不看.txt', 'novel/将夜/1783491834461_804852_第五章_看与不看.txt', 2177, 1, 1, 993, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10275, 8, '第六章 第一剑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834483_985906_第六章_第一剑.txt', 'novel/将夜/1783491834483_985906_第六章_第一剑.txt', 2139, 1, 1, 994, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10276, 8, '第七章 最后一剑', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834517_677104_第七章_最后一剑.txt', 'novel/将夜/1783491834517_677104_第七章_最后一剑.txt', 3056, 1, 1, 995, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10277, 8, '第八章 一人死', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834537_305137_第八章_一人死.txt', 'novel/将夜/1783491834537_305137_第八章_一人死.txt', 2167, 1, 1, 996, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10278, 8, '第九章 一声叹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834564_194202_第九章_一声叹.txt', 'novel/将夜/1783491834564_194202_第九章_一声叹.txt', 2120, 1, 1, 997, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10279, 8, '第十章 声声叹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834588_452657_第十章_声声叹.txt', 'novel/将夜/1783491834588_452657_第十章_声声叹.txt', 2088, 1, 1, 998, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10280, 8, '第十一章 何必说抱歉', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834604_343755_第十一章_何必说抱歉.txt', 'novel/将夜/1783491834604_343755_第十一章_何必说抱歉.txt', 2101, 1, 1, 999, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10281, 8, '第十二章 光的琉璃，黑的疆域，谁在看着你？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834633_26573_第十二章_光的琉璃，黑的疆域，谁在看着你？.txt', 'novel/将夜/1783491834633_26573_第十二章_光的琉璃，黑的疆域，谁在看着你？.txt', 2196, 1, 1, 1000, '2026-07-08 14:23:54', '2026-07-08 14:23:54');
INSERT INTO `chapters` VALUES (10282, 8, '第十三章 革命未能成功', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834927_892434_第十三章_革命未能成功.txt', 'novel/将夜/1783491834927_892434_第十三章_革命未能成功.txt', 2054, 1, 1, 1001, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10283, 8, '第十四章 照看（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834927_432729_第十四章_照看（上）.txt', 'novel/将夜/1783491834927_432729_第十四章_照看（上）.txt', 2028, 1, 1, 1002, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10284, 8, '第十五章 照看（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834927_612123_第十五章_照看（下）.txt', 'novel/将夜/1783491834927_612123_第十五章_照看（下）.txt', 2053, 1, 1, 1003, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10285, 8, '第十六章 杀贤人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834928_573844_第十六章_杀贤人.txt', 'novel/将夜/1783491834928_573844_第十六章_杀贤人.txt', 2201, 1, 1, 1004, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10286, 8, '第十七章 人皆有不忍人之心', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834928_872228_第十七章_人皆有不忍人之心.txt', 'novel/将夜/1783491834928_872228_第十七章_人皆有不忍人之心.txt', 2083, 1, 1, 1005, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10287, 8, '第十八章 秋风秋雨杀闲人（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491834999_737511_第十八章_秋风秋雨杀闲人（上）.txt', 'novel/将夜/1783491834999_737511_第十八章_秋风秋雨杀闲人（上）.txt', 3252, 1, 1, 1006, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10288, 8, '第十九章 秋风秋雨杀闲人（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835013_504111_第十九章_秋风秋雨杀闲人（中）.txt', 'novel/将夜/1783491835013_504111_第十九章_秋风秋雨杀闲人（中）.txt', 2114, 1, 1, 1007, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10289, 8, '第二十章 秋风秋雨杀闲人（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835059_453173_第二十章_秋风秋雨杀闲人（下）.txt', 'novel/将夜/1783491835059_453173_第二十章_秋风秋雨杀闲人（下）.txt', 3138, 1, 1, 1008, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10290, 8, '第二十一章 传话者', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835083_876860_第二十一章_传话者.txt', 'novel/将夜/1783491835083_876860_第二十一章_传话者.txt', 2055, 1, 1, 1009, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10291, 8, '第二十二章 策反（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835096_837478_第二十二章_策反（上）.txt', 'novel/将夜/1783491835096_837478_第二十二章_策反（上）.txt', 2121, 1, 1, 1010, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10292, 8, '第二十三章 策反（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835141_918316_第二十三章_策反（下）.txt', 'novel/将夜/1783491835141_918316_第二十三章_策反（下）.txt', 2067, 1, 1, 1011, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10293, 8, '第二十四章 当逍遥游', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835180_904331_第二十四章_当逍遥游.txt', 'novel/将夜/1783491835180_904331_第二十四章_当逍遥游.txt', 2018, 1, 1, 1012, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10294, 8, '第二十五章 谁在拼命以求，谁在当垆卖酒', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835194_140242_第二十五章_谁在拼命以求，谁在当垆卖酒.txt', 'novel/将夜/1783491835194_140242_第二十五章_谁在拼命以求，谁在当垆卖酒.txt', 2320, 1, 1, 1013, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10295, 8, '第二十六章 修楼，看秋风', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835219_931116_第二十六章_修楼，看秋风.txt', 'novel/将夜/1783491835219_931116_第二十六章_修楼，看秋风.txt', 2196, 1, 1, 1014, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10296, 8, '第二十七章 开赌，摆人头（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835259_997176_第二十七章_开赌，摆人头（上）.txt', 'novel/将夜/1783491835259_997176_第二十七章_开赌，摆人头（上）.txt', 2194, 1, 1, 1015, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10297, 8, '第二十八章 开赌，摆人头（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835263_2443_第二十八章_开赌，摆人头（下）.txt', 'novel/将夜/1783491835263_2443_第二十八章_开赌，摆人头（下）.txt', 3524, 1, 1, 1016, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10298, 8, '第二十九章 和这个世界谈话的方式（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835302_353674_第二十九章_和这个世界谈话的方式（上）.txt', 'novel/将夜/1783491835302_353674_第二十九章_和这个世界谈话的方式（上）.txt', 2892, 1, 1, 1017, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10299, 8, '第三十章 和这个世界谈话的方式（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835361_647276_第三十章_和这个世界谈话的方式（中）.txt', 'novel/将夜/1783491835361_647276_第三十章_和这个世界谈话的方式（中）.txt', 5439, 1, 1, 1018, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10300, 8, '第三十一章 和这个世界谈话的方式（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835374_609742_第三十一章_和这个世界谈话的方式（下）.txt', 'novel/将夜/1783491835374_609742_第三十一章_和这个世界谈话的方式（下）.txt', 3208, 1, 1, 1019, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10301, 8, '第三十二章 书院的幽灵', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835433_677802_第三十二章_书院的幽灵.txt', 'novel/将夜/1783491835433_677802_第三十二章_书院的幽灵.txt', 3079, 1, 1, 1020, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10302, 8, '第三十三章 书院的当然', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835450_239316_第三十三章_书院的当然.txt', 'novel/将夜/1783491835450_239316_第三十三章_书院的当然.txt', 4026, 1, 1, 1021, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10303, 8, '第三十四章 上帝死了，那么昊天呢？', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835468_605683_第三十四章_上帝死了，那么昊天呢？.txt', 'novel/将夜/1783491835468_605683_第三十四章_上帝死了，那么昊天呢？.txt', 3757, 1, 1, 1022, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10304, 8, '第三十五章 他和她的谈话（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835498_48333_第三十五章_他和她的谈话（上）.txt', 'novel/将夜/1783491835498_48333_第三十五章_他和她的谈话（上）.txt', 4128, 1, 1, 1023, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10305, 8, '第三十六章 他和她的谈话（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835529_246924_第三十六章_他和她的谈话（下）.txt', 'novel/将夜/1783491835529_246924_第三十六章_他和她的谈话（下）.txt', 2045, 1, 1, 1024, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10306, 8, '第三十七章 最后一句话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835544_783954_第三十七章_最后一句话.txt', 'novel/将夜/1783491835544_783954_第三十七章_最后一句话.txt', 2122, 1, 1, 1025, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10307, 8, '第三十八章 然后，没有', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835591_901670_第三十八章_然后，没有.txt', 'novel/将夜/1783491835591_901670_第三十八章_然后，没有.txt', 2132, 1, 1, 1026, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10308, 8, '第三十九章 她的信仰', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835609_901317_第三十九章_她的信仰.txt', 'novel/将夜/1783491835609_901317_第三十九章_她的信仰.txt', 3467, 1, 1, 1027, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10309, 8, '第四十章 熊孩子，光明者，普通人（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835668_581745_第四十章_熊孩子，光明者，普通人（上）.txt', 'novel/将夜/1783491835668_581745_第四十章_熊孩子，光明者，普通人（上）.txt', 3018, 1, 1, 1028, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10310, 8, '第四十一章 熊孩子，光明者，普通人（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835683_822901_第四十一章_熊孩子，光明者，普通人（下）.txt', 'novel/将夜/1783491835683_822901_第四十一章_熊孩子，光明者，普通人（下）.txt', 2629, 1, 1, 1029, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10311, 8, '第四十二章 希望在人间（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835686_21886_第四十二章_希望在人间（上）.txt', 'novel/将夜/1783491835686_21886_第四十二章_希望在人间（上）.txt', 2613, 1, 1, 1030, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10312, 8, '第四十三章 希望在人间（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835742_155460_第四十三章_希望在人间（下）.txt', 'novel/将夜/1783491835742_155460_第四十三章_希望在人间（下）.txt', 2201, 1, 1, 1031, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10313, 8, '第四十四章 那年冬天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835756_888104_第四十四章_那年冬天.txt', 'novel/将夜/1783491835756_888104_第四十四章_那年冬天.txt', 3161, 1, 1, 1032, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10314, 8, '第四十五章 风在吹', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835768_996904_第四十五章_风在吹.txt', 'novel/将夜/1783491835768_996904_第四十五章_风在吹.txt', 2070, 1, 1, 1033, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10315, 8, '第四十六章 血凤鸣桃山（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835829_454193_第四十六章_血凤鸣桃山（上）.txt', 'novel/将夜/1783491835829_454193_第四十六章_血凤鸣桃山（上）.txt', 3093, 1, 1, 1034, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10316, 8, '第四十七章 血凤鸣桃山（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835845_767306_第四十七章_血凤鸣桃山（中）.txt', 'novel/将夜/1783491835845_767306_第四十七章_血凤鸣桃山（中）.txt', 3389, 1, 1, 1035, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10317, 8, '第四十八章 血凤鸣桃山（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835853_279915_第四十八章_血凤鸣桃山（下）.txt', 'novel/将夜/1783491835853_279915_第四十八章_血凤鸣桃山（下）.txt', 4215, 1, 1, 1036, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10318, 8, '第四十九章 一道白烟', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835937_394457_第四十九章_一道白烟.txt', 'novel/将夜/1783491835937_394457_第四十九章_一道白烟.txt', 5398, 1, 1, 1037, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10319, 8, '第五十章 天空与大地之间，是唐小棠', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835945_555160_第五十章_天空与大地之间，是唐小棠.txt', 'novel/将夜/1783491835945_555160_第五十章_天空与大地之间，是唐小棠.txt', 5138, 1, 1, 1038, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10320, 8, '第五十一章 他不是一个人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491835946_313450_第五十一章_他不是一个人.txt', 'novel/将夜/1783491835946_313450_第五十一章_他不是一个人.txt', 5034, 1, 1, 1039, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10321, 8, '第五十二章 真实地活着', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836024_444058_第五十二章_真实地活着.txt', 'novel/将夜/1783491836024_444058_第五十二章_真实地活着.txt', 4032, 1, 1, 1040, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10322, 8, '第五十三章 我要看见太阳', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836044_247225_第五十三章_我要看见太阳.txt', 'novel/将夜/1783491836044_247225_第五十三章_我要看见太阳.txt', 2123, 1, 1, 1041, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10323, 8, '第五十四章 漫天黄沙里的告别', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836053_305556_第五十四章_漫天黄沙里的告别.txt', 'novel/将夜/1783491836053_305556_第五十四章_漫天黄沙里的告别.txt', 6422, 1, 1, 1042, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10324, 8, '第五十五章 熊熊圣火，焚我残躯', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836107_406789_第五十五章_熊熊圣火，焚我残躯.txt', 'novel/将夜/1783491836107_406789_第五十五章_熊熊圣火，焚我残躯.txt', 5247, 1, 1, 1043, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10325, 8, '第五十六章 圣贤从来不寂寞', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836133_780824_第五十六章_圣贤从来不寂寞.txt', 'novel/将夜/1783491836133_780824_第五十六章_圣贤从来不寂寞.txt', 4058, 1, 1, 1044, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10326, 8, '第五十七章 只恨前路有一人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836140_378818_第五十七章_只恨前路有一人.txt', 'novel/将夜/1783491836140_378818_第五十七章_只恨前路有一人.txt', 5047, 1, 1, 1045, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10327, 8, '第五十八章 望天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836173_392752_第五十八章_望天.txt', 'novel/将夜/1783491836173_392752_第五十八章_望天.txt', 4210, 1, 1, 1046, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10328, 8, '第五十九章 深渊底，潭水畔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836218_665485_第五十九章_深渊底，潭水畔.txt', 'novel/将夜/1783491836218_665485_第五十九章_深渊底，潭水畔.txt', 6101, 1, 1, 1047, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10329, 8, '第六十章 岂曰无衣，与子同袍', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836236_118430_第六十章_岂曰无衣，与子同袍.txt', 'novel/将夜/1783491836236_118430_第六十章_岂曰无衣，与子同袍.txt', 4086, 1, 1, 1048, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10330, 8, '第六十一章 墙角那株花树', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836261_256338_第六十一章_墙角那株花树.txt', 'novel/将夜/1783491836261_256338_第六十一章_墙角那株花树.txt', 4091, 1, 1, 1049, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10331, 8, '第六十二章 镇上那间肉铺', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836309_82441_第六十二章_镇上那间肉铺.txt', 'novel/将夜/1783491836309_82441_第六十二章_镇上那间肉铺.txt', 5079, 1, 1, 1050, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10332, 8, '第六十三章 箭指人间', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836343_507618_第六十三章_箭指人间.txt', 'novel/将夜/1783491836343_507618_第六十三章_箭指人间.txt', 4081, 1, 1, 1051, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10333, 8, '第六十四章 壮阔', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836370_813733_第六十四章_壮阔.txt', 'novel/将夜/1783491836370_813733_第六十四章_壮阔.txt', 10119, 1, 1, 1052, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10334, 8, '第六十五章 无数双手', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836462_589305_第六十五章_无数双手.txt', 'novel/将夜/1783491836462_589305_第六十五章_无数双手.txt', 5147, 1, 1, 1053, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10335, 8, '第六十六章 被追寻着的她', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836464_24820_第六十六章_被追寻着的她.txt', 'novel/将夜/1783491836464_24820_第六十六章_被追寻着的她.txt', 4224, 1, 1, 1054, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10336, 8, '第六十七章 师徒的手段，身后是长安', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836465_168605_第六十七章_师徒的手段，身后是长安.txt', 'novel/将夜/1783491836465_168605_第六十七章_师徒的手段，身后是长安.txt', 4077, 1, 1, 1055, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10337, 8, '第六十八章 不知胜之败之开心', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836541_294336_第六十八章_不知胜之败之开心.txt', 'novel/将夜/1783491836541_294336_第六十八章_不知胜之败之开心.txt', 3011, 1, 1, 1056, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10338, 8, '第六十九章 刀锋渴着血，我想着马', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836551_642451_第六十九章_刀锋渴着血，我想着马.txt', 'novel/将夜/1783491836551_642451_第六十九章_刀锋渴着血，我想着马.txt', 3143, 1, 1, 1057, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10339, 8, '第七十章 天地之间有野马', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836555_226166_第七十章_天地之间有野马.txt', 'novel/将夜/1783491836555_226166_第七十章_天地之间有野马.txt', 10437, 1, 1, 1058, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10340, 8, '第七十一章 残阳如血，深海如墨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836630_689869_第七十一章_残阳如血，深海如墨.txt', 'novel/将夜/1783491836630_689869_第七十一章_残阳如血，深海如墨.txt', 3129, 1, 1, 1059, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10341, 8, '第七十二章 这里的黎明静悄悄', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836633_623669_第七十二章_这里的黎明静悄悄.txt', 'novel/将夜/1783491836633_623669_第七十二章_这里的黎明静悄悄.txt', 5071, 1, 1, 1060, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10342, 8, '第七十三章 晨光与风，野花与草，还有箭', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836635_543579_第七十三章_晨光与风，野花与草，还有箭.txt', 'novel/将夜/1783491836635_543579_第七十三章_晨光与风，野花与草，还有箭.txt', 4389, 1, 1, 1061, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10343, 8, '第七十四章 箭，以及归来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836698_268484_第七十四章_箭，以及归来.txt', 'novel/将夜/1783491836698_268484_第七十四章_箭，以及归来.txt', 5466, 1, 1, 1062, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10344, 8, '第七十五章 重回渭城当年道', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836708_291432_第七十五章_重回渭城当年道.txt', 'novel/将夜/1783491836708_291432_第七十五章_重回渭城当年道.txt', 3354, 1, 1, 1063, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10345, 8, '第七十六章 她送出去的，我拿回来', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836739_373651_第七十六章_她送出去的，我拿回来.txt', 'novel/将夜/1783491836739_373651_第七十六章_她送出去的，我拿回来.txt', 5417, 1, 1, 1064, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10346, 8, '第七十七章 国师的阵', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836774_950725_第七十七章_国师的阵.txt', 'novel/将夜/1783491836774_950725_第七十七章_国师的阵.txt', 3214, 1, 1, 1065, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10347, 8, '第七十八章 溪边的人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836788_558503_第七十八章_溪边的人.txt', 'novel/将夜/1783491836788_558503_第七十八章_溪边的人.txt', 4199, 1, 1, 1066, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10348, 8, '第七十九章 东一刀，西一刀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836808_995849_第七十九章_东一刀，西一刀.txt', 'novel/将夜/1783491836808_995849_第七十九章_东一刀，西一刀.txt', 3331, 1, 1, 1067, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10349, 8, '第八十章 书院的力量，金帐的灭亡', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836859_986039_第八十章_书院的力量，金帐的灭亡.txt', 'novel/将夜/1783491836859_986039_第八十章_书院的力量，金帐的灭亡.txt', 5073, 1, 1, 1068, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10350, 8, '第八十一章 这是我应该做的事情', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836898_51913_第八十一章_这是我应该做的事情.txt', 'novel/将夜/1783491836898_51913_第八十一章_这是我应该做的事情.txt', 4104, 1, 1, 1069, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10351, 8, '第八十二章 符与树与桥及上面系着的人', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836926_927739_第八十二章_符与树与桥及上面系着的人.txt', 'novel/将夜/1783491836926_927739_第八十二章_符与树与桥及上面系着的人.txt', 3648, 1, 1, 1070, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10352, 8, '第八十三章 又见青峡', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836941_401214_第八十三章_又见青峡.txt', 'novel/将夜/1783491836941_401214_第八十三章_又见青峡.txt', 4018, 1, 1, 1071, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10353, 8, '第八十四章 下阳州（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836963_953807_第八十四章_下阳州（上）.txt', 'novel/将夜/1783491836963_953807_第八十四章_下阳州（上）.txt', 3949, 1, 1, 1072, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10354, 8, '第八十五章 下阳州（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491836997_278263_第八十五章_下阳州（下）.txt', 'novel/将夜/1783491836997_278263_第八十五章_下阳州（下）.txt', 4064, 1, 1, 1073, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10355, 8, '第八十六章 一点浩然气', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837023_5453_第八十六章_一点浩然气.txt', 'novel/将夜/1783491837023_5453_第八十六章_一点浩然气.txt', 4289, 1, 1, 1074, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10356, 8, '第八十七章 千里快哉风', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837047_143854_第八十七章_千里快哉风.txt', 'novel/将夜/1783491837047_143854_第八十七章_千里快哉风.txt', 3123, 1, 1, 1075, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10357, 8, '第八十八章 过大泽，见大河', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837060_64709_第八十八章_过大泽，见大河.txt', 'novel/将夜/1783491837060_64709_第八十八章_过大泽，见大河.txt', 3091, 1, 1, 1076, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10358, 8, '第八十九章 小镇、肉铺和刀', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837109_336380_第八十九章_小镇、肉铺和刀.txt', 'novel/将夜/1783491837109_336380_第八十九章_小镇、肉铺和刀.txt', 3202, 1, 1, 1077, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10359, 8, '第九十章 灭佛（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837126_837886_第九十章_灭佛（上）.txt', 'novel/将夜/1783491837126_837886_第九十章_灭佛（上）.txt', 3006, 1, 1, 1078, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10360, 8, '第九十一章 灭佛（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837145_485153_第九十一章_灭佛（中）.txt', 'novel/将夜/1783491837145_485153_第九十一章_灭佛（中）.txt', 2087, 1, 1, 1079, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10361, 8, '第九十二章 灭佛（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837189_73525_第九十二章_灭佛（下）.txt', 'novel/将夜/1783491837189_73525_第九十二章_灭佛（下）.txt', 2943, 1, 1, 1080, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10362, 8, '第九十三章 胸口碎大石', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837228_784253_第九十三章_胸口碎大石.txt', 'novel/将夜/1783491837228_784253_第九十三章_胸口碎大石.txt', 2126, 1, 1, 1081, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10363, 8, '第九十四章 石像与鸡汤', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837268_314777_第九十四章_石像与鸡汤.txt', 'novel/将夜/1783491837268_314777_第九十四章_石像与鸡汤.txt', 3283, 1, 1, 1082, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10364, 8, '第九十五章 人算不如天算', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837291_74129_第九十五章_人算不如天算.txt', 'novel/将夜/1783491837291_74129_第九十五章_人算不如天算.txt', 3034, 1, 1, 1083, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10365, 8, '第九十六章 雨中小镇', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837332_451011_第九十六章_雨中小镇.txt', 'novel/将夜/1783491837332_451011_第九十六章_雨中小镇.txt', 3103, 1, 1, 1084, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10366, 8, '第九十七章 河的两岸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837344_157312_第九十七章_河的两岸.txt', 'novel/将夜/1783491837344_157312_第九十七章_河的两岸.txt', 3117, 1, 1, 1085, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10367, 8, '第九十八章 两岸', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837376_29828_第九十八章_两岸.txt', 'novel/将夜/1783491837376_29828_第九十八章_两岸.txt', 3779, 1, 1, 1086, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10368, 8, '第九十九章 盛宴（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837424_170900_第九十九章_盛宴（上）.txt', 'novel/将夜/1783491837424_170900_第九十九章_盛宴（上）.txt', 2054, 1, 1, 1087, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10369, 8, '第一百章 盛宴（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837426_591606_第一百章_盛宴（中）.txt', 'novel/将夜/1783491837426_591606_第一百章_盛宴（中）.txt', 2556, 1, 1, 1088, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10370, 8, '第一百零一章 盛宴（再中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837461_290620_第一百零一章_盛宴（再中）.txt', 'novel/将夜/1783491837461_290620_第一百零一章_盛宴（再中）.txt', 3120, 1, 1, 1089, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10371, 8, '第一百零二章 盛宴（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837503_50945_第一百零二章_盛宴（下）.txt', 'novel/将夜/1783491837503_50945_第一百零二章_盛宴（下）.txt', 6215, 1, 1, 1090, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10372, 8, '第一百零三章 一路向北', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837520_948742_第一百零三章_一路向北.txt', 'novel/将夜/1783491837520_948742_第一百零三章_一路向北.txt', 3140, 1, 1, 1091, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10373, 8, '第一百零四章 一心安处', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837539_613511_第一百零四章_一心安处.txt', 'novel/将夜/1783491837539_613511_第一百零四章_一心安处.txt', 3164, 1, 1, 1092, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10374, 8, '第一百零五章 一夜，有话', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837590_140462_第一百零五章_一夜，有话.txt', 'novel/将夜/1783491837590_140462_第一百零五章_一夜，有话.txt', 3118, 1, 1, 1093, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10375, 8, '第一百零六章 在潭边（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837623_294043_第一百零六章_在潭边（上）.txt', 'novel/将夜/1783491837623_294043_第一百零六章_在潭边（上）.txt', 3106, 1, 1, 1094, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10376, 8, '第一百零七章 在潭边（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837634_678108_第一百零七章_在潭边（下）.txt', 'novel/将夜/1783491837634_678108_第一百零七章_在潭边（下）.txt', 2294, 1, 1, 1095, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10377, 8, '第一百零八章 敢教日月换新天', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837671_515005_第一百零八章_敢教日月换新天.txt', 'novel/将夜/1783491837671_515005_第一百零八章_敢教日月换新天.txt', 2160, 1, 1, 1096, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10378, 8, '第一百零九章 你看', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837701_127905_第一百零九章_你看.txt', 'novel/将夜/1783491837701_127905_第一百零九章_你看.txt', 3491, 1, 1, 1097, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10379, 8, '第一百一十章 一山齐天，一棍齐眉', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837710_339546_第一百一十章_一山齐天，一棍齐眉.txt', 'novel/将夜/1783491837710_339546_第一百一十章_一山齐天，一棍齐眉.txt', 3108, 1, 1, 1098, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10380, 8, '第一百一十一章 红了眼', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837741_518628_第一百一十一章_红了眼.txt', 'novel/将夜/1783491837741_518628_第一百一十一章_红了眼.txt', 3137, 1, 1, 1099, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10381, 8, '第一百一十二章 来来去去', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837778_723637_第一百一十二章_来来去去.txt', 'novel/将夜/1783491837778_723637_第一百一十二章_来来去去.txt', 3104, 1, 1, 1100, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10382, 8, '第一百一十三章 都怪你', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837823_628027_第一百一十三章_都怪你.txt', 'novel/将夜/1783491837823_628027_第一百一十三章_都怪你.txt', 3215, 1, 1, 1101, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10383, 8, '第一百一十四章 天生一对（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837830_75049_第一百一十四章_天生一对（上）.txt', 'novel/将夜/1783491837830_75049_第一百一十四章_天生一对（上）.txt', 3080, 1, 1, 1102, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10384, 8, '第一百一十五章 天生一对（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837898_766600_第一百一十五章_天生一对（下）.txt', 'novel/将夜/1783491837898_766600_第一百一十五章_天生一对（下）.txt', 3231, 1, 1, 1103, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10385, 8, '第一百一十六章 一碗面', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837909_974564_第一百一十六章_一碗面.txt', 'novel/将夜/1783491837909_974564_第一百一十六章_一碗面.txt', 3183, 1, 1, 1104, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10386, 8, '第一百一十七章 一场雨', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837918_832918_第一百一十七章_一场雨.txt', 'novel/将夜/1783491837918_832918_第一百一十七章_一场雨.txt', 3184, 1, 1, 1105, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10387, 8, '第一百一十八章 一把剑（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837967_70386_第一百一十八章_一把剑（上）.txt', 'novel/将夜/1783491837967_70386_第一百一十八章_一把剑（上）.txt', 2718, 1, 1, 1106, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10388, 8, '第一百一十九章 一把剑（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837982_152594_第一百一十九章_一把剑（下）.txt', 'novel/将夜/1783491837982_152594_第一百一十九章_一把剑（下）.txt', 4419, 1, 1, 1107, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10389, 8, '第一百二十章 明月当空（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491837988_897784_第一百二十章_明月当空（上）.txt', 'novel/将夜/1783491837988_897784_第一百二十章_明月当空（上）.txt', 4290, 1, 1, 1108, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10390, 8, '第一百二十一章 明月当空（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838043_71599_第一百二十一章_明月当空（中）.txt', 'novel/将夜/1783491838043_71599_第一百二十一章_明月当空（中）.txt', 3326, 1, 1, 1109, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10391, 8, '第一百二十二章 明月当空（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838060_93079_第一百二十二章_明月当空（下）.txt', 'novel/将夜/1783491838060_93079_第一百二十二章_明月当空（下）.txt', 2551, 1, 1, 1110, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10392, 8, '第一百二十三章 西陵之夕（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838081_994277_第一百二十三章_西陵之夕（上）.txt', 'novel/将夜/1783491838081_994277_第一百二十三章_西陵之夕（上）.txt', 2132, 1, 1, 1111, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10393, 8, '第一百二十四章 西陵之夕（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838115_505771_第一百二十四章_西陵之夕（下）.txt', 'novel/将夜/1783491838115_505771_第一百二十四章_西陵之夕（下）.txt', 3987, 1, 1, 1112, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10394, 8, '第一百二十五章 开天（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838152_986159_第一百二十五章_开天（上）.txt', 'novel/将夜/1783491838152_986159_第一百二十五章_开天（上）.txt', 2269, 1, 1, 1113, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10395, 8, '第一百二十六章 开天（中）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838165_161460_第一百二十六章_开天（中）.txt', 'novel/将夜/1783491838165_161460_第一百二十六章_开天（中）.txt', 2219, 1, 1, 1114, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10396, 8, '第一百二十七章 开天（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838193_318969_第一百二十七章_开天（下）.txt', 'novel/将夜/1783491838193_318969_第一百二十七章_开天（下）.txt', 3115, 1, 1, 1115, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10397, 8, '第一百二十八章 辟地（上）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838245_55195_第一百二十八章_辟地（上）.txt', 'novel/将夜/1783491838245_55195_第一百二十八章_辟地（上）.txt', 3319, 1, 1, 1116, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10398, 8, '第一百二十九章 辟地（下）', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838256_101127_第一百二十九章_辟地（下）.txt', 'novel/将夜/1783491838256_101127_第一百二十九章_辟地（下）.txt', 3976, 1, 1, 1117, '2026-07-08 14:23:58', '2026-07-08 14:23:58');
INSERT INTO `chapters` VALUES (10399, 8, '第一百三十章 结尾', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/novel/将夜/1783491838265_815922_第一百三十章_结尾.txt', 'novel/将夜/1783491838265_815922_第一百三十章_结尾.txt', 17550, 1, 1, 1118, '2026-07-08 14:23:58', '2026-07-08 14:23:58');

-- ----------------------------
-- Table structure for comments
-- ----------------------------
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(0) UNSIGNED NOT NULL,
  `book_id` int(0) UNSIGNED NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` tinyint(0) NULL DEFAULT NULL,
  `status` tinyint(0) NOT NULL DEFAULT 0 COMMENT '0待审 1通过 2拒绝',
  `audit_admin_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `audit_at` datetime(0) NULL DEFAULT NULL,
  `like_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_book_id`(`book_id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of comments
-- ----------------------------
INSERT INTO `comments` VALUES (1, 13, 4, '这本小说有关游戏的很不错啦', 5, 1, 7, '2026-07-04 11:39:27', 0, '2026-07-04 11:17:15');
INSERT INTO `comments` VALUES (2, 13, 4, '这本小说很不错哦', 5, 1, 7, '2026-07-04 11:39:26', 0, '2026-07-04 11:17:58');
INSERT INTO `comments` VALUES (3, 13, 4, '测试666', 5, 1, 7, '2026-07-04 11:39:25', 0, '2026-07-04 11:36:20');

-- ----------------------------
-- Table structure for download_tasks
-- ----------------------------
DROP TABLE IF EXISTS `download_tasks`;
CREATE TABLE `download_tasks`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(0) UNSIGNED NOT NULL,
  `book_id` int(0) UNSIGNED NOT NULL,
  `chapter_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `status` enum('pending','ready','failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ready',
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_chapter`(`user_id`, `chapter_id`) USING BTREE,
  INDEX `idx_user_book`(`user_id`, `book_id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 521 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '离线下载任务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of download_tasks
-- ----------------------------
INSERT INTO `download_tasks` VALUES (1, 13, 7, 6304, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (2, 13, 7, 6305, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (3, 13, 7, 6306, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (4, 13, 7, 6307, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (5, 13, 7, 6308, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (6, 13, 7, 6309, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (7, 13, 7, 6310, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (8, 13, 7, 6311, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (9, 13, 7, 6312, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (10, 13, 7, 6313, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (11, 13, 7, 6314, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (12, 13, 7, 6315, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (13, 13, 7, 6316, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (14, 13, 7, 6317, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (15, 13, 7, 6318, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (16, 13, 7, 6319, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (17, 13, 7, 6320, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (18, 13, 7, 6321, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (19, 13, 7, 6322, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (20, 13, 7, 6323, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (21, 13, 7, 6324, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (22, 13, 7, 6325, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (23, 13, 7, 6326, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (24, 13, 7, 6327, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (25, 13, 7, 6328, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (26, 13, 7, 6329, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (27, 13, 7, 6330, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (28, 13, 7, 6331, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (29, 13, 7, 6332, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (30, 13, 7, 6333, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (31, 13, 7, 6334, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (32, 13, 7, 6335, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (33, 13, 7, 6336, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (34, 13, 7, 6337, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (35, 13, 7, 6338, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (36, 13, 7, 6339, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (37, 13, 7, 6340, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (38, 13, 7, 6341, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (39, 13, 7, 6342, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (40, 13, 7, 6343, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (41, 13, 7, 6344, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (42, 13, 7, 6345, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (43, 13, 7, 6346, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (44, 13, 7, 6347, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (45, 13, 7, 6348, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (46, 13, 7, 6349, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (47, 13, 7, 6350, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (48, 13, 7, 6351, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (49, 13, 7, 6352, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (50, 13, 7, 6353, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (51, 13, 7, 6354, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (52, 13, 7, 6355, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (53, 13, 7, 6356, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (54, 13, 7, 6357, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (55, 13, 7, 6358, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (56, 13, 7, 6359, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (57, 13, 7, 6360, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (58, 13, 7, 6361, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (59, 13, 7, 6362, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (60, 13, 7, 6363, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (61, 13, 7, 6364, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (62, 13, 7, 6365, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (63, 13, 7, 6366, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (64, 13, 7, 6367, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (65, 13, 7, 6368, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (66, 13, 7, 6369, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (67, 13, 7, 6370, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (68, 13, 7, 6371, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (69, 13, 7, 6372, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (70, 13, 7, 6373, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (71, 13, 7, 6374, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (72, 13, 7, 6375, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (73, 13, 7, 6376, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (74, 13, 7, 6377, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (75, 13, 7, 6378, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (76, 13, 7, 6379, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (77, 13, 7, 6380, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (78, 13, 7, 6381, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (79, 13, 7, 6382, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (80, 13, 7, 6383, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (81, 13, 7, 6384, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (82, 13, 7, 6385, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (83, 13, 7, 6386, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (84, 13, 7, 6387, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (85, 13, 7, 6388, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (86, 13, 7, 6389, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (87, 13, 7, 6390, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (88, 13, 7, 6391, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (89, 13, 7, 6392, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (90, 13, 7, 6393, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (91, 13, 7, 6394, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (92, 13, 7, 6395, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (93, 13, 7, 6396, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (94, 13, 7, 6397, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (95, 13, 7, 6398, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (96, 13, 7, 6399, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (97, 13, 7, 6400, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (98, 13, 7, 6401, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (99, 13, 7, 6402, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (100, 13, 7, 6403, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (101, 13, 7, 6404, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (102, 13, 7, 6405, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (103, 13, 7, 6406, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (104, 13, 7, 6407, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (105, 13, 7, 6408, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (106, 13, 7, 6409, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (107, 13, 7, 6410, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (108, 13, 7, 6411, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (109, 13, 7, 6412, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (110, 13, 7, 6413, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (111, 13, 7, 6414, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (112, 13, 7, 6415, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (113, 13, 7, 6416, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (114, 13, 7, 6417, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (115, 13, 7, 6418, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (116, 13, 7, 6419, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (117, 13, 7, 6420, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (118, 13, 7, 6421, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (119, 13, 7, 6422, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (120, 13, 7, 6423, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (121, 13, 7, 6424, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (122, 13, 7, 6425, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (123, 13, 7, 6426, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (124, 13, 7, 6427, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (125, 13, 7, 6428, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (126, 13, 7, 6429, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (127, 13, 7, 6430, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (128, 13, 7, 6431, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (129, 13, 7, 6432, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (130, 13, 7, 6433, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (131, 13, 7, 6434, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (132, 13, 7, 6435, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (133, 13, 7, 6436, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (134, 13, 7, 6437, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (135, 13, 7, 6438, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (136, 13, 7, 6439, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (137, 13, 7, 6440, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (138, 13, 7, 6441, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (139, 13, 7, 6442, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (140, 13, 7, 6443, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (141, 13, 7, 6444, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (142, 13, 7, 6445, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (143, 13, 7, 6446, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (144, 13, 7, 6447, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (145, 13, 7, 6448, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (146, 13, 7, 6449, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (147, 13, 7, 6450, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (148, 13, 7, 6451, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (149, 13, 7, 6452, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (150, 13, 7, 6453, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (151, 13, 7, 6454, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (152, 13, 7, 6455, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (153, 13, 7, 6456, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (154, 13, 7, 6457, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (155, 13, 7, 6458, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (156, 13, 7, 6459, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (157, 13, 7, 6460, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (158, 13, 7, 6461, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (159, 13, 7, 6462, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (160, 13, 7, 6463, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (161, 13, 7, 6464, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (162, 13, 7, 6465, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (163, 13, 7, 6466, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (164, 13, 7, 6467, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (165, 13, 7, 6468, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (166, 13, 7, 6469, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (167, 13, 7, 6470, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (168, 13, 7, 6471, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (169, 13, 7, 6472, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (170, 13, 7, 6473, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (171, 13, 7, 6474, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (172, 13, 7, 6475, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (173, 13, 7, 6476, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (174, 13, 7, 6477, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (175, 13, 7, 6478, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (176, 13, 7, 6479, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (177, 13, 7, 6480, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (178, 13, 7, 6481, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (179, 13, 7, 6482, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (180, 13, 7, 6483, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (181, 13, 7, 6484, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (182, 13, 7, 6485, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (183, 13, 7, 6486, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (184, 13, 7, 6487, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (185, 13, 7, 6488, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (186, 13, 7, 6489, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (187, 13, 7, 6490, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (188, 13, 7, 6491, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (189, 13, 7, 6492, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (190, 13, 7, 6493, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (191, 13, 7, 6494, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (192, 13, 7, 6495, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (193, 13, 7, 6496, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (194, 13, 7, 6497, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (195, 13, 7, 6498, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (196, 13, 7, 6499, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (197, 13, 7, 6500, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (198, 13, 7, 6501, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (199, 13, 7, 6502, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (200, 13, 7, 6503, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (201, 13, 7, 6504, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (202, 13, 7, 6505, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (203, 13, 7, 6506, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (204, 13, 7, 6507, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (205, 13, 7, 6508, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (206, 13, 7, 6509, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (207, 13, 7, 6510, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (208, 13, 7, 6511, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (209, 13, 7, 6512, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (210, 13, 7, 6513, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (211, 13, 7, 6514, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (212, 13, 7, 6515, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (213, 13, 7, 6516, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (214, 13, 7, 6517, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (215, 13, 7, 6518, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (216, 13, 7, 6519, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (217, 13, 7, 6520, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (218, 13, 7, 6521, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (219, 13, 7, 6522, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (220, 13, 7, 6523, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (221, 13, 7, 6524, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (222, 13, 7, 6525, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (223, 13, 7, 6526, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (224, 13, 7, 6527, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (225, 13, 7, 6528, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (226, 13, 7, 6529, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (227, 13, 7, 6530, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (228, 13, 7, 6531, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (229, 13, 7, 6532, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (230, 13, 7, 6533, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (231, 13, 7, 6534, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (232, 13, 7, 6535, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (233, 13, 7, 6536, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (234, 13, 7, 6537, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (235, 13, 7, 6538, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (236, 13, 7, 6539, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (237, 13, 7, 6540, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (238, 13, 7, 6541, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (239, 13, 7, 6542, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (240, 13, 7, 6543, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (241, 13, 7, 6544, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (242, 13, 7, 6545, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (243, 13, 7, 6546, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (244, 13, 7, 6547, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (245, 13, 7, 6548, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (246, 13, 7, 6549, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (247, 13, 7, 6550, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (248, 13, 7, 6551, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (249, 13, 7, 6552, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (250, 13, 7, 6553, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (251, 13, 7, 6554, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (252, 13, 7, 6555, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (253, 13, 7, 6556, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (254, 13, 7, 6557, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (255, 13, 7, 6558, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (256, 13, 7, 6559, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (257, 13, 7, 6560, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (258, 13, 7, 6561, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (259, 13, 7, 6562, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');
INSERT INTO `download_tasks` VALUES (260, 13, 7, 6563, 'ready', '2026-07-06 15:13:07', '2026-07-06 15:13:14');

-- ----------------------------
-- Table structure for feedbacks
-- ----------------------------
DROP TABLE IF EXISTS `feedbacks`;
CREATE TABLE `feedbacks`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'advice',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` enum('pending','processing','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `reply` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `handler_admin_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `handled_at` datetime(0) NULL DEFAULT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户反馈表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of feedbacks
-- ----------------------------
INSERT INTO `feedbacks` VALUES (1, 13, 'bug', '测试666', '遇到无法读取小说的情况', '15279658574', 'pending', NULL, NULL, NULL, '2026-07-06 17:09:59', '2026-07-06 17:09:59');

-- ----------------------------
-- Table structure for home_featured
-- ----------------------------
DROP TABLE IF EXISTS `home_featured`;
CREATE TABLE `home_featured`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `slot_index` tinyint(0) UNSIGNED NOT NULL,
  `channel_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `book_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_slot_index`(`slot_index`) USING BTREE,
  INDEX `idx_is_active_sort`(`is_active`, `sort_order`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 761 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '首页推荐位表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of home_featured
-- ----------------------------
INSERT INTO `home_featured` VALUES (1, 0, 'recommend', 8, 0, 1, '2026-07-01 11:24:13', '2026-07-01 11:24:35');
INSERT INTO `home_featured` VALUES (2, 1, 'male', 5, 1, 1, '2026-07-01 11:24:13', '2026-07-01 13:33:17');
INSERT INTO `home_featured` VALUES (3, 2, 'female', 7, 2, 1, '2026-07-01 11:24:13', '2026-07-01 13:33:17');
INSERT INTO `home_featured` VALUES (4, 3, 'publish', 2, 3, 1, '2026-07-01 11:24:13', '2026-07-01 13:33:17');

-- ----------------------------
-- Table structure for login_logs
-- ----------------------------
DROP TABLE IF EXISTS `login_logs`;
CREATE TABLE `login_logs`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `admin_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `user_agent` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '1成功 0失败',
  `fail_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_admin_id`(`admin_id`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '登录日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of login_logs
-- ----------------------------
INSERT INTO `login_logs` VALUES (1, 1, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '密码错误', '2026-06-25 15:21:12');
INSERT INTO `login_logs` VALUES (2, 1, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '密码错误', '2026-06-25 15:21:15');
INSERT INTO `login_logs` VALUES (3, 1, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '密码错误', '2026-06-25 15:28:22');
INSERT INTO `login_logs` VALUES (4, 1, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '密码错误', '2026-06-25 15:28:39');
INSERT INTO `login_logs` VALUES (5, 1, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '密码错误', '2026-06-25 15:28:46');
INSERT INTO `login_logs` VALUES (6, 1, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '密码错误', '2026-06-25 15:59:11');
INSERT INTO `login_logs` VALUES (7, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-06-25 16:14:25');
INSERT INTO `login_logs` VALUES (8, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-06-26 14:24:12');
INSERT INTO `login_logs` VALUES (9, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-06-26 16:56:02');
INSERT INTO `login_logs` VALUES (10, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-06-29 09:51:37');
INSERT INTO `login_logs` VALUES (11, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-07-01 10:46:01');
INSERT INTO `login_logs` VALUES (12, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-07-04 11:39:19');
INSERT INTO `login_logs` VALUES (13, NULL, 'sunshine', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '用户不存在', '2026-07-06 14:11:06');
INSERT INTO `login_logs` VALUES (14, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-07-06 14:11:20');
INSERT INTO `login_logs` VALUES (15, NULL, 'sunshine', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 0, '用户不存在', '2026-07-08 14:22:15');
INSERT INTO `login_logs` VALUES (16, 7, 'admin', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 1, NULL, '2026-07-08 14:22:36');

-- ----------------------------
-- Table structure for messages
-- ----------------------------
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(0) UNSIGNED NOT NULL,
  `notice_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `type` enum('system','interaction','subscription') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `is_read` tinyint(0) NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_read`(`user_id`, `is_read`) USING BTREE,
  INDEX `idx_notice_id`(`notice_id`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户消息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of messages
-- ----------------------------
INSERT INTO `messages` VALUES (1, 13, NULL, 'interaction', '评论已提交审核', '你在《全职高手》发表的评论已进入审核，审核通过后会公开展示。', 1, '2026-07-04 11:36:20');
INSERT INTO `messages` VALUES (2, 13, NULL, 'interaction', '评论审核通过', '你在《全职高手》发表的评论已通过审核并公开展示。', 1, '2026-07-04 11:39:25');
INSERT INTO `messages` VALUES (3, 13, NULL, 'interaction', '评论审核通过', '你在《全职高手》发表的评论已通过审核并公开展示。', 1, '2026-07-04 11:39:26');
INSERT INTO `messages` VALUES (4, 13, NULL, 'interaction', '评论审核通过', '你在《全职高手》发表的评论已通过审核并公开展示。', 1, '2026-07-04 11:39:27');

-- ----------------------------
-- Table structure for notices
-- ----------------------------
DROP TABLE IF EXISTS `notices`;
CREATE TABLE `notices`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `type` enum('system','activity','update') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `target` enum('all','vip','reader','author') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `status` enum('draft','published','recalled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `publish_at` datetime(0) NULL DEFAULT NULL,
  `publisher_admin_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE,
  INDEX `idx_publish_at`(`publish_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notices
-- ----------------------------
INSERT INTO `notices` VALUES (1, '欢迎使用星见小说!', '<p>欢迎来到星见小说平台，海量好书等你来读。</p>', 'system', 'all', 'draft', NULL, 1, '2026-06-25 14:58:22', '2026-06-29 10:42:22');

-- ----------------------------
-- Table structure for read_history
-- ----------------------------
DROP TABLE IF EXISTS `read_history`;
CREATE TABLE `read_history`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(0) UNSIGNED NOT NULL,
  `book_id` int(0) UNSIGNED NOT NULL,
  `chapter_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `read_time` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_book`(`user_id`, `book_id`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 114 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '阅读历史表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of read_history
-- ----------------------------
INSERT INTO `read_history` VALUES (1, 13, 8, 5186, 0, '2026-07-01 14:01:11');
INSERT INTO `read_history` VALUES (2, 13, 8, 5187, 0, '2026-07-01 14:01:19');
INSERT INTO `read_history` VALUES (3, 13, 8, 5187, 0, '2026-07-01 14:19:52');
INSERT INTO `read_history` VALUES (4, 13, 8, 5186, 0, '2026-07-01 14:32:53');
INSERT INTO `read_history` VALUES (5, 13, 8, 5187, 0, '2026-07-01 14:32:57');
INSERT INTO `read_history` VALUES (6, 13, 8, 5186, 0, '2026-07-01 14:41:14');
INSERT INTO `read_history` VALUES (7, 13, 8, 5187, 0, '2026-07-01 14:41:16');
INSERT INTO `read_history` VALUES (8, 13, 6, 6564, 0, '2026-07-01 14:45:22');
INSERT INTO `read_history` VALUES (9, 13, 6, 6565, 0, '2026-07-01 14:45:33');
INSERT INTO `read_history` VALUES (10, 13, 7, 6304, 0, '2026-07-01 14:53:09');
INSERT INTO `read_history` VALUES (11, 13, 7, 6305, 0, '2026-07-01 14:53:12');
INSERT INTO `read_history` VALUES (12, 13, 7, 6304, 0, '2026-07-01 15:06:14');
INSERT INTO `read_history` VALUES (13, 13, 7, 6305, 0, '2026-07-01 15:06:23');
INSERT INTO `read_history` VALUES (14, 13, 7, 6304, 0, '2026-07-01 15:07:06');
INSERT INTO `read_history` VALUES (15, 13, 7, 6305, 0, '2026-07-01 15:07:14');
INSERT INTO `read_history` VALUES (16, 13, 7, 6304, 0, '2026-07-01 15:10:16');
INSERT INTO `read_history` VALUES (17, 13, 7, 6305, 0, '2026-07-01 15:10:19');
INSERT INTO `read_history` VALUES (18, 13, 7, 6304, 0, '2026-07-01 16:12:12');
INSERT INTO `read_history` VALUES (19, 13, 7, 6305, 0, '2026-07-01 16:12:25');
INSERT INTO `read_history` VALUES (20, 13, 7, 6306, 0, '2026-07-01 16:12:27');
INSERT INTO `read_history` VALUES (21, 13, 7, 6307, 0, '2026-07-01 16:12:30');
INSERT INTO `read_history` VALUES (22, 13, 7, 6308, 0, '2026-07-01 16:12:34');
INSERT INTO `read_history` VALUES (23, 13, 7, 6307, 0, '2026-07-01 16:12:37');
INSERT INTO `read_history` VALUES (24, 13, 7, 6306, 0, '2026-07-01 16:12:38');
INSERT INTO `read_history` VALUES (25, 13, 8, 5186, 0, '2026-07-01 16:16:54');
INSERT INTO `read_history` VALUES (26, 13, 8, 5187, 0, '2026-07-01 16:16:56');
INSERT INTO `read_history` VALUES (27, 13, 8, 5186, 0, '2026-07-04 10:00:23');
INSERT INTO `read_history` VALUES (28, 13, 8, 5187, 0, '2026-07-04 10:00:27');
INSERT INTO `read_history` VALUES (29, 13, 8, 5186, 0, '2026-07-04 10:00:30');
INSERT INTO `read_history` VALUES (30, 13, 8, 5186, 0, '2026-07-04 10:10:13');
INSERT INTO `read_history` VALUES (31, 13, 8, 5187, 0, '2026-07-04 10:10:16');
INSERT INTO `read_history` VALUES (32, 13, 8, 5188, 0, '2026-07-04 10:10:31');
INSERT INTO `read_history` VALUES (33, 13, 8, 5186, 0, '2026-07-04 10:11:15');
INSERT INTO `read_history` VALUES (34, 13, 8, 5186, 0, '2026-07-04 10:15:39');
INSERT INTO `read_history` VALUES (35, 13, 8, 5187, 0, '2026-07-04 10:15:43');
INSERT INTO `read_history` VALUES (36, 13, 8, 5382, 0, '2026-07-04 10:16:11');
INSERT INTO `read_history` VALUES (37, 13, 4, 7876, 0, '2026-07-04 10:19:12');
INSERT INTO `read_history` VALUES (38, 13, 4, 7877, 0, '2026-07-04 10:19:15');
INSERT INTO `read_history` VALUES (39, 13, 4, 7878, 0, '2026-07-04 10:19:57');
INSERT INTO `read_history` VALUES (40, 13, 8, 5382, 0, '2026-07-04 10:21:37');
INSERT INTO `read_history` VALUES (41, 13, 8, 5381, 0, '2026-07-04 10:21:39');
INSERT INTO `read_history` VALUES (42, 13, 8, 5382, 0, '2026-07-04 10:21:49');
INSERT INTO `read_history` VALUES (43, 13, 8, 5381, 0, '2026-07-04 10:21:52');
INSERT INTO `read_history` VALUES (44, 13, 8, 5380, 0, '2026-07-04 10:21:53');
INSERT INTO `read_history` VALUES (45, 13, 8, 5379, 0, '2026-07-04 10:21:53');
INSERT INTO `read_history` VALUES (46, 13, 8, 5378, 0, '2026-07-04 10:21:54');
INSERT INTO `read_history` VALUES (47, 13, 8, 5377, 0, '2026-07-04 10:21:54');
INSERT INTO `read_history` VALUES (48, 13, 8, 5376, 0, '2026-07-04 10:21:54');
INSERT INTO `read_history` VALUES (49, 13, 8, 5375, 0, '2026-07-04 10:21:54');
INSERT INTO `read_history` VALUES (50, 13, 8, 5374, 0, '2026-07-04 10:21:54');
INSERT INTO `read_history` VALUES (51, 13, 8, 5373, 0, '2026-07-04 10:21:55');
INSERT INTO `read_history` VALUES (52, 13, 8, 5372, 0, '2026-07-04 10:21:55');
INSERT INTO `read_history` VALUES (53, 13, 8, 5371, 0, '2026-07-04 10:21:55');
INSERT INTO `read_history` VALUES (54, 13, 8, 5370, 0, '2026-07-04 10:21:55');
INSERT INTO `read_history` VALUES (55, 13, 8, 5369, 0, '2026-07-04 10:21:55');
INSERT INTO `read_history` VALUES (56, 13, 8, 5368, 0, '2026-07-04 10:21:55');
INSERT INTO `read_history` VALUES (57, 13, 8, 5369, 0, '2026-07-04 10:21:57');
INSERT INTO `read_history` VALUES (58, 13, 8, 5370, 0, '2026-07-04 10:21:57');
INSERT INTO `read_history` VALUES (59, 13, 8, 5371, 0, '2026-07-04 10:21:57');
INSERT INTO `read_history` VALUES (60, 13, 8, 5372, 0, '2026-07-04 10:21:57');
INSERT INTO `read_history` VALUES (61, 13, 8, 5373, 0, '2026-07-04 10:21:57');
INSERT INTO `read_history` VALUES (62, 13, 8, 5374, 0, '2026-07-04 10:21:58');
INSERT INTO `read_history` VALUES (63, 13, 8, 5375, 0, '2026-07-04 10:21:58');
INSERT INTO `read_history` VALUES (64, 13, 8, 5376, 0, '2026-07-04 10:21:58');
INSERT INTO `read_history` VALUES (65, 13, 8, 5377, 0, '2026-07-04 10:21:59');
INSERT INTO `read_history` VALUES (66, 13, 8, 5378, 0, '2026-07-04 10:21:59');
INSERT INTO `read_history` VALUES (67, 13, 8, 5379, 0, '2026-07-04 10:21:59');
INSERT INTO `read_history` VALUES (68, 13, 8, 5380, 0, '2026-07-04 10:22:00');
INSERT INTO `read_history` VALUES (69, 13, 8, 5381, 0, '2026-07-04 10:22:01');
INSERT INTO `read_history` VALUES (70, 13, 8, 5382, 0, '2026-07-04 10:22:01');
INSERT INTO `read_history` VALUES (71, 13, 8, 5383, 0, '2026-07-04 10:22:01');
INSERT INTO `read_history` VALUES (72, 13, 8, 5384, 0, '2026-07-04 10:22:01');
INSERT INTO `read_history` VALUES (73, 13, 8, 5383, 0, '2026-07-04 10:22:03');
INSERT INTO `read_history` VALUES (74, 13, 8, 5382, 0, '2026-07-04 10:22:03');
INSERT INTO `read_history` VALUES (75, 13, 8, 5188, 0, '2026-07-04 10:22:31');
INSERT INTO `read_history` VALUES (76, 13, 8, 5382, 0, '2026-07-04 10:22:39');
INSERT INTO `read_history` VALUES (77, 13, 8, 5186, 0, '2026-07-04 10:22:52');
INSERT INTO `read_history` VALUES (78, 13, 8, 5187, 0, '2026-07-04 10:22:57');
INSERT INTO `read_history` VALUES (79, 13, 8, 5187, 0, '2026-07-04 10:23:14');
INSERT INTO `read_history` VALUES (80, 13, 8, 5186, 0, '2026-07-04 10:23:16');
INSERT INTO `read_history` VALUES (81, 13, 8, 5187, 0, '2026-07-04 10:23:18');
INSERT INTO `read_history` VALUES (82, 13, 8, 5186, 0, '2026-07-04 10:23:20');
INSERT INTO `read_history` VALUES (83, 13, 8, 5187, 0, '2026-07-04 10:23:21');
INSERT INTO `read_history` VALUES (84, 13, 7, 6306, 0, '2026-07-04 10:31:41');
INSERT INTO `read_history` VALUES (85, 13, 7, 6305, 0, '2026-07-04 10:31:44');
INSERT INTO `read_history` VALUES (86, 13, 7, 6306, 0, '2026-07-04 10:31:45');
INSERT INTO `read_history` VALUES (87, 13, 7, 6307, 0, '2026-07-04 10:31:46');
INSERT INTO `read_history` VALUES (88, 13, 7, 6308, 0, '2026-07-04 10:31:46');
INSERT INTO `read_history` VALUES (89, 13, 7, 6309, 0, '2026-07-04 10:31:47');
INSERT INTO `read_history` VALUES (90, 13, 7, 6310, 0, '2026-07-04 10:31:47');
INSERT INTO `read_history` VALUES (91, 13, 7, 6306, 0, '2026-07-04 10:31:50');
INSERT INTO `read_history` VALUES (92, 13, 7, 6306, 0, '2026-07-04 10:33:55');
INSERT INTO `read_history` VALUES (93, 13, 7, 6307, 0, '2026-07-04 10:34:08');
INSERT INTO `read_history` VALUES (94, 13, 7, 6307, 0, '2026-07-04 10:34:17');
INSERT INTO `read_history` VALUES (95, 13, 7, 6307, 0, '2026-07-04 10:34:23');
INSERT INTO `read_history` VALUES (96, 13, 7, 6308, 0, '2026-07-04 10:34:25');
INSERT INTO `read_history` VALUES (97, 13, 7, 6309, 0, '2026-07-04 10:34:25');
INSERT INTO `read_history` VALUES (98, 13, 7, 6310, 0, '2026-07-04 10:34:26');
INSERT INTO `read_history` VALUES (99, 13, 7, 6311, 0, '2026-07-04 10:34:26');
INSERT INTO `read_history` VALUES (100, 13, 7, 6312, 0, '2026-07-04 10:34:26');
INSERT INTO `read_history` VALUES (101, 13, 7, 6312, 0, '2026-07-04 10:34:38');
INSERT INTO `read_history` VALUES (102, 13, 7, 6312, 0, '2026-07-04 10:34:46');
INSERT INTO `read_history` VALUES (103, 13, 3, 2791, 0, '2026-07-04 11:09:58');
INSERT INTO `read_history` VALUES (104, 13, 3, 2792, 0, '2026-07-04 11:10:01');
INSERT INTO `read_history` VALUES (105, 13, 4, 7968, 0, '2026-07-04 11:35:54');
INSERT INTO `read_history` VALUES (106, 13, 7, 6304, 0, '2026-07-06 15:13:21');
INSERT INTO `read_history` VALUES (107, 13, 7, 6305, 0, '2026-07-06 15:13:23');
INSERT INTO `read_history` VALUES (108, 13, 7, 6306, 0, '2026-07-06 15:13:25');
INSERT INTO `read_history` VALUES (109, 13, 7, 6311, 0, '2026-07-06 15:13:42');
INSERT INTO `read_history` VALUES (110, 13, 7, 6314, 0, '2026-07-06 15:14:01');
INSERT INTO `read_history` VALUES (111, 13, 7, 6314, 0, '2026-07-06 15:21:25');
INSERT INTO `read_history` VALUES (112, 13, 7, 6306, 0, '2026-07-06 15:21:34');
INSERT INTO `read_history` VALUES (113, 13, 7, 6307, 0, '2026-07-06 15:21:41');

-- ----------------------------
-- Table structure for system_settings
-- ----------------------------
DROP TABLE IF EXISTS `system_settings`;
CREATE TABLE `system_settings`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `setting_group` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'basic',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_setting_key`(`setting_key`) USING BTREE,
  INDEX `idx_setting_group`(`setting_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2656 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统设置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_settings
-- ----------------------------
INSERT INTO `system_settings` VALUES (1, 'site_name', '星见小说', 'basic', '站点名称', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (2, 'site_logo', 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/logo/1782700795142_10767.png', 'basic', '站点 Logo', '2026-06-25 14:58:22', '2026-06-29 10:39:58');
INSERT INTO `system_settings` VALUES (3, 'site_description', '网络小说阅读平台', 'basic', '站点描述', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (4, 'icp_no', '', 'basic', 'ICP 备案号', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (5, 'service_phone', '', 'basic', '客服电话', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (6, 'free_chapter_count', '5', 'business', '默认免费章节数', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (7, 'comment_audit', '1', 'business', '评论是否先审后发 1是 0否', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (8, 'register_open', '1', 'business', '是否开放注册 1是 0否', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (9, 'wx_pay_enabled', '0', 'payment', '微信支付是否启用 1是 0否', '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `system_settings` VALUES (22, 'user_agreement_url', '', 'basic', '用户协议地址', '2026-06-30 13:39:04', '2026-06-30 13:39:04');
INSERT INTO `system_settings` VALUES (23, 'privacy_policy_url', '', 'basic', '隐私政策地址', '2026-06-30 13:39:04', '2026-06-30 13:39:04');
INSERT INTO `system_settings` VALUES (24, 'about_us', '', 'basic', '关于我们', '2026-06-30 13:39:04', '2026-06-30 13:39:04');
INSERT INTO `system_settings` VALUES (25, 'home_channels', '推荐,男生,女生,出版', 'operation', '小程序首页频道，英文逗号分隔', '2026-06-30 13:39:04', '2026-06-30 13:39:04');
INSERT INTO `system_settings` VALUES (26, 'hot_search_keywords', '玄幻,修仙,都市,系统,重生,末日,女频,完本', 'operation', '热门搜索词，英文逗号分隔', '2026-06-30 13:39:04', '2026-06-30 13:39:04');
INSERT INTO `system_settings` VALUES (2383, 'wx_pay_mch_id', '', 'payment', '微信支付商户号 MCH_ID', '2026-07-06 14:37:42', '2026-07-06 14:37:42');
INSERT INTO `system_settings` VALUES (2384, 'wx_pay_notify_url', '', 'payment', '微信支付回调地址', '2026-07-06 14:37:42', '2026-07-06 14:37:42');
INSERT INTO `system_settings` VALUES (2385, 'wx_pay_mock_enabled', '1', 'payment', '开发环境模拟支付 1开启 0关闭', '2026-07-06 14:37:42', '2026-07-06 14:37:42');

-- ----------------------------
-- Table structure for tags
-- ----------------------------
DROP TABLE IF EXISTS `tags`;
CREATE TABLE `tags`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_hot` tinyint(0) NOT NULL DEFAULT 0,
  `book_count` int(0) UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name`) USING BTREE,
  INDEX `idx_is_hot`(`is_hot`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '标签表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tags
-- ----------------------------
INSERT INTO `tags` VALUES (1, '热血', '#f5222d', 1, 0, 1, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (2, '爽文', '#fa541c', 1, 0, 2, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (3, '重生', '#fa8c16', 1, 0, 3, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (4, '系统流', '#faad14', 1, 0, 4, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (5, '修仙', '#52c41a', 1, 0, 5, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (6, '都市异能', '#13c2c2', 1, 0, 6, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (7, '末日', '#1890ff', 1, 0, 7, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (8, '群像', '#722ed1', 1, 0, 8, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (9, '校园', '#eb2f96', 0, 0, 9, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (10, '悬疑', '#595959', 0, 0, 10, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (11, '军事', '#389e0d', 0, 0, 11, '2026-06-25 14:58:22');
INSERT INTO `tags` VALUES (12, '言情', '#c41d7f', 0, 0, 12, '2026-06-25 14:58:22');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `wx_openid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信 openid',
  `wx_unionid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信 unionid',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户名',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码(bcrypt)',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像 URL',
  `gender` tinyint(0) NOT NULL DEFAULT 0 COMMENT '性别 0未知/1男/2女',
  `signature` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '签名',
  `role` enum('reader','author') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reader' COMMENT '角色',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '0禁用 1正常',
  `vip_expire_time` datetime(0) NULL DEFAULT NULL COMMENT 'VIP 过期时间',
  `total_consumption` decimal(10, 2) NOT NULL COMMENT '累计消费',
  `last_login_at` datetime(0) NULL DEFAULT NULL COMMENT '最后登录',
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_wx_openid`(`wx_openid`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username`) USING BTREE,
  UNIQUE INDEX `uk_phone`(`phone`) USING BTREE,
  INDEX `idx_role`(`role`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (4, NULL, NULL, '忘语', '忘语', NULL, NULL, NULL, NULL, 0, NULL, 'author', 1, NULL, 0.00, NULL, '2026-06-27 18:10:08', '2026-06-27 18:10:08');
INSERT INTO `users` VALUES (5, NULL, NULL, '唐家三少', '唐家三少', NULL, NULL, NULL, NULL, 0, NULL, 'author', 1, NULL, 0.00, NULL, '2026-06-27 18:10:19', '2026-06-27 18:10:19');
INSERT INTO `users` VALUES (6, NULL, NULL, '天蚕土豆', '天蚕土豆', NULL, NULL, NULL, NULL, 0, NULL, 'author', 1, NULL, 0.00, NULL, '2026-06-29 09:55:03', '2026-06-29 09:55:03');
INSERT INTO `users` VALUES (7, NULL, NULL, '蝴蝶蓝', '蝴蝶蓝', NULL, NULL, NULL, NULL, 0, NULL, 'author', 1, NULL, 0.00, NULL, '2026-06-29 09:56:23', '2026-06-29 09:56:23');
INSERT INTO `users` VALUES (8, NULL, NULL, '猫腻', '猫腻', NULL, NULL, NULL, NULL, 0, NULL, 'author', 1, NULL, 0.00, NULL, '2026-06-29 09:58:18', '2026-06-29 09:58:18');
INSERT INTO `users` VALUES (9, NULL, NULL, '萧鼎', '萧鼎', NULL, NULL, NULL, NULL, 0, NULL, 'author', 1, NULL, 0.00, NULL, '2026-06-29 10:02:17', '2026-06-29 10:02:17');
INSERT INTO `users` VALUES (13, 'oAxoN5UmvJnJ0V7rYLoaepPICPSA', 'oHSH86rUlYyQuacDYAMnW6SC3-24', NULL, 'sunshine', NULL, '2511628758@qq.com', NULL, 'https://novel-app-1314484060.cos.ap-shanghai.myqcloud.com/avatar/1782787144883_998061.jpg', 1, '欲买桂花同载酒,终不似少年游', 'reader', 1, '2026-09-04 15:22:03', 36.00, '2026-07-07 14:55:08', '2026-06-30 10:15:08', '2026-07-07 15:00:57');

-- ----------------------------
-- Table structure for vip_orders
-- ----------------------------
DROP TABLE IF EXISTS `vip_orders`;
CREATE TABLE `vip_orders`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int(0) UNSIGNED NOT NULL,
  `plan_id` int(0) UNSIGNED NOT NULL,
  `plan_type` enum('monthly','quarterly','yearly','permanent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10, 2) NOT NULL,
  `pay_method` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'mock',
  `transaction_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `status` tinyint(0) NOT NULL DEFAULT 0 COMMENT '0待支付 1已支付 2已退款',
  `paid_at` datetime(0) NULL DEFAULT NULL,
  `expire_at` datetime(0) NULL DEFAULT NULL,
  `refund_at` datetime(0) NULL DEFAULT NULL,
  `refund_admin_id` int(0) UNSIGNED NULL DEFAULT NULL,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_order_no`(`order_no`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_plan_id`(`plan_id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE,
  INDEX `idx_created_at`(`created_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'VIP 订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of vip_orders
-- ----------------------------
INSERT INTO `vip_orders` VALUES (1, 'MO20260706152151903947', 13, 1, 'monthly', 18.00, 'wechat', 'MOCK1783322522534', 1, '2026-07-06 15:22:02', '2026-08-05 15:22:03', NULL, NULL, '2026-07-06 15:21:51');
INSERT INTO `vip_orders` VALUES (2, 'MO20260707150055957171', 13, 1, 'monthly', 18.00, 'wechat', 'MOCK1783407657719', 1, '2026-07-07 15:00:57', '2026-09-04 15:22:03', NULL, NULL, '2026-07-07 15:00:55');

-- ----------------------------
-- Table structure for vip_plans
-- ----------------------------
DROP TABLE IF EXISTS `vip_plans`;
CREATE TABLE `vip_plans`  (
  `id` int(0) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` enum('monthly','quarterly','yearly','permanent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration_days` int(0) NOT NULL COMMENT '时长(天) -1 永久',
  `price` decimal(10, 2) NOT NULL,
  `original_price` decimal(10, 2) NOT NULL,
  `benefits` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `is_active` tinyint(0) NOT NULL DEFAULT 1,
  `sort_order` int(0) NOT NULL DEFAULT 0,
  `created_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updated_at` datetime(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_code`(`code`) USING BTREE,
  INDEX `idx_is_active`(`is_active`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'VIP 套餐表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of vip_plans
-- ----------------------------
INSERT INTO `vip_plans` VALUES (1, '月度会员', 'monthly', 30, 18.00, 28.00, '免费阅读全部付费章节 / 专属书签 / 离线缓存', 1, 1, '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `vip_plans` VALUES (2, '季度会员', 'quarterly', 90, 45.00, 84.00, '免费阅读全部付费章节 / 专属书签 / 离线缓存 / 季度礼包', 1, 2, '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `vip_plans` VALUES (3, '年度会员', 'yearly', 365, 168.00, 336.00, '免费阅读全部付费章节 / 专属书签 / 离线缓存 / 年度专属周边', 1, 3, '2026-06-25 14:58:22', '2026-06-25 14:58:22');
INSERT INTO `vip_plans` VALUES (4, '永久会员', 'permanent', -1, 288.00, 588.00, '一次开通 终身免费阅读 / 全部增值权益', 1, 4, '2026-06-25 14:58:22', '2026-06-25 14:58:22');

SET FOREIGN_KEY_CHECKS = 1;
