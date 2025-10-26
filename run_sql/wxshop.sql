/*
 Navicat Premium Dump SQL

 Source Server         : 腾讯云
 Source Server Type    : MySQL
 Source Server Version : 50728 (5.7.28)
 Source Schema         : wxshop

 Target Server Type    : MySQL
 Target Server Version : 50728 (5.7.28)
 File Encoding         : 65001

 Date: 29/06/2025 14:26:23
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_admin
-- ----------------------------
DROP TABLE IF EXISTS `sys_admin`;
CREATE TABLE `sys_admin`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '管理员ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '密码',
  `salt` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '盐值',
  `real_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `avatar` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态 0：禁用，1：正常',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '管理员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_admin
-- ----------------------------
INSERT INTO `sys_admin` VALUES (1, 'admin', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '超级管理员', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', NULL, NULL, 1, '2025-05-25 03:30:45', '2025-06-13 12:45:20');
INSERT INTO `sys_admin` VALUES (2, '111', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '陈迹为', 'https://blog.idejihuo.com/wp-content/themes/wpdx/timthumb.php?src=https://blog.idejihuo.com/wp-content/uploads/2023/12/0001-1.png&w=330&h=200&zc=1&q=90&ct=1', '', '', 1, '2025-06-13 21:47:16', '2025-06-13 13:54:47');
INSERT INTO `sys_admin` VALUES (3, 'manager001', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '张三', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'zhangsan@example.com', '13800138001', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (4, 'manager002', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '李四', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'lisi@example.com', '13800138002', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (5, 'manager003', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '王五', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'wangwu@example.com', '13800138003', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (6, 'manager004', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '赵六', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'zhaoliu@example.com', '13800138004', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (7, 'manager005', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '孙七', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'sunqi@example.com', '13800138005', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (8, 'manager006', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '周八', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'zhouba@example.com', '13800138006', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (9, 'manager007', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '吴九', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'wujiu@example.com', '13800138007', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (10, 'manager008', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '郑十', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'zhengshi@example.com', '13800138008', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (11, 'manager009', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '冯十一', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'fengshiyi@example.com', '13800138009', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (12, 'manager010', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '陈十二', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'chenshier@example.com', '13800138010', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (13, 'manager011', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '褚十三', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'chushisan@example.com', '13800138011', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (14, 'manager012', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '卫十四', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'weishisi@example.com', '13800138012', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (15, 'manager013', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '蒋十五', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'jiangshiwu@example.com', '13800138013', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (16, 'manager014', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '沈十六', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'shenshiliu@example.com', '13800138014', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (17, 'manager015', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '韩十七', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'hanshiqi@example.com', '13800138015', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (18, 'manager016', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '杨十八', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'yangshiba@example.com', '13800138016', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (19, 'manager017', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '朱十九', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'zhushijiu@example.com', '13800138017', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (20, 'manager018', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '秦二十', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'qinershi@example.com', '13800138018', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');
INSERT INTO `sys_admin` VALUES (21, 'manager019', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '尤二十一', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'youershiyi@example.com', '13800138019', 0, '2025-01-01 08:00:00', '2025-06-23 19:04:01');
INSERT INTO `sys_admin` VALUES (22, 'manager020', '$2a$10$Q3y7ZXtgdxEWkQZ1kM.mW.icHQjcq2QhxRYSDERHROF04U23QeykG', '8d78869f470951332959580424d4bf4f', '许二十二', 'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif', 'xuershier@example.com', '13800138020', 1, '2025-01-01 08:00:00', '2025-01-01 08:00:00');

-- ----------------------------
-- Table structure for sys_admin_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_admin_role`;
CREATE TABLE `sys_admin_role`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `admin_id` bigint(20) NOT NULL COMMENT '管理员ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_admin_role`(`admin_id`, `role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '管理员与角色关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_admin_role
-- ----------------------------
INSERT INTO `sys_admin_role` VALUES (1, 1, 1, '2025-05-25 03:30:45');
INSERT INTO `sys_admin_role` VALUES (5, 15, 9, '2025-06-23 19:04:59');
INSERT INTO `sys_admin_role` VALUES (6, 15, 8, '2025-06-23 19:04:59');
INSERT INTO `sys_admin_role` VALUES (7, 15, 7, '2025-06-23 19:04:59');
INSERT INTO `sys_admin_role` VALUES (8, 2, 2, '2025-06-23 19:09:20');
INSERT INTO `sys_admin_role` VALUES (9, 2, 3, '2025-06-23 19:09:20');
INSERT INTO `sys_admin_role` VALUES (14, 22, 4, '2025-06-28 22:01:11');
INSERT INTO `sys_admin_role` VALUES (15, 22, 9, '2025-06-28 22:01:11');
INSERT INTO `sys_admin_role` VALUES (16, 21, 2, '2025-06-28 22:01:16');

-- ----------------------------
-- Table structure for sys_conf
-- ----------------------------
DROP TABLE IF EXISTS `sys_conf`;
CREATE TABLE `sys_conf`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '配置内容',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `config_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'TEXT' COMMENT '配置类型：TEXT-文本，RICH_TEXT-富文本，MEDIA-多媒体',
  `cn_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '配置项中文名称',
  `describe` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '配置项描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 75 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_conf
-- ----------------------------
INSERT INTO `sys_conf` VALUES (25, 'system_name', 'wxapp微信小程序商城', '2025-06-27 11:11:03', 'TEXT', '系统名称', '系统的显示名称');
INSERT INTO `sys_conf` VALUES (26, 'system_version', '1.0.0', '2025-06-27 11:11:03', 'TEXT', '系统版本', '当前系统版本号');
INSERT INTO `sys_conf` VALUES (27, 'system_description', '一个功能完善的微信小程序商城管理系统', '2025-06-27 11:11:03', 'TEXT', '系统描述', '系统功能描述');
INSERT INTO `sys_conf` VALUES (28, 'system_author', '某某科技开发团队', '2025-06-27 11:11:03', 'TEXT', '系统作者', '系统开发团队');
INSERT INTO `sys_conf` VALUES (29, 'system_contact', 'tech@example.com', '2025-06-27 11:11:03', 'TEXT', '技术联系', '技术支持联系方式');
INSERT INTO `sys_conf` VALUES (30, 'system_domain', 'https://mall.example.com', '2025-06-27 11:11:03', 'TEXT', '系统域名', '系统访问域名');
INSERT INTO `sys_conf` VALUES (31, 'system_keywords', '微信小程序,商城,电商,管理系统', '2025-06-27 11:11:03', 'TEXT', '系统关键词', '系统SEO关键词');
INSERT INTO `sys_conf` VALUES (32, 'system_timezone', 'Asia/Shanghai', '2025-06-27 11:11:03', 'TEXT', '系统时区', '系统默认时区');
INSERT INTO `sys_conf` VALUES (33, 'system_language', 'zh-CN', '2025-06-27 11:11:03', 'TEXT', '系统语言', '系统默认语言');
INSERT INTO `sys_conf` VALUES (34, 'system_currency', 'CNY', '2025-06-27 11:11:03', 'TEXT', '系统货币', '系统默认货币单位');
INSERT INTO `sys_conf` VALUES (35, 'company_name', '某某科技有限公司', '2025-06-27 11:11:03', 'TEXT', '公司名称', '公司全称');
INSERT INTO `sys_conf` VALUES (36, 'company_short_name', '某某科技', '2025-06-27 11:11:03', 'TEXT', '公司简称', '公司简称');
INSERT INTO `sys_conf` VALUES (37, 'company_address', '北京市海淀区中关村大街1号', '2025-06-27 11:11:03', 'TEXT', '公司地址', '公司详细地址');
INSERT INTO `sys_conf` VALUES (38, 'company_postal_code', '100080', '2025-06-27 11:11:03', 'TEXT', '邮政编码', '公司地址邮政编码');
INSERT INTO `sys_conf` VALUES (39, 'company_phone', '010-12345678', '2025-06-27 11:11:03', 'TEXT', '公司电话', '公司固定电话');
INSERT INTO `sys_conf` VALUES (40, 'company_fax', '010-12345679', '2025-06-27 11:11:03', 'TEXT', '公司传真', '公司传真号码');
INSERT INTO `sys_conf` VALUES (41, 'company_email', 'info@example.com', '2025-06-27 11:11:03', 'TEXT', '公司邮箱', '公司官方邮箱');
INSERT INTO `sys_conf` VALUES (42, 'company_website', 'https://www.example.com', '2025-06-27 11:11:03', 'TEXT', '公司官网', '公司官方网站');
INSERT INTO `sys_conf` VALUES (43, 'company_registration_no', '91110000000000000X', '2025-06-27 11:11:03', 'TEXT', '营业执照号', '公司营业执照注册号');
INSERT INTO `sys_conf` VALUES (44, 'company_tax_no', '110000000000000', '2025-06-27 11:11:03', 'TEXT', '税务登记号', '公司税务登记号码');
INSERT INTO `sys_conf` VALUES (45, 'contact_phone', '400-123-4567', '2025-06-27 11:11:03', 'TEXT', '客服电话', '客服联系电话');
INSERT INTO `sys_conf` VALUES (46, 'contact_email', 'service@example.com', '2025-06-27 11:11:03', 'TEXT', '客服邮箱', '客服联系邮箱');
INSERT INTO `sys_conf` VALUES (47, 'contact_qq', '12345678', '2025-06-27 11:11:03', 'TEXT', '客服QQ', '客服QQ号码');
INSERT INTO `sys_conf` VALUES (48, 'contact_wechat', 'service_wechat', '2025-06-27 11:11:03', 'TEXT', '客服微信', '客服微信号');
INSERT INTO `sys_conf` VALUES (49, 'contact_hours', '工作日 9:00-18:00', '2025-06-27 11:11:03', 'TEXT', '服务时间', '客服服务时间');
INSERT INTO `sys_conf` VALUES (50, 'logo_url', 'https://example.com/logo.png', '2025-06-27 11:11:03', 'MEDIA', '系统Logo', '系统Logo图片地址');
INSERT INTO `sys_conf` VALUES (51, 'favicon_url', 'https://example.com/favicon.ico', '2025-06-27 11:11:03', 'MEDIA', '网站图标', '网站favicon图标');
INSERT INTO `sys_conf` VALUES (52, 'banner_image', 'https://example.com/banner.jpg', '2025-06-27 11:11:03', 'MEDIA', '首页横幅', '首页横幅图片');
INSERT INTO `sys_conf` VALUES (53, 'about_image', 'https://example.com/about.jpg', '2025-06-27 11:11:03', 'MEDIA', '关于我们图片', '关于我们页面图片');
INSERT INTO `sys_conf` VALUES (54, 'contact_image', 'https://example.com/contact.jpg', '2025-06-27 11:11:03', 'MEDIA', '联系我们图片', '联系我们页面图片');
INSERT INTO `sys_conf` VALUES (55, 'background_image', 'https://example.com/bg.jpg', '2025-06-27 11:11:03', 'MEDIA', '背景图片', '页面背景图片');
INSERT INTO `sys_conf` VALUES (56, 'loading_gif', 'https://example.com/loading.gif', '2025-06-27 11:11:03', 'MEDIA', '加载动画', '页面加载动画');
INSERT INTO `sys_conf` VALUES (57, 'error_image', 'https://example.com/error.png', '2025-06-27 11:11:03', 'MEDIA', '错误页面图片', '404错误页面图片');
INSERT INTO `sys_conf` VALUES (58, 'success_image', 'https://example.com/success.png', '2025-06-27 11:11:03', 'MEDIA', '成功页面图片', '操作成功页面图片');
INSERT INTO `sys_conf` VALUES (59, 'qr_code_image', 'https://example.com/qrcode.png', '2025-06-27 11:11:03', 'MEDIA', '二维码图片', '微信小程序二维码');
INSERT INTO `sys_conf` VALUES (60, 'welcome_message', '<h2>欢迎使用微信小程序商城系统</h2><p>这是一个功能强大的商城管理系统。</p>', '2025-06-27 11:11:03', 'RICH_TEXT', '欢迎信息', '首页欢迎信息（支持HTML）');
INSERT INTO `sys_conf` VALUES (61, 'about_us_content', '<h3>关于我们</h3><p>某某科技成立于2020年，专注于<strong>电商系统开发</strong>。</p><ul><li>专业团队</li><li>优质服务</li><li>技术领先</li></ul>', '2025-06-27 11:11:03', 'RICH_TEXT', '关于我们内容', '关于我们页面内容');
INSERT INTO `sys_conf` VALUES (62, 'privacy_policy', '<h3>隐私政策</h3><p>我们非常重视您的隐私保护...</p><ol><li>信息收集</li><li>信息使用</li><li>信息保护</li></ol>', '2025-06-27 11:11:03', 'RICH_TEXT', '隐私政策', '用户隐私政策内容');
INSERT INTO `sys_conf` VALUES (63, 'terms_of_service', '<h3>服务条款</h3><p>欢迎使用我们的服务...</p><p style=\"color: red;\">重要条款内容</p>', '2025-06-27 11:11:03', 'RICH_TEXT', '服务条款', '用户服务条款');
INSERT INTO `sys_conf` VALUES (64, 'help_content', '<div class=\"help\"><h3>帮助中心</h3><p>如何使用系统：</p><ul><li>注册账号</li><li>完善信息</li><li>开始购物</li></ul></div>', '2025-06-27 11:11:03', 'RICH_TEXT', '帮助内容', '帮助中心内容');
INSERT INTO `sys_conf` VALUES (65, 'notice_text', '<div style=\"color: red; font-weight: bold;\">系统将于今晚24:00-02:00进行升级维护，期间可能影响使用。</div>', '2025-06-27 11:11:03', 'RICH_TEXT', '系统公告', '系统公告信息（支持HTML）');
INSERT INTO `sys_conf` VALUES (66, 'promotion_banner', '<div class=\"promo\"><h2 style=\"color: #ff6600;\">限时优惠</h2><p>全场商品<span style=\"font-size: 24px; color: red;\">8折</span>起！</p></div>', '2025-06-27 11:11:03', 'RICH_TEXT', '促销横幅', '促销活动横幅内容');
INSERT INTO `sys_conf` VALUES (67, 'footer_content', '<div><p>Copyright © 2024 某某科技有限公司. All rights reserved.</p><p>备案号：京ICP备12345678号</p></div>', '2025-06-27 11:11:03', 'RICH_TEXT', '页脚内容', '网站页脚内容');
INSERT INTO `sys_conf` VALUES (68, 'contact_form_intro', '<h4>联系我们</h4><p>如有任何问题，请通过以下方式联系我们：</p><p style=\"color: #666;\">我们将在24小时内回复您。</p>', '2025-06-27 11:11:03', 'RICH_TEXT', '联系表单介绍', '联系表单页面介绍');
INSERT INTO `sys_conf` VALUES (69, 'shipping_info', '<h3>配送说明</h3><ul><li><strong>免费配送：</strong>订单满99元免费配送</li><li><strong>配送时间：</strong>1-3个工作日</li><li><strong>配送范围：</strong>全国（除偏远地区）</li></ul>', '2025-06-27 11:11:03', 'RICH_TEXT', '配送信息', '商品配送说明');
INSERT INTO `sys_conf` VALUES (71, 'max_upload_size', '10485760', '2025-06-28 14:15:36', 'TEXT', '最大上传大小', '文件上传最大大小（字节）');
INSERT INTO `sys_conf` VALUES (72, 'allowed_file_types', 'jpg,jpeg,png,gif,pdf,doc,docx,xls', '2025-06-28 14:13:04', 'TEXT', '允许文件类型', '允许上传的文件类型');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `job_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '任务名称',
  `job_name_cn` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '任务中文名称',
  `job_desc` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '任务描述',
  `cron_expression` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'Cron表达式',
  `job_timeout_sec` int(10) NOT NULL DEFAULT 600 COMMENT '任务超时时间（秒）',
  `remain_time_sec` int(10) NOT NULL DEFAULT 0 COMMENT '剩余时间（秒）',
  `locked` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否锁定：0-未锁定，1-锁定;锁定状态下无法重复执行',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `last_execute_time` datetime NULL DEFAULT NULL COMMENT '最后执行时间',
  `next_execute_time` datetime NULL DEFAULT NULL COMMENT '下次执行时间',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '更新人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_job_name`(`job_name`) USING BTREE COMMENT '任务名称唯一索引',
  INDEX `idx_status`(`status`) USING BTREE COMMENT '状态索引',
  INDEX `idx_locked`(`locked`) USING BTREE COMMENT '锁定状态索引'
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '定时任务配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, 'testScheduledTask', '测试定时任务', '用于测试定时任务框架的示例任务，每30秒执行一次', '0/30 * * * * ?', 3, 0, 0, 1, '2025-06-29 14:26:00', NULL, '2025-06-27 08:35:37', '2025-06-29 06:26:06', 'admin', 'admin');
INSERT INTO `sys_job` VALUES (2, 'logCleanTask', '日志清理任务', '清理30天前的定时任务执行日志，每天凌晨2点执行', '0 0 2 * * ?', 1800, 0, 0, 1, '2025-06-29 03:22:11', NULL, '2025-06-27 08:35:37', '2025-06-29 05:09:26', 'admin', 'admin');
INSERT INTO `sys_job` VALUES (3, 'dataBackupTask', '数据备份任务', '定期备份重要数据，每天凌晨1点执行（默认禁用）', '0 0 1 * * ?', 3600, 0, 0, 1, NULL, NULL, '2025-06-27 08:35:37', '2025-06-27 09:28:16', 'admin', 'admin');
INSERT INTO `sys_job` VALUES (4, 'sysLogCleanTask', '系统日志清理', '每月清理两个月之前的系统操作日志，减少数据库存储压力', '0 0 2 1 * ?', 1800, 0, 0, 1, '2025-06-28 22:28:58', NULL, '2025-06-28 14:23:57', '2025-06-28 14:28:59', 'system', 'system');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `job_id` bigint(20) NOT NULL COMMENT '任务ID',
  `job_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '任务名称',
  `job_name_cn` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '任务中文名称',
  `status` tinyint(1) NOT NULL DEFAULT 0 COMMENT '执行状态：0-失败，1-成功',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
  `execute_time` int(10) NULL DEFAULT NULL COMMENT '执行时长（毫秒）',
  `error_message` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '错误信息',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_job_id`(`job_id`) USING BTREE COMMENT '任务ID索引',
  INDEX `idx_job_name`(`job_name`) USING BTREE COMMENT '任务名称索引',
  INDEX `idx_status`(`status`) USING BTREE COMMENT '状态索引',
  INDEX `idx_start_time`(`start_time`) USING BTREE COMMENT '开始时间索引'
) ENGINE = InnoDB AUTO_INCREMENT = 1480 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '定时任务执行日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------
INSERT INTO `sys_job_log` VALUES (1, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:37:00', '2025-06-27 16:37:03', 2911, NULL, '2025-06-27 16:37:04');
INSERT INTO `sys_job_log` VALUES (2, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:37:30', '2025-06-27 16:37:33', 2684, NULL, '2025-06-27 16:37:34');
INSERT INTO `sys_job_log` VALUES (3, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:38:00', '2025-06-27 16:38:03', 2684, NULL, '2025-06-27 16:38:04');
INSERT INTO `sys_job_log` VALUES (4, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:38:30', '2025-06-27 16:38:33', 2580, NULL, '2025-06-27 16:38:34');
INSERT INTO `sys_job_log` VALUES (5, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:39:00', '2025-06-27 16:39:03', 2582, NULL, '2025-06-27 16:39:04');
INSERT INTO `sys_job_log` VALUES (6, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:39:30', '2025-06-27 16:39:33', 2602, NULL, '2025-06-27 16:39:34');
INSERT INTO `sys_job_log` VALUES (7, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:40:00', '2025-06-27 16:40:03', 2566, NULL, '2025-06-27 16:40:03');
INSERT INTO `sys_job_log` VALUES (8, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:40:30', '2025-06-27 16:40:33', 2596, NULL, '2025-06-27 16:40:34');
INSERT INTO `sys_job_log` VALUES (9, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:41:00', '2025-06-27 16:41:02', 2421, NULL, '2025-06-27 16:41:03');
INSERT INTO `sys_job_log` VALUES (10, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:41:30', '2025-06-27 16:41:33', 2517, NULL, '2025-06-27 16:41:34');
INSERT INTO `sys_job_log` VALUES (11, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:42:00', '2025-06-27 16:42:03', 2681, NULL, '2025-06-27 16:42:04');
INSERT INTO `sys_job_log` VALUES (12, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:42:30', '2025-06-27 16:42:33', 2694, NULL, '2025-06-27 16:42:34');
INSERT INTO `sys_job_log` VALUES (13, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:43:00', '2025-06-27 16:43:03', 2666, NULL, '2025-06-27 16:43:04');
INSERT INTO `sys_job_log` VALUES (14, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:44:00', '2025-06-27 16:44:03', 2634, NULL, '2025-06-27 16:44:04');
INSERT INTO `sys_job_log` VALUES (15, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:44:30', '2025-06-27 16:44:33', 2632, NULL, '2025-06-27 16:44:34');
INSERT INTO `sys_job_log` VALUES (16, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:45:00', '2025-06-27 16:45:03', 2640, NULL, '2025-06-27 16:45:04');
INSERT INTO `sys_job_log` VALUES (17, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:45:30', '2025-06-27 16:45:33', 2659, NULL, '2025-06-27 16:45:34');
INSERT INTO `sys_job_log` VALUES (18, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:46:00', '2025-06-27 16:46:03', 2654, NULL, '2025-06-27 16:46:04');
INSERT INTO `sys_job_log` VALUES (19, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:46:30', '2025-06-27 16:46:33', 2657, NULL, '2025-06-27 16:46:34');
INSERT INTO `sys_job_log` VALUES (20, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:47:00', '2025-06-27 16:47:03', 2657, NULL, '2025-06-27 16:47:04');
INSERT INTO `sys_job_log` VALUES (21, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:47:30', '2025-06-27 16:47:33', 2657, NULL, '2025-06-27 16:47:34');
INSERT INTO `sys_job_log` VALUES (22, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:48:00', '2025-06-27 16:48:03', 2665, NULL, '2025-06-27 16:48:04');
INSERT INTO `sys_job_log` VALUES (23, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:48:30', '2025-06-27 16:48:33', 2737, NULL, '2025-06-27 16:48:34');
INSERT INTO `sys_job_log` VALUES (24, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:49:00', '2025-06-27 16:49:03', 2680, NULL, '2025-06-27 16:49:04');
INSERT INTO `sys_job_log` VALUES (25, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:49:30', '2025-06-27 16:49:33', 2667, NULL, '2025-06-27 16:49:34');
INSERT INTO `sys_job_log` VALUES (26, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:50:00', '2025-06-27 16:50:03', 2677, NULL, '2025-06-27 16:50:04');
INSERT INTO `sys_job_log` VALUES (27, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:50:30', '2025-06-27 16:50:33', 2671, NULL, '2025-06-27 16:50:34');
INSERT INTO `sys_job_log` VALUES (28, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:51:00', '2025-06-27 16:51:03', 2686, NULL, '2025-06-27 16:51:04');
INSERT INTO `sys_job_log` VALUES (29, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:51:30', '2025-06-27 16:51:33', 2684, NULL, '2025-06-27 16:51:34');
INSERT INTO `sys_job_log` VALUES (30, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:52:00', '2025-06-27 16:52:03', 2694, NULL, '2025-06-27 16:52:04');
INSERT INTO `sys_job_log` VALUES (31, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:52:30', '2025-06-27 16:52:33', 2579, NULL, '2025-06-27 16:52:34');
INSERT INTO `sys_job_log` VALUES (32, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:53:00', '2025-06-27 16:53:03', 2596, NULL, '2025-06-27 16:53:04');
INSERT INTO `sys_job_log` VALUES (33, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:53:30', '2025-06-27 16:53:33', 2600, NULL, '2025-06-27 16:53:34');
INSERT INTO `sys_job_log` VALUES (34, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:54:00', '2025-06-27 16:54:03', 2599, NULL, '2025-06-27 16:54:04');
INSERT INTO `sys_job_log` VALUES (35, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:54:30', '2025-06-27 16:54:33', 2592, NULL, '2025-06-27 16:54:34');
INSERT INTO `sys_job_log` VALUES (36, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:55:00', '2025-06-27 16:55:03', 2509, NULL, '2025-06-27 16:55:04');
INSERT INTO `sys_job_log` VALUES (37, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:55:30', '2025-06-27 16:55:33', 2627, NULL, '2025-06-27 16:55:34');
INSERT INTO `sys_job_log` VALUES (38, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:56:00', '2025-06-27 16:56:03', 2613, NULL, '2025-06-27 16:56:04');
INSERT INTO `sys_job_log` VALUES (39, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:56:30', '2025-06-27 16:56:33', 2667, NULL, '2025-06-27 16:56:34');
INSERT INTO `sys_job_log` VALUES (40, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:57:00', '2025-06-27 16:57:03', 2625, NULL, '2025-06-27 16:57:04');
INSERT INTO `sys_job_log` VALUES (41, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:57:30', '2025-06-27 16:57:33', 2634, NULL, '2025-06-27 16:57:34');
INSERT INTO `sys_job_log` VALUES (42, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:58:00', '2025-06-27 16:58:03', 2641, NULL, '2025-06-27 16:58:04');
INSERT INTO `sys_job_log` VALUES (43, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:58:30', '2025-06-27 16:58:33', 2636, NULL, '2025-06-27 16:58:34');
INSERT INTO `sys_job_log` VALUES (44, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:59:00', '2025-06-27 16:59:03', 2625, NULL, '2025-06-27 16:59:04');
INSERT INTO `sys_job_log` VALUES (45, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 16:59:30', '2025-06-27 16:59:33', 2644, NULL, '2025-06-27 16:59:34');
INSERT INTO `sys_job_log` VALUES (46, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:00:00', '2025-06-27 17:00:03', 2630, NULL, '2025-06-27 17:00:04');
INSERT INTO `sys_job_log` VALUES (47, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:00:30', '2025-06-27 17:00:33', 2648, NULL, '2025-06-27 17:00:34');
INSERT INTO `sys_job_log` VALUES (48, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:01:00', '2025-06-27 17:01:03', 2647, NULL, '2025-06-27 17:01:04');
INSERT INTO `sys_job_log` VALUES (49, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:01:30', '2025-06-27 17:01:33', 2658, NULL, '2025-06-27 17:01:34');
INSERT INTO `sys_job_log` VALUES (50, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:02:00', '2025-06-27 17:02:03', 2662, NULL, '2025-06-27 17:02:04');
INSERT INTO `sys_job_log` VALUES (51, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:02:30', '2025-06-27 17:02:33', 2664, NULL, '2025-06-27 17:02:34');
INSERT INTO `sys_job_log` VALUES (52, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:03:00', '2025-06-27 17:03:03', 2650, NULL, '2025-06-27 17:03:04');
INSERT INTO `sys_job_log` VALUES (53, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:03:30', '2025-06-27 17:03:33', 2766, NULL, '2025-06-27 17:03:34');
INSERT INTO `sys_job_log` VALUES (54, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:04:00', '2025-06-27 17:04:03', 2722, NULL, '2025-06-27 17:04:04');
INSERT INTO `sys_job_log` VALUES (55, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:04:30', '2025-06-27 17:04:33', 2680, NULL, '2025-06-27 17:04:34');
INSERT INTO `sys_job_log` VALUES (56, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:05:00', '2025-06-27 17:05:03', 2738, NULL, '2025-06-27 17:05:04');
INSERT INTO `sys_job_log` VALUES (57, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:05:30', '2025-06-27 17:05:33', 2682, NULL, '2025-06-27 17:05:34');
INSERT INTO `sys_job_log` VALUES (58, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:06:00', '2025-06-27 17:06:03', 2666, NULL, '2025-06-27 17:06:04');
INSERT INTO `sys_job_log` VALUES (59, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:06:30', '2025-06-27 17:06:33', 2575, NULL, '2025-06-27 17:06:34');
INSERT INTO `sys_job_log` VALUES (60, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:07:00', '2025-06-27 17:07:02', 2245, NULL, '2025-06-27 17:07:03');
INSERT INTO `sys_job_log` VALUES (61, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:07:30', '2025-06-27 17:07:33', 2697, NULL, '2025-06-27 17:07:34');
INSERT INTO `sys_job_log` VALUES (62, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:08:00', '2025-06-27 17:08:03', 2668, NULL, '2025-06-27 17:08:04');
INSERT INTO `sys_job_log` VALUES (63, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:08:30', '2025-06-27 17:08:32', 2289, NULL, '2025-06-27 17:08:33');
INSERT INTO `sys_job_log` VALUES (64, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:09:00', '2025-06-27 17:09:03', 2656, NULL, '2025-06-27 17:09:04');
INSERT INTO `sys_job_log` VALUES (65, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:09:30', '2025-06-27 17:09:33', 2648, NULL, '2025-06-27 17:09:34');
INSERT INTO `sys_job_log` VALUES (66, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:10:00', '2025-06-27 17:10:02', 2245, NULL, '2025-06-27 17:10:03');
INSERT INTO `sys_job_log` VALUES (67, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:10:30', '2025-06-27 17:10:33', 2609, NULL, '2025-06-27 17:10:34');
INSERT INTO `sys_job_log` VALUES (68, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:11:00', '2025-06-27 17:11:03', 2614, NULL, '2025-06-27 17:11:04');
INSERT INTO `sys_job_log` VALUES (69, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:11:30', '2025-06-27 17:11:33', 2619, NULL, '2025-06-27 17:11:34');
INSERT INTO `sys_job_log` VALUES (70, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:12:00', '2025-06-27 17:12:03', 2636, NULL, '2025-06-27 17:12:03');
INSERT INTO `sys_job_log` VALUES (71, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:12:30', '2025-06-27 17:12:33', 2526, NULL, '2025-06-27 17:12:33');
INSERT INTO `sys_job_log` VALUES (72, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:13:00', '2025-06-27 17:13:03', 2634, NULL, '2025-06-27 17:13:04');
INSERT INTO `sys_job_log` VALUES (73, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:13:30', '2025-06-27 17:13:33', 2626, NULL, '2025-06-27 17:13:34');
INSERT INTO `sys_job_log` VALUES (74, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:14:00', '2025-06-27 17:14:03', 2641, NULL, '2025-06-27 17:14:04');
INSERT INTO `sys_job_log` VALUES (75, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:14:30', '2025-06-27 17:14:33', 2629, NULL, '2025-06-27 17:14:34');
INSERT INTO `sys_job_log` VALUES (76, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:15:00', '2025-06-27 17:15:03', 2633, NULL, '2025-06-27 17:15:04');
INSERT INTO `sys_job_log` VALUES (77, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:15:30', '2025-06-27 17:15:33', 2642, NULL, '2025-06-27 17:15:34');
INSERT INTO `sys_job_log` VALUES (78, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:16:00', '2025-06-27 17:16:03', 2656, NULL, '2025-06-27 17:16:04');
INSERT INTO `sys_job_log` VALUES (79, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:16:30', '2025-06-27 17:16:32', 2449, NULL, '2025-06-27 17:16:34');
INSERT INTO `sys_job_log` VALUES (80, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:17:00', '2025-06-27 17:17:03', 2543, NULL, '2025-06-27 17:17:04');
INSERT INTO `sys_job_log` VALUES (81, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:17:30', '2025-06-27 17:17:33', 2555, NULL, '2025-06-27 17:17:34');
INSERT INTO `sys_job_log` VALUES (82, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:18:00', '2025-06-27 17:18:03', 2702, NULL, '2025-06-27 17:18:04');
INSERT INTO `sys_job_log` VALUES (83, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:18:30', '2025-06-27 17:18:33', 2561, NULL, '2025-06-27 17:18:34');
INSERT INTO `sys_job_log` VALUES (84, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:19:00', '2025-06-27 17:19:03', 2727, NULL, '2025-06-27 17:19:04');
INSERT INTO `sys_job_log` VALUES (85, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:19:30', '2025-06-27 17:19:33', 2679, NULL, '2025-06-27 17:19:34');
INSERT INTO `sys_job_log` VALUES (86, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:20:00', '2025-06-27 17:20:03', 2771, NULL, '2025-06-27 17:20:04');
INSERT INTO `sys_job_log` VALUES (87, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:20:30', '2025-06-27 17:20:32', 2370, NULL, '2025-06-27 17:20:33');
INSERT INTO `sys_job_log` VALUES (88, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:21:00', '2025-06-27 17:21:03', 2586, NULL, '2025-06-27 17:21:04');
INSERT INTO `sys_job_log` VALUES (89, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:21:30', '2025-06-27 17:21:33', 2585, NULL, '2025-06-27 17:21:34');
INSERT INTO `sys_job_log` VALUES (90, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:22:00', '2025-06-27 17:22:03', 2785, NULL, '2025-06-27 17:22:04');
INSERT INTO `sys_job_log` VALUES (91, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:22:30', '2025-06-27 17:22:33', 2695, NULL, '2025-06-27 17:22:34');
INSERT INTO `sys_job_log` VALUES (92, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:23:00', '2025-06-27 17:23:03', 2487, NULL, '2025-06-27 17:23:03');
INSERT INTO `sys_job_log` VALUES (93, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:23:30', '2025-06-27 17:23:33', 2602, NULL, '2025-06-27 17:23:33');
INSERT INTO `sys_job_log` VALUES (94, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:24:00', '2025-06-27 17:24:02', 2492, NULL, '2025-06-27 17:24:04');
INSERT INTO `sys_job_log` VALUES (95, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:24:30', '2025-06-27 17:24:33', 2508, NULL, '2025-06-27 17:24:33');
INSERT INTO `sys_job_log` VALUES (96, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:25:00', '2025-06-27 17:25:03', 2502, NULL, '2025-06-27 17:25:03');
INSERT INTO `sys_job_log` VALUES (97, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:25:30', '2025-06-27 17:25:33', 2499, NULL, '2025-06-27 17:25:34');
INSERT INTO `sys_job_log` VALUES (98, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:26:00', '2025-06-27 17:26:03', 2608, NULL, '2025-06-27 17:26:04');
INSERT INTO `sys_job_log` VALUES (99, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:26:30', '2025-06-27 17:26:32', 2409, NULL, '2025-06-27 17:26:33');
INSERT INTO `sys_job_log` VALUES (100, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:27:00', '2025-06-27 17:27:03', 2628, NULL, '2025-06-27 17:27:03');
INSERT INTO `sys_job_log` VALUES (101, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:27:30', '2025-06-27 17:27:33', 2556, NULL, '2025-06-27 17:27:33');
INSERT INTO `sys_job_log` VALUES (102, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:28:00', '2025-06-27 17:28:03', 2622, NULL, '2025-06-27 17:28:04');
INSERT INTO `sys_job_log` VALUES (103, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:28:30', '2025-06-27 17:28:33', 2636, NULL, '2025-06-27 17:28:34');
INSERT INTO `sys_job_log` VALUES (104, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:29:00', '2025-06-27 17:29:03', 2642, NULL, '2025-06-27 17:29:04');
INSERT INTO `sys_job_log` VALUES (105, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:29:30', '2025-06-27 17:29:33', 2643, NULL, '2025-06-27 17:29:34');
INSERT INTO `sys_job_log` VALUES (106, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:30:00', '2025-06-27 17:30:03', 2630, NULL, '2025-06-27 17:30:04');
INSERT INTO `sys_job_log` VALUES (107, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:30:30', '2025-06-27 17:30:33', 2542, NULL, '2025-06-27 17:30:34');
INSERT INTO `sys_job_log` VALUES (108, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:31:00', '2025-06-27 17:31:03', 2637, NULL, '2025-06-27 17:31:04');
INSERT INTO `sys_job_log` VALUES (109, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:31:30', '2025-06-27 17:31:33', 2642, NULL, '2025-06-27 17:31:34');
INSERT INTO `sys_job_log` VALUES (110, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:32:00', '2025-06-27 17:32:03', 2666, NULL, '2025-06-27 17:32:04');
INSERT INTO `sys_job_log` VALUES (111, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:32:30', '2025-06-27 17:32:33', 2657, NULL, '2025-06-27 17:32:34');
INSERT INTO `sys_job_log` VALUES (112, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:33:00', '2025-06-27 17:33:03', 2653, NULL, '2025-06-27 17:33:04');
INSERT INTO `sys_job_log` VALUES (113, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:33:30', '2025-06-27 17:33:33', 2664, NULL, '2025-06-27 17:33:34');
INSERT INTO `sys_job_log` VALUES (114, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:34:00', '2025-06-27 17:34:03', 2568, NULL, '2025-06-27 17:34:04');
INSERT INTO `sys_job_log` VALUES (115, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:34:30', '2025-06-27 17:34:32', 2466, NULL, '2025-06-27 17:34:34');
INSERT INTO `sys_job_log` VALUES (116, 2, 'logCleanTask', '日志清理任务', 1, '2025-06-27 17:34:37', '2025-06-27 17:34:38', 1124, NULL, '2025-06-27 17:34:39');
INSERT INTO `sys_job_log` VALUES (117, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:35:00', '2025-06-27 17:35:03', 2734, NULL, '2025-06-27 17:35:04');
INSERT INTO `sys_job_log` VALUES (118, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:35:30', '2025-06-27 17:35:33', 2683, NULL, '2025-06-27 17:35:34');
INSERT INTO `sys_job_log` VALUES (119, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:36:00', '2025-06-27 17:36:03', 2680, NULL, '2025-06-27 17:36:04');
INSERT INTO `sys_job_log` VALUES (120, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:36:30', '2025-06-27 17:36:33', 2687, NULL, '2025-06-27 17:36:34');
INSERT INTO `sys_job_log` VALUES (121, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:37:00', '2025-06-27 17:37:03', 2588, NULL, '2025-06-27 17:37:04');
INSERT INTO `sys_job_log` VALUES (122, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:37:30', '2025-06-27 17:37:33', 2586, NULL, '2025-06-27 17:37:34');
INSERT INTO `sys_job_log` VALUES (123, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:38:00', '2025-06-27 17:38:03', 2598, NULL, '2025-06-27 17:38:04');
INSERT INTO `sys_job_log` VALUES (124, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:38:30', '2025-06-27 17:38:33', 2595, NULL, '2025-06-27 17:38:34');
INSERT INTO `sys_job_log` VALUES (125, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:39:00', '2025-06-27 17:39:03', 2504, NULL, '2025-06-27 17:39:04');
INSERT INTO `sys_job_log` VALUES (126, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:39:30', '2025-06-27 17:39:33', 2597, NULL, '2025-06-27 17:39:34');
INSERT INTO `sys_job_log` VALUES (127, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:40:00', '2025-06-27 17:40:03', 2518, NULL, '2025-06-27 17:40:04');
INSERT INTO `sys_job_log` VALUES (128, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:40:30', '2025-06-27 17:40:33', 2496, NULL, '2025-06-27 17:40:34');
INSERT INTO `sys_job_log` VALUES (129, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:41:00', '2025-06-27 17:41:03', 2509, NULL, '2025-06-27 17:41:04');
INSERT INTO `sys_job_log` VALUES (130, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:41:30', '2025-06-27 17:41:32', 2410, NULL, '2025-06-27 17:41:33');
INSERT INTO `sys_job_log` VALUES (131, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:42:00', '2025-06-27 17:42:03', 2626, NULL, '2025-06-27 17:42:04');
INSERT INTO `sys_job_log` VALUES (132, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:42:30', '2025-06-27 17:42:33', 2523, NULL, '2025-06-27 17:42:34');
INSERT INTO `sys_job_log` VALUES (133, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:43:00', '2025-06-27 17:43:03', 2618, NULL, '2025-06-27 17:43:04');
INSERT INTO `sys_job_log` VALUES (134, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:43:30', '2025-06-27 17:43:33', 2628, NULL, '2025-06-27 17:43:34');
INSERT INTO `sys_job_log` VALUES (135, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:44:00', '2025-06-27 17:44:03', 2530, NULL, '2025-06-27 17:44:04');
INSERT INTO `sys_job_log` VALUES (136, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:44:30', '2025-06-27 17:44:33', 2633, NULL, '2025-06-27 17:44:34');
INSERT INTO `sys_job_log` VALUES (137, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:45:00', '2025-06-27 17:45:03', 2538, NULL, '2025-06-27 17:45:03');
INSERT INTO `sys_job_log` VALUES (138, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:45:30', '2025-06-27 17:45:33', 2647, NULL, '2025-06-27 17:45:34');
INSERT INTO `sys_job_log` VALUES (139, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:46:30', '2025-06-27 17:46:33', 2693, NULL, '2025-06-27 17:46:34');
INSERT INTO `sys_job_log` VALUES (140, 2, 'logCleanTask', '日志清理任务', 1, '2025-06-27 17:46:40', '2025-06-27 17:46:41', 1128, NULL, '2025-06-27 17:46:42');
INSERT INTO `sys_job_log` VALUES (141, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:47:00', '2025-06-27 17:47:03', 2720, NULL, '2025-06-27 17:47:04');
INSERT INTO `sys_job_log` VALUES (142, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:47:30', '2025-06-27 17:47:33', 2651, NULL, '2025-06-27 17:47:34');
INSERT INTO `sys_job_log` VALUES (143, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:48:00', '2025-06-27 17:48:03', 2654, NULL, '2025-06-27 17:48:04');
INSERT INTO `sys_job_log` VALUES (144, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:48:30', '2025-06-27 17:48:33', 2550, NULL, '2025-06-27 17:48:34');
INSERT INTO `sys_job_log` VALUES (145, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:49:00', '2025-06-27 17:49:03', 2839, NULL, '2025-06-27 17:49:04');
INSERT INTO `sys_job_log` VALUES (146, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:49:30', '2025-06-27 17:49:33', 2742, NULL, '2025-06-27 17:49:34');
INSERT INTO `sys_job_log` VALUES (147, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:50:00', '2025-06-27 17:50:03', 2680, NULL, '2025-06-27 17:50:04');
INSERT INTO `sys_job_log` VALUES (148, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:50:30', '2025-06-27 17:50:33', 2689, NULL, '2025-06-27 17:50:34');
INSERT INTO `sys_job_log` VALUES (149, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:51:00', '2025-06-27 17:51:03', 2693, NULL, '2025-06-27 17:51:04');
INSERT INTO `sys_job_log` VALUES (150, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:51:30', '2025-06-27 17:51:33', 2688, NULL, '2025-06-27 17:51:34');
INSERT INTO `sys_job_log` VALUES (151, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:52:30', '2025-06-27 17:52:33', 2680, NULL, '2025-06-27 17:52:34');
INSERT INTO `sys_job_log` VALUES (152, 2, 'logCleanTask', '日志清理任务', 1, '2025-06-27 17:52:32', '2025-06-27 17:52:33', 1154, NULL, '2025-06-27 17:52:34');
INSERT INTO `sys_job_log` VALUES (153, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:53:00', '2025-06-27 17:53:02', 2477, NULL, '2025-06-27 17:53:04');
INSERT INTO `sys_job_log` VALUES (154, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:53:30', '2025-06-27 17:53:32', 2493, NULL, '2025-06-27 17:53:34');
INSERT INTO `sys_job_log` VALUES (155, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:54:00', '2025-06-27 17:54:03', 2600, NULL, '2025-06-27 17:54:04');
INSERT INTO `sys_job_log` VALUES (156, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:54:30', '2025-06-27 17:54:33', 2594, NULL, '2025-06-27 17:54:34');
INSERT INTO `sys_job_log` VALUES (157, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:55:00', '2025-06-27 17:55:03', 2497, NULL, '2025-06-27 17:55:04');
INSERT INTO `sys_job_log` VALUES (158, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:55:30', '2025-06-27 17:55:33', 2602, NULL, '2025-06-27 17:55:34');
INSERT INTO `sys_job_log` VALUES (159, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:56:00', '2025-06-27 17:56:03', 2510, NULL, '2025-06-27 17:56:04');
INSERT INTO `sys_job_log` VALUES (160, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:56:30', '2025-06-27 17:56:33', 2517, NULL, '2025-06-27 17:56:34');
INSERT INTO `sys_job_log` VALUES (161, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:57:00', '2025-06-27 17:57:03', 2527, NULL, '2025-06-27 17:57:04');
INSERT INTO `sys_job_log` VALUES (162, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:57:30', '2025-06-27 17:57:33', 2568, NULL, '2025-06-27 17:57:34');
INSERT INTO `sys_job_log` VALUES (163, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:58:00', '2025-06-27 17:58:03', 2628, NULL, '2025-06-27 17:58:04');
INSERT INTO `sys_job_log` VALUES (164, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:58:30', '2025-06-27 17:58:33', 2579, NULL, '2025-06-27 17:58:33');
INSERT INTO `sys_job_log` VALUES (165, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:59:00', '2025-06-27 17:59:03', 2632, NULL, '2025-06-27 17:59:04');
INSERT INTO `sys_job_log` VALUES (166, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 17:59:30', '2025-06-27 17:59:33', 2636, NULL, '2025-06-27 17:59:34');
INSERT INTO `sys_job_log` VALUES (167, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:00:00', '2025-06-27 18:00:03', 2632, NULL, '2025-06-27 18:00:04');
INSERT INTO `sys_job_log` VALUES (168, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:00:30', '2025-06-27 18:00:33', 2653, NULL, '2025-06-27 18:00:34');
INSERT INTO `sys_job_log` VALUES (169, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:01:00', '2025-06-27 18:01:02', 2429, NULL, '2025-06-27 18:01:04');
INSERT INTO `sys_job_log` VALUES (170, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:01:30', '2025-06-27 18:01:32', 2446, NULL, '2025-06-27 18:01:34');
INSERT INTO `sys_job_log` VALUES (171, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:02:00', '2025-06-27 18:02:03', 2552, NULL, '2025-06-27 18:02:03');
INSERT INTO `sys_job_log` VALUES (172, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:02:30', '2025-06-27 18:02:33', 2705, NULL, '2025-06-27 18:02:34');
INSERT INTO `sys_job_log` VALUES (173, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:03:00', '2025-06-27 18:03:03', 2666, NULL, '2025-06-27 18:03:04');
INSERT INTO `sys_job_log` VALUES (174, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:03:30', '2025-06-27 18:03:33', 2557, NULL, '2025-06-27 18:03:34');
INSERT INTO `sys_job_log` VALUES (175, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:04:00', '2025-06-27 18:04:02', 2455, NULL, '2025-06-27 18:04:03');
INSERT INTO `sys_job_log` VALUES (176, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:04:30', '2025-06-27 18:04:32', 2485, NULL, '2025-06-27 18:04:33');
INSERT INTO `sys_job_log` VALUES (177, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:05:00', '2025-06-27 18:05:03', 2674, NULL, '2025-06-27 18:05:04');
INSERT INTO `sys_job_log` VALUES (178, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:05:30', '2025-06-27 18:05:32', 2475, NULL, '2025-06-27 18:05:34');
INSERT INTO `sys_job_log` VALUES (179, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:06:00', '2025-06-27 18:06:03', 2555, NULL, '2025-06-27 18:06:04');
INSERT INTO `sys_job_log` VALUES (180, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:06:30', '2025-06-27 18:06:33', 2573, NULL, '2025-06-27 18:06:34');
INSERT INTO `sys_job_log` VALUES (181, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:07:00', '2025-06-27 18:07:03', 2587, NULL, '2025-06-27 18:07:04');
INSERT INTO `sys_job_log` VALUES (182, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:07:30', '2025-06-27 18:07:33', 2588, NULL, '2025-06-27 18:07:34');
INSERT INTO `sys_job_log` VALUES (183, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:08:00', '2025-06-27 18:08:03', 2690, NULL, '2025-06-27 18:08:04');
INSERT INTO `sys_job_log` VALUES (184, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:08:30', '2025-06-27 18:08:33', 2605, NULL, '2025-06-27 18:08:34');
INSERT INTO `sys_job_log` VALUES (185, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:09:00', '2025-06-27 18:09:03', 2492, NULL, '2025-06-27 18:09:04');
INSERT INTO `sys_job_log` VALUES (186, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:09:30', '2025-06-27 18:09:32', 2401, NULL, '2025-06-27 18:09:33');
INSERT INTO `sys_job_log` VALUES (187, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:10:00', '2025-06-27 18:10:03', 2503, NULL, '2025-06-27 18:10:04');
INSERT INTO `sys_job_log` VALUES (188, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:10:30', '2025-06-27 18:10:32', 2413, NULL, '2025-06-27 18:10:33');
INSERT INTO `sys_job_log` VALUES (189, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:11:00', '2025-06-27 18:11:02', 2409, NULL, '2025-06-27 18:11:04');
INSERT INTO `sys_job_log` VALUES (190, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:11:30', '2025-06-27 18:11:33', 2729, NULL, '2025-06-27 18:11:34');
INSERT INTO `sys_job_log` VALUES (191, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:12:00', '2025-06-27 18:12:03', 2623, NULL, '2025-06-27 18:12:04');
INSERT INTO `sys_job_log` VALUES (192, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:12:30', '2025-06-27 18:12:33', 2628, NULL, '2025-06-27 18:12:34');
INSERT INTO `sys_job_log` VALUES (193, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:13:00', '2025-06-27 18:13:02', 2381, NULL, '2025-06-27 18:13:03');
INSERT INTO `sys_job_log` VALUES (194, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:13:30', '2025-06-27 18:13:33', 2528, NULL, '2025-06-27 18:13:34');
INSERT INTO `sys_job_log` VALUES (195, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:14:00', '2025-06-27 18:14:03', 2629, NULL, '2025-06-27 18:14:04');
INSERT INTO `sys_job_log` VALUES (196, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:14:30', '2025-06-27 18:14:33', 2640, NULL, '2025-06-27 18:14:34');
INSERT INTO `sys_job_log` VALUES (197, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:15:30', '2025-06-27 18:15:33', 2656, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:15:33');
INSERT INTO `sys_job_log` VALUES (198, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:16:00', '2025-06-27 18:16:03', 2540, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:16:03');
INSERT INTO `sys_job_log` VALUES (199, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:16:30', '2025-06-27 18:16:33', 2643, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:16:33');
INSERT INTO `sys_job_log` VALUES (200, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:17:00', '2025-06-27 18:17:03', 2653, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:17:03');
INSERT INTO `sys_job_log` VALUES (201, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:17:30', '2025-06-27 18:17:33', 2656, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:17:33');
INSERT INTO `sys_job_log` VALUES (202, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:18:00', '2025-06-27 18:18:03', 2718, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:18:03');
INSERT INTO `sys_job_log` VALUES (203, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:18:30', '2025-06-27 18:18:33', 2662, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:18:33');
INSERT INTO `sys_job_log` VALUES (204, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:19:00', '2025-06-27 18:19:03', 2769, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:19:03');
INSERT INTO `sys_job_log` VALUES (205, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:19:30', '2025-06-27 18:19:33', 2674, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:19:33');
INSERT INTO `sys_job_log` VALUES (206, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:20:00', '2025-06-27 18:20:03', 2669, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:20:03');
INSERT INTO `sys_job_log` VALUES (207, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:20:30', '2025-06-27 18:20:33', 2669, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:20:33');
INSERT INTO `sys_job_log` VALUES (208, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:21:00', '2025-06-27 18:21:03', 2565, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:21:03');
INSERT INTO `sys_job_log` VALUES (209, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:21:30', '2025-06-27 18:21:33', 2583, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:21:33');
INSERT INTO `sys_job_log` VALUES (210, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:22:00', '2025-06-27 18:22:02', 2479, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:22:03');
INSERT INTO `sys_job_log` VALUES (211, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:22:30', '2025-06-27 18:22:33', 2597, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:22:33');
INSERT INTO `sys_job_log` VALUES (212, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:23:00', '2025-06-27 18:23:03', 2592, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:23:03');
INSERT INTO `sys_job_log` VALUES (213, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:23:30', '2025-06-27 18:23:33', 2590, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:23:33');
INSERT INTO `sys_job_log` VALUES (214, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:24:00', '2025-06-27 18:24:03', 2597, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:24:03');
INSERT INTO `sys_job_log` VALUES (215, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:24:30', '2025-06-27 18:24:33', 2602, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:24:33');
INSERT INTO `sys_job_log` VALUES (216, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:25:00', '2025-06-27 18:25:03', 2605, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:25:03');
INSERT INTO `sys_job_log` VALUES (217, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:25:30', '2025-06-27 18:25:33', 2608, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:25:33');
INSERT INTO `sys_job_log` VALUES (218, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-27 18:26:00', '2025-06-27 18:26:03', 2508, '任务执行超时，已强制停止。超时时间：2秒', '2025-06-27 18:26:03');
INSERT INTO `sys_job_log` VALUES (219, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:26:30', '2025-06-27 18:26:33', 2616, NULL, '2025-06-27 18:26:34');
INSERT INTO `sys_job_log` VALUES (220, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:27:00', '2025-06-27 18:27:03', 2631, NULL, '2025-06-27 18:27:04');
INSERT INTO `sys_job_log` VALUES (221, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:27:30', '2025-06-27 18:27:33', 2609, NULL, '2025-06-27 18:27:34');
INSERT INTO `sys_job_log` VALUES (222, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:28:00', '2025-06-27 18:28:03', 2621, NULL, '2025-06-27 18:28:04');
INSERT INTO `sys_job_log` VALUES (223, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:28:30', '2025-06-27 18:28:33', 2634, NULL, '2025-06-27 18:28:34');
INSERT INTO `sys_job_log` VALUES (224, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:29:00', '2025-06-27 18:29:03', 2573, NULL, '2025-06-27 18:29:04');
INSERT INTO `sys_job_log` VALUES (225, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:29:30', '2025-06-27 18:29:33', 2639, NULL, '2025-06-27 18:29:34');
INSERT INTO `sys_job_log` VALUES (226, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:30:00', '2025-06-27 18:30:03', 2634, NULL, '2025-06-27 18:30:04');
INSERT INTO `sys_job_log` VALUES (227, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:30:30', '2025-06-27 18:30:33', 2616, NULL, '2025-06-27 18:30:34');
INSERT INTO `sys_job_log` VALUES (228, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:31:00', '2025-06-27 18:31:03', 2542, NULL, '2025-06-27 18:31:04');
INSERT INTO `sys_job_log` VALUES (229, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:31:30', '2025-06-27 18:31:33', 2502, NULL, '2025-06-27 18:31:34');
INSERT INTO `sys_job_log` VALUES (230, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:32:00', '2025-06-27 18:32:03', 2648, NULL, '2025-06-27 18:32:04');
INSERT INTO `sys_job_log` VALUES (231, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:32:30', '2025-06-27 18:32:33', 2660, NULL, '2025-06-27 18:32:34');
INSERT INTO `sys_job_log` VALUES (232, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:33:00', '2025-06-27 18:33:03', 2561, NULL, '2025-06-27 18:33:04');
INSERT INTO `sys_job_log` VALUES (233, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:33:30', '2025-06-27 18:33:33', 2559, NULL, '2025-06-27 18:33:34');
INSERT INTO `sys_job_log` VALUES (234, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:34:00', '2025-06-27 18:34:03', 2564, NULL, '2025-06-27 18:34:04');
INSERT INTO `sys_job_log` VALUES (235, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:34:30', '2025-06-27 18:34:33', 2677, NULL, '2025-06-27 18:34:34');
INSERT INTO `sys_job_log` VALUES (236, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:35:00', '2025-06-27 18:35:03', 2669, NULL, '2025-06-27 18:35:04');
INSERT INTO `sys_job_log` VALUES (237, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:35:30', '2025-06-27 18:35:33', 2668, NULL, '2025-06-27 18:35:34');
INSERT INTO `sys_job_log` VALUES (238, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:36:00', '2025-06-27 18:36:03', 2678, NULL, '2025-06-27 18:36:04');
INSERT INTO `sys_job_log` VALUES (239, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:36:30', '2025-06-27 18:36:32', 2477, NULL, '2025-06-27 18:36:34');
INSERT INTO `sys_job_log` VALUES (240, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:37:00', '2025-06-27 18:37:03', 2680, NULL, '2025-06-27 18:37:04');
INSERT INTO `sys_job_log` VALUES (241, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:37:30', '2025-06-27 18:37:33', 2579, NULL, '2025-06-27 18:37:34');
INSERT INTO `sys_job_log` VALUES (242, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:38:00', '2025-06-27 18:38:03', 2590, NULL, '2025-06-27 18:38:04');
INSERT INTO `sys_job_log` VALUES (243, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:38:30', '2025-06-27 18:38:33', 2591, NULL, '2025-06-27 18:38:34');
INSERT INTO `sys_job_log` VALUES (244, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:39:00', '2025-06-27 18:39:03', 2529, NULL, '2025-06-27 18:39:04');
INSERT INTO `sys_job_log` VALUES (245, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:39:30', '2025-06-27 18:39:33', 2508, NULL, '2025-06-27 18:39:34');
INSERT INTO `sys_job_log` VALUES (246, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:40:00', '2025-06-27 18:40:03', 2606, NULL, '2025-06-27 18:40:04');
INSERT INTO `sys_job_log` VALUES (247, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:40:30', '2025-06-27 18:40:33', 2505, NULL, '2025-06-27 18:40:34');
INSERT INTO `sys_job_log` VALUES (248, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:41:00', '2025-06-27 18:41:03', 2609, NULL, '2025-06-27 18:41:04');
INSERT INTO `sys_job_log` VALUES (249, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:41:30', '2025-06-27 18:41:33', 2524, NULL, '2025-06-27 18:41:33');
INSERT INTO `sys_job_log` VALUES (250, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:42:00', '2025-06-27 18:42:03', 2589, NULL, '2025-06-27 18:42:03');
INSERT INTO `sys_job_log` VALUES (251, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:42:30', '2025-06-27 18:42:33', 2624, NULL, '2025-06-27 18:42:34');
INSERT INTO `sys_job_log` VALUES (252, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:43:00', '2025-06-27 18:43:03', 2532, NULL, '2025-06-27 18:43:04');
INSERT INTO `sys_job_log` VALUES (253, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:43:30', '2025-06-27 18:43:33', 2617, NULL, '2025-06-27 18:43:34');
INSERT INTO `sys_job_log` VALUES (254, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:44:00', '2025-06-27 18:44:03', 2633, NULL, '2025-06-27 18:44:04');
INSERT INTO `sys_job_log` VALUES (255, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:44:30', '2025-06-27 18:44:33', 2634, NULL, '2025-06-27 18:44:34');
INSERT INTO `sys_job_log` VALUES (256, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:45:00', '2025-06-27 18:45:03', 2706, NULL, '2025-06-27 18:45:04');
INSERT INTO `sys_job_log` VALUES (257, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:45:30', '2025-06-27 18:45:33', 2653, NULL, '2025-06-27 18:45:34');
INSERT INTO `sys_job_log` VALUES (258, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:46:00', '2025-06-27 18:46:03', 2642, NULL, '2025-06-27 18:46:04');
INSERT INTO `sys_job_log` VALUES (259, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:46:30', '2025-06-27 18:46:33', 2647, NULL, '2025-06-27 18:46:34');
INSERT INTO `sys_job_log` VALUES (260, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:47:00', '2025-06-27 18:47:03', 2551, NULL, '2025-06-27 18:47:04');
INSERT INTO `sys_job_log` VALUES (261, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:47:30', '2025-06-27 18:47:32', 2280, NULL, '2025-06-27 18:47:33');
INSERT INTO `sys_job_log` VALUES (262, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:48:00', '2025-06-27 18:48:03', 2651, NULL, '2025-06-27 18:48:04');
INSERT INTO `sys_job_log` VALUES (263, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:48:30', '2025-06-27 18:48:33', 2560, NULL, '2025-06-27 18:48:34');
INSERT INTO `sys_job_log` VALUES (264, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:49:00', '2025-06-27 18:49:03', 2661, NULL, '2025-06-27 18:49:04');
INSERT INTO `sys_job_log` VALUES (265, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:49:30', '2025-06-27 18:49:33', 2572, NULL, '2025-06-27 18:49:34');
INSERT INTO `sys_job_log` VALUES (266, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:50:00', '2025-06-27 18:50:03', 2577, NULL, '2025-06-27 18:50:04');
INSERT INTO `sys_job_log` VALUES (267, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:50:30', '2025-06-27 18:50:33', 2682, NULL, '2025-06-27 18:50:34');
INSERT INTO `sys_job_log` VALUES (268, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:51:00', '2025-06-27 18:51:03', 2586, NULL, '2025-06-27 18:51:04');
INSERT INTO `sys_job_log` VALUES (269, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:51:30', '2025-06-27 18:51:33', 2683, NULL, '2025-06-27 18:51:34');
INSERT INTO `sys_job_log` VALUES (270, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:52:00', '2025-06-27 18:52:03', 2584, NULL, '2025-06-27 18:52:03');
INSERT INTO `sys_job_log` VALUES (271, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:52:30', '2025-06-27 18:52:32', 2384, NULL, '2025-06-27 18:52:33');
INSERT INTO `sys_job_log` VALUES (272, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:53:00', '2025-06-27 18:53:02', 2242, NULL, '2025-06-27 18:53:03');
INSERT INTO `sys_job_log` VALUES (273, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:53:30', '2025-06-27 18:53:32', 2350, NULL, '2025-06-27 18:53:33');
INSERT INTO `sys_job_log` VALUES (274, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:54:00', '2025-06-27 18:54:03', 2561, NULL, '2025-06-27 18:54:03');
INSERT INTO `sys_job_log` VALUES (275, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:54:30', '2025-06-27 18:54:32', 2385, NULL, '2025-06-27 18:54:33');
INSERT INTO `sys_job_log` VALUES (276, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:55:00', '2025-06-27 18:55:02', 2368, NULL, '2025-06-27 18:55:03');
INSERT INTO `sys_job_log` VALUES (277, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:55:30', '2025-06-27 18:55:32', 2401, NULL, '2025-06-27 18:55:34');
INSERT INTO `sys_job_log` VALUES (278, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:56:00', '2025-06-27 18:56:03', 2508, NULL, '2025-06-27 18:56:04');
INSERT INTO `sys_job_log` VALUES (279, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:56:30', '2025-06-27 18:56:33', 2608, NULL, '2025-06-27 18:56:34');
INSERT INTO `sys_job_log` VALUES (280, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:57:00', '2025-06-27 18:57:03', 2669, NULL, '2025-06-27 18:57:04');
INSERT INTO `sys_job_log` VALUES (281, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:57:30', '2025-06-27 18:57:33', 2672, NULL, '2025-06-27 18:57:34');
INSERT INTO `sys_job_log` VALUES (282, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:58:00', '2025-06-27 18:58:03', 2730, NULL, '2025-06-27 18:58:04');
INSERT INTO `sys_job_log` VALUES (283, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:58:30', '2025-06-27 18:58:33', 2636, NULL, '2025-06-27 18:58:34');
INSERT INTO `sys_job_log` VALUES (284, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:59:00', '2025-06-27 18:59:03', 2638, NULL, '2025-06-27 18:59:04');
INSERT INTO `sys_job_log` VALUES (285, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 18:59:30', '2025-06-27 18:59:32', 2481, NULL, '2025-06-27 18:59:34');
INSERT INTO `sys_job_log` VALUES (286, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:00:00', '2025-06-27 19:00:03', 2631, NULL, '2025-06-27 19:00:04');
INSERT INTO `sys_job_log` VALUES (287, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:00:30', '2025-06-27 19:00:33', 2632, NULL, '2025-06-27 19:00:33');
INSERT INTO `sys_job_log` VALUES (288, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:01:00', '2025-06-27 19:01:03', 2634, NULL, '2025-06-27 19:01:04');
INSERT INTO `sys_job_log` VALUES (289, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:01:30', '2025-06-27 19:01:33', 2650, NULL, '2025-06-27 19:01:34');
INSERT INTO `sys_job_log` VALUES (290, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:02:00', '2025-06-27 19:02:03', 2653, NULL, '2025-06-27 19:02:04');
INSERT INTO `sys_job_log` VALUES (291, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:02:30', '2025-06-27 19:02:33', 2664, NULL, '2025-06-27 19:02:34');
INSERT INTO `sys_job_log` VALUES (292, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:03:00', '2025-06-27 19:03:03', 2552, NULL, '2025-06-27 19:03:04');
INSERT INTO `sys_job_log` VALUES (293, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:03:30', '2025-06-27 19:03:33', 2660, NULL, '2025-06-27 19:03:34');
INSERT INTO `sys_job_log` VALUES (294, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:04:00', '2025-06-27 19:04:03', 2667, NULL, '2025-06-27 19:04:04');
INSERT INTO `sys_job_log` VALUES (295, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:04:30', '2025-06-27 19:04:32', 2249, NULL, '2025-06-27 19:04:33');
INSERT INTO `sys_job_log` VALUES (296, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:05:00', '2025-06-27 19:05:03', 2681, NULL, '2025-06-27 19:05:04');
INSERT INTO `sys_job_log` VALUES (297, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:05:30', '2025-06-27 19:05:33', 2577, NULL, '2025-06-27 19:05:34');
INSERT INTO `sys_job_log` VALUES (298, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:06:00', '2025-06-27 19:06:03', 2600, NULL, '2025-06-27 19:06:04');
INSERT INTO `sys_job_log` VALUES (299, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:06:30', '2025-06-27 19:06:33', 2542, NULL, '2025-06-27 19:06:34');
INSERT INTO `sys_job_log` VALUES (300, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:07:00', '2025-06-27 19:07:02', 2248, NULL, '2025-06-27 19:07:04');
INSERT INTO `sys_job_log` VALUES (301, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:07:30', '2025-06-27 19:07:32', 2253, NULL, '2025-06-27 19:07:33');
INSERT INTO `sys_job_log` VALUES (302, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:08:00', '2025-06-27 19:08:02', 2492, NULL, '2025-06-27 19:08:03');
INSERT INTO `sys_job_log` VALUES (303, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:08:30', '2025-06-27 19:08:33', 2581, NULL, '2025-06-27 19:08:33');
INSERT INTO `sys_job_log` VALUES (304, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:09:00', '2025-06-27 19:09:03', 2646, NULL, '2025-06-27 19:09:04');
INSERT INTO `sys_job_log` VALUES (305, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:09:30', '2025-06-27 19:09:33', 2789, NULL, '2025-06-27 19:09:34');
INSERT INTO `sys_job_log` VALUES (306, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:10:00', '2025-06-27 19:10:03', 2601, NULL, '2025-06-27 19:10:04');
INSERT INTO `sys_job_log` VALUES (307, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:10:30', '2025-06-27 19:10:33', 2660, NULL, '2025-06-27 19:10:34');
INSERT INTO `sys_job_log` VALUES (308, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:11:00', '2025-06-27 19:11:03', 2505, NULL, '2025-06-27 19:11:04');
INSERT INTO `sys_job_log` VALUES (309, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:11:30', '2025-06-27 19:11:33', 2653, NULL, '2025-06-27 19:11:34');
INSERT INTO `sys_job_log` VALUES (310, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:12:00', '2025-06-27 19:12:03', 2674, NULL, '2025-06-27 19:12:04');
INSERT INTO `sys_job_log` VALUES (311, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:12:30', '2025-06-27 19:12:33', 2694, NULL, '2025-06-27 19:12:34');
INSERT INTO `sys_job_log` VALUES (312, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:13:00', '2025-06-27 19:13:03', 2666, NULL, '2025-06-27 19:13:04');
INSERT INTO `sys_job_log` VALUES (313, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:13:30', '2025-06-27 19:13:33', 2674, NULL, '2025-06-27 19:13:34');
INSERT INTO `sys_job_log` VALUES (314, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:14:00', '2025-06-27 19:14:03', 2525, NULL, '2025-06-27 19:14:04');
INSERT INTO `sys_job_log` VALUES (315, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:14:30', '2025-06-27 19:14:33', 2639, NULL, '2025-06-27 19:14:34');
INSERT INTO `sys_job_log` VALUES (316, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:15:00', '2025-06-27 19:15:02', 2282, NULL, '2025-06-27 19:15:03');
INSERT INTO `sys_job_log` VALUES (317, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:15:30', '2025-06-27 19:15:33', 2639, NULL, '2025-06-27 19:15:34');
INSERT INTO `sys_job_log` VALUES (318, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:16:00', '2025-06-27 19:16:03', 2635, NULL, '2025-06-27 19:16:04');
INSERT INTO `sys_job_log` VALUES (319, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:16:30', '2025-06-27 19:16:33', 2640, NULL, '2025-06-27 19:16:34');
INSERT INTO `sys_job_log` VALUES (320, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:17:00', '2025-06-27 19:17:03', 2607, NULL, '2025-06-27 19:17:04');
INSERT INTO `sys_job_log` VALUES (321, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:17:30', '2025-06-27 19:17:33', 2651, NULL, '2025-06-27 19:17:34');
INSERT INTO `sys_job_log` VALUES (322, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:18:00', '2025-06-27 19:18:03', 2562, NULL, '2025-06-27 19:18:04');
INSERT INTO `sys_job_log` VALUES (323, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:18:30', '2025-06-27 19:18:33', 2644, NULL, '2025-06-27 19:18:34');
INSERT INTO `sys_job_log` VALUES (324, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:19:00', '2025-06-27 19:19:03', 2662, NULL, '2025-06-27 19:19:04');
INSERT INTO `sys_job_log` VALUES (325, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:19:30', '2025-06-27 19:19:33', 2674, NULL, '2025-06-27 19:19:34');
INSERT INTO `sys_job_log` VALUES (326, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:20:00', '2025-06-27 19:20:03', 2670, NULL, '2025-06-27 19:20:04');
INSERT INTO `sys_job_log` VALUES (327, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:20:30', '2025-06-27 19:20:33', 2651, NULL, '2025-06-27 19:20:34');
INSERT INTO `sys_job_log` VALUES (328, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:21:00', '2025-06-27 19:21:03', 2665, NULL, '2025-06-27 19:21:04');
INSERT INTO `sys_job_log` VALUES (329, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:21:30', '2025-06-27 19:21:33', 2572, NULL, '2025-06-27 19:21:34');
INSERT INTO `sys_job_log` VALUES (330, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:22:00', '2025-06-27 19:22:02', 2482, NULL, '2025-06-27 19:22:04');
INSERT INTO `sys_job_log` VALUES (331, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:22:30', '2025-06-27 19:22:33', 2670, NULL, '2025-06-27 19:22:34');
INSERT INTO `sys_job_log` VALUES (332, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:23:00', '2025-06-27 19:23:03', 2656, NULL, '2025-06-27 19:23:04');
INSERT INTO `sys_job_log` VALUES (333, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:23:30', '2025-06-27 19:23:33', 2653, NULL, '2025-06-27 19:23:34');
INSERT INTO `sys_job_log` VALUES (334, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:24:00', '2025-06-27 19:24:03', 2681, NULL, '2025-06-27 19:24:04');
INSERT INTO `sys_job_log` VALUES (335, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:24:30', '2025-06-27 19:24:33', 2668, NULL, '2025-06-27 19:24:34');
INSERT INTO `sys_job_log` VALUES (336, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:25:00', '2025-06-27 19:25:03', 2661, NULL, '2025-06-27 19:25:04');
INSERT INTO `sys_job_log` VALUES (337, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:25:30', '2025-06-27 19:25:33', 2496, NULL, '2025-06-27 19:25:34');
INSERT INTO `sys_job_log` VALUES (338, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:26:00', '2025-06-27 19:26:03', 2707, NULL, '2025-06-27 19:26:04');
INSERT INTO `sys_job_log` VALUES (339, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:26:30', '2025-06-27 19:26:33', 2663, NULL, '2025-06-27 19:26:34');
INSERT INTO `sys_job_log` VALUES (340, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:27:00', '2025-06-27 19:27:03', 2679, NULL, '2025-06-27 19:27:04');
INSERT INTO `sys_job_log` VALUES (341, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:27:30', '2025-06-27 19:27:33', 2718, NULL, '2025-06-27 19:27:34');
INSERT INTO `sys_job_log` VALUES (342, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:28:00', '2025-06-27 19:28:03', 2627, NULL, '2025-06-27 19:28:04');
INSERT INTO `sys_job_log` VALUES (343, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:28:30', '2025-06-27 19:28:32', 2273, NULL, '2025-06-27 19:28:33');
INSERT INTO `sys_job_log` VALUES (344, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:29:00', '2025-06-27 19:29:03', 2671, NULL, '2025-06-27 19:29:04');
INSERT INTO `sys_job_log` VALUES (345, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:29:30', '2025-06-27 19:29:33', 2684, NULL, '2025-06-27 19:29:34');
INSERT INTO `sys_job_log` VALUES (346, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:30:00', '2025-06-27 19:30:03', 2540, NULL, '2025-06-27 19:30:04');
INSERT INTO `sys_job_log` VALUES (347, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:30:30', '2025-06-27 19:30:33', 2693, NULL, '2025-06-27 19:30:34');
INSERT INTO `sys_job_log` VALUES (348, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:31:00', '2025-06-27 19:31:03', 2536, NULL, '2025-06-27 19:31:04');
INSERT INTO `sys_job_log` VALUES (349, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:31:30', '2025-06-27 19:31:33', 2632, NULL, '2025-06-27 19:31:34');
INSERT INTO `sys_job_log` VALUES (350, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:32:00', '2025-06-27 19:32:03', 2651, NULL, '2025-06-27 19:32:04');
INSERT INTO `sys_job_log` VALUES (351, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:32:30', '2025-06-27 19:32:32', 2269, NULL, '2025-06-27 19:32:33');
INSERT INTO `sys_job_log` VALUES (352, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:33:00', '2025-06-27 19:33:02', 2392, NULL, '2025-06-27 19:33:04');
INSERT INTO `sys_job_log` VALUES (353, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:34:00', '2025-06-27 19:34:03', 2660, NULL, '2025-06-27 19:34:04');
INSERT INTO `sys_job_log` VALUES (354, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:35:00', '2025-06-27 19:35:03', 2709, NULL, '2025-06-27 19:35:04');
INSERT INTO `sys_job_log` VALUES (355, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:35:40', '2025-06-27 19:35:43', 2488, NULL, '2025-06-27 19:35:44');
INSERT INTO `sys_job_log` VALUES (356, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:36:00', '2025-06-27 19:36:03', 2509, NULL, '2025-06-27 19:36:03');
INSERT INTO `sys_job_log` VALUES (357, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:37:00', '2025-06-27 19:37:02', 2306, NULL, '2025-06-27 19:37:03');
INSERT INTO `sys_job_log` VALUES (358, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:37:30', '2025-06-27 19:37:33', 2683, NULL, '2025-06-27 19:37:34');
INSERT INTO `sys_job_log` VALUES (359, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:38:00', '2025-06-27 19:38:03', 2591, NULL, '2025-06-27 19:38:04');
INSERT INTO `sys_job_log` VALUES (360, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:38:30', '2025-06-27 19:38:33', 2705, NULL, '2025-06-27 19:38:34');
INSERT INTO `sys_job_log` VALUES (361, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:39:00', '2025-06-27 19:39:03', 2644, NULL, '2025-06-27 19:39:04');
INSERT INTO `sys_job_log` VALUES (362, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:39:30', '2025-06-27 19:39:33', 2657, NULL, '2025-06-27 19:39:33');
INSERT INTO `sys_job_log` VALUES (363, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:40:00', '2025-06-27 19:40:03', 2664, NULL, '2025-06-27 19:40:04');
INSERT INTO `sys_job_log` VALUES (364, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:40:30', '2025-06-27 19:40:33', 2665, NULL, '2025-06-27 19:40:34');
INSERT INTO `sys_job_log` VALUES (365, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:41:00', '2025-06-27 19:41:03', 2664, NULL, '2025-06-27 19:41:04');
INSERT INTO `sys_job_log` VALUES (366, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:41:30', '2025-06-27 19:41:33', 2669, NULL, '2025-06-27 19:41:34');
INSERT INTO `sys_job_log` VALUES (367, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:42:00', '2025-06-27 19:42:03', 2668, NULL, '2025-06-27 19:42:04');
INSERT INTO `sys_job_log` VALUES (368, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:42:30', '2025-06-27 19:42:33', 2676, NULL, '2025-06-27 19:42:34');
INSERT INTO `sys_job_log` VALUES (369, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:43:00', '2025-06-27 19:43:03', 2511, NULL, '2025-06-27 19:43:04');
INSERT INTO `sys_job_log` VALUES (370, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:43:30', '2025-06-27 19:43:33', 2693, NULL, '2025-06-27 19:43:34');
INSERT INTO `sys_job_log` VALUES (371, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:44:00', '2025-06-27 19:44:03', 2668, NULL, '2025-06-27 19:44:04');
INSERT INTO `sys_job_log` VALUES (372, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:44:30', '2025-06-27 19:44:33', 2572, NULL, '2025-06-27 19:44:34');
INSERT INTO `sys_job_log` VALUES (373, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:45:00', '2025-06-27 19:45:03', 2687, NULL, '2025-06-27 19:45:04');
INSERT INTO `sys_job_log` VALUES (374, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:45:30', '2025-06-27 19:45:32', 2476, NULL, '2025-06-27 19:45:34');
INSERT INTO `sys_job_log` VALUES (375, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:46:00', '2025-06-27 19:46:03', 2697, NULL, '2025-06-27 19:46:04');
INSERT INTO `sys_job_log` VALUES (376, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:46:30', '2025-06-27 19:46:33', 2702, NULL, '2025-06-27 19:46:34');
INSERT INTO `sys_job_log` VALUES (377, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:47:00', '2025-06-27 19:47:03', 2494, NULL, '2025-06-27 19:47:04');
INSERT INTO `sys_job_log` VALUES (378, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:47:30', '2025-06-27 19:47:33', 2701, NULL, '2025-06-27 19:47:34');
INSERT INTO `sys_job_log` VALUES (379, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:48:00', '2025-06-27 19:48:03', 2654, NULL, '2025-06-27 19:48:04');
INSERT INTO `sys_job_log` VALUES (380, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:48:30', '2025-06-27 19:48:33', 2652, NULL, '2025-06-27 19:48:34');
INSERT INTO `sys_job_log` VALUES (381, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:49:00', '2025-06-27 19:49:03', 2714, NULL, '2025-06-27 19:49:04');
INSERT INTO `sys_job_log` VALUES (382, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:49:30', '2025-06-27 19:49:33', 2722, NULL, '2025-06-27 19:49:34');
INSERT INTO `sys_job_log` VALUES (383, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:50:00', '2025-06-27 19:50:03', 2553, NULL, '2025-06-27 19:50:04');
INSERT INTO `sys_job_log` VALUES (384, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:50:30', '2025-06-27 19:50:32', 2463, NULL, '2025-06-27 19:50:34');
INSERT INTO `sys_job_log` VALUES (385, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:51:00', '2025-06-27 19:51:03', 2666, NULL, '2025-06-27 19:51:04');
INSERT INTO `sys_job_log` VALUES (386, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:51:30', '2025-06-27 19:51:33', 2563, NULL, '2025-06-27 19:51:34');
INSERT INTO `sys_job_log` VALUES (387, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:52:00', '2025-06-27 19:52:03', 2565, NULL, '2025-06-27 19:52:04');
INSERT INTO `sys_job_log` VALUES (388, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:52:30', '2025-06-27 19:52:33', 2678, NULL, '2025-06-27 19:52:34');
INSERT INTO `sys_job_log` VALUES (389, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:53:00', '2025-06-27 19:53:02', 2485, NULL, '2025-06-27 19:53:04');
INSERT INTO `sys_job_log` VALUES (390, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:53:30', '2025-06-27 19:53:33', 2732, NULL, '2025-06-27 19:53:34');
INSERT INTO `sys_job_log` VALUES (391, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:54:00', '2025-06-27 19:54:03', 2692, NULL, '2025-06-27 19:54:04');
INSERT INTO `sys_job_log` VALUES (392, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:54:30', '2025-06-27 19:54:33', 2659, NULL, '2025-06-27 19:54:34');
INSERT INTO `sys_job_log` VALUES (393, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:55:00', '2025-06-27 19:55:03', 2668, NULL, '2025-06-27 19:55:04');
INSERT INTO `sys_job_log` VALUES (394, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:55:30', '2025-06-27 19:55:33', 2496, NULL, '2025-06-27 19:55:34');
INSERT INTO `sys_job_log` VALUES (395, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:56:00', '2025-06-27 19:56:03', 2659, NULL, '2025-06-27 19:56:04');
INSERT INTO `sys_job_log` VALUES (396, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:56:30', '2025-06-27 19:56:33', 2508, NULL, '2025-06-27 19:56:34');
INSERT INTO `sys_job_log` VALUES (397, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:57:00', '2025-06-27 19:57:02', 2452, NULL, '2025-06-27 19:57:03');
INSERT INTO `sys_job_log` VALUES (398, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:57:30', '2025-06-27 19:57:33', 2515, NULL, '2025-06-27 19:57:33');
INSERT INTO `sys_job_log` VALUES (399, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:58:00', '2025-06-27 19:58:03', 3021, NULL, '2025-06-27 19:58:04');
INSERT INTO `sys_job_log` VALUES (400, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:58:30', '2025-06-27 19:58:33', 2513, NULL, '2025-06-27 19:58:34');
INSERT INTO `sys_job_log` VALUES (401, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:59:00', '2025-06-27 19:59:03', 2687, NULL, '2025-06-27 19:59:04');
INSERT INTO `sys_job_log` VALUES (402, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 19:59:30', '2025-06-27 19:59:33', 2668, NULL, '2025-06-27 19:59:34');
INSERT INTO `sys_job_log` VALUES (403, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:00:00', '2025-06-27 20:00:03', 2683, NULL, '2025-06-27 20:00:04');
INSERT INTO `sys_job_log` VALUES (404, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:00:30', '2025-06-27 20:00:33', 2709, NULL, '2025-06-27 20:00:34');
INSERT INTO `sys_job_log` VALUES (405, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:01:00', '2025-06-27 20:01:03', 2699, NULL, '2025-06-27 20:01:04');
INSERT INTO `sys_job_log` VALUES (406, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:01:30', '2025-06-27 20:01:33', 2693, NULL, '2025-06-27 20:01:34');
INSERT INTO `sys_job_log` VALUES (407, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:02:00', '2025-06-27 20:02:02', 2297, NULL, '2025-06-27 20:02:03');
INSERT INTO `sys_job_log` VALUES (408, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:02:30', '2025-06-27 20:02:32', 2273, NULL, '2025-06-27 20:02:33');
INSERT INTO `sys_job_log` VALUES (409, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:03:00', '2025-06-27 20:03:03', 2669, NULL, '2025-06-27 20:03:04');
INSERT INTO `sys_job_log` VALUES (410, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:03:30', '2025-06-27 20:03:33', 2539, NULL, '2025-06-27 20:03:34');
INSERT INTO `sys_job_log` VALUES (411, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:04:00', '2025-06-27 20:04:03', 2661, NULL, '2025-06-27 20:04:04');
INSERT INTO `sys_job_log` VALUES (412, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:04:30', '2025-06-27 20:04:33', 2723, NULL, '2025-06-27 20:04:34');
INSERT INTO `sys_job_log` VALUES (413, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:05:00', '2025-06-27 20:05:03', 2657, NULL, '2025-06-27 20:05:04');
INSERT INTO `sys_job_log` VALUES (414, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:05:30', '2025-06-27 20:05:33', 2664, NULL, '2025-06-27 20:05:33');
INSERT INTO `sys_job_log` VALUES (415, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:06:00', '2025-06-27 20:06:04', 3961, NULL, '2025-06-27 20:06:09');
INSERT INTO `sys_job_log` VALUES (416, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:06:30', '2025-06-27 20:06:33', 3349, NULL, '2025-06-27 20:06:41');
INSERT INTO `sys_job_log` VALUES (417, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:07:00', '2025-06-27 20:07:03', 2724, NULL, '2025-06-27 20:07:04');
INSERT INTO `sys_job_log` VALUES (418, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:07:30', '2025-06-27 20:07:33', 2677, NULL, '2025-06-27 20:07:34');
INSERT INTO `sys_job_log` VALUES (419, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:08:00', '2025-06-27 20:08:03', 2693, NULL, '2025-06-27 20:08:04');
INSERT INTO `sys_job_log` VALUES (420, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:08:30', '2025-06-27 20:08:33', 2589, NULL, '2025-06-27 20:08:34');
INSERT INTO `sys_job_log` VALUES (421, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:09:00', '2025-06-27 20:09:02', 2481, NULL, '2025-06-27 20:09:04');
INSERT INTO `sys_job_log` VALUES (422, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:09:30', '2025-06-27 20:09:33', 2662, NULL, '2025-06-27 20:09:34');
INSERT INTO `sys_job_log` VALUES (423, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:10:00', '2025-06-27 20:10:03', 2648, NULL, '2025-06-27 20:10:04');
INSERT INTO `sys_job_log` VALUES (424, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:10:30', '2025-06-27 20:10:33', 2681, NULL, '2025-06-27 20:10:34');
INSERT INTO `sys_job_log` VALUES (425, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:11:00', '2025-06-27 20:11:03', 2608, NULL, '2025-06-27 20:11:04');
INSERT INTO `sys_job_log` VALUES (426, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:11:30', '2025-06-27 20:11:33', 2668, NULL, '2025-06-27 20:11:34');
INSERT INTO `sys_job_log` VALUES (427, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:12:00', '2025-06-27 20:12:03', 2647, NULL, '2025-06-27 20:12:04');
INSERT INTO `sys_job_log` VALUES (428, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:12:30', '2025-06-27 20:12:33', 2598, NULL, '2025-06-27 20:12:34');
INSERT INTO `sys_job_log` VALUES (429, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:13:00', '2025-06-27 20:13:03', 2621, NULL, '2025-06-27 20:13:04');
INSERT INTO `sys_job_log` VALUES (430, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:13:30', '2025-06-27 20:13:33', 2669, NULL, '2025-06-27 20:13:34');
INSERT INTO `sys_job_log` VALUES (431, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:14:00', '2025-06-27 20:14:03', 2661, NULL, '2025-06-27 20:14:04');
INSERT INTO `sys_job_log` VALUES (432, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:14:30', '2025-06-27 20:14:33', 2839, NULL, '2025-06-27 20:14:35');
INSERT INTO `sys_job_log` VALUES (433, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:15:00', '2025-06-27 20:15:03', 2700, NULL, '2025-06-27 20:15:04');
INSERT INTO `sys_job_log` VALUES (434, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:15:30', '2025-06-27 20:15:34', 3651, NULL, '2025-06-27 20:15:36');
INSERT INTO `sys_job_log` VALUES (435, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:16:00', '2025-06-27 20:16:03', 2831, NULL, '2025-06-27 20:16:04');
INSERT INTO `sys_job_log` VALUES (436, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:16:30', '2025-06-27 20:16:33', 2699, NULL, '2025-06-27 20:16:34');
INSERT INTO `sys_job_log` VALUES (437, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:17:00', '2025-06-27 20:17:03', 2519, NULL, '2025-06-27 20:17:03');
INSERT INTO `sys_job_log` VALUES (438, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:17:30', '2025-06-27 20:17:33', 2626, NULL, '2025-06-27 20:17:34');
INSERT INTO `sys_job_log` VALUES (439, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:18:00', '2025-06-27 20:18:03', 2639, NULL, '2025-06-27 20:18:04');
INSERT INTO `sys_job_log` VALUES (440, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:18:30', '2025-06-27 20:18:33', 2706, NULL, '2025-06-27 20:18:34');
INSERT INTO `sys_job_log` VALUES (441, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:19:00', '2025-06-27 20:19:03', 2643, NULL, '2025-06-27 20:19:04');
INSERT INTO `sys_job_log` VALUES (442, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:19:30', '2025-06-27 20:19:33', 2664, NULL, '2025-06-27 20:19:34');
INSERT INTO `sys_job_log` VALUES (443, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:20:00', '2025-06-27 20:20:03', 2653, NULL, '2025-06-27 20:20:04');
INSERT INTO `sys_job_log` VALUES (444, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:20:30', '2025-06-27 20:20:33', 2667, NULL, '2025-06-27 20:20:34');
INSERT INTO `sys_job_log` VALUES (445, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:21:00', '2025-06-27 20:21:03', 2710, NULL, '2025-06-27 20:21:04');
INSERT INTO `sys_job_log` VALUES (446, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:21:30', '2025-06-27 20:21:33', 2660, NULL, '2025-06-27 20:21:34');
INSERT INTO `sys_job_log` VALUES (447, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:22:00', '2025-06-27 20:22:03', 2669, NULL, '2025-06-27 20:22:04');
INSERT INTO `sys_job_log` VALUES (448, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:22:30', '2025-06-27 20:22:33', 2682, NULL, '2025-06-27 20:22:34');
INSERT INTO `sys_job_log` VALUES (449, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:23:00', '2025-06-27 20:23:03', 2637, NULL, '2025-06-27 20:23:04');
INSERT INTO `sys_job_log` VALUES (450, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:23:30', '2025-06-27 20:23:33', 2681, NULL, '2025-06-27 20:23:34');
INSERT INTO `sys_job_log` VALUES (451, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:24:00', '2025-06-27 20:24:03', 2587, NULL, '2025-06-27 20:24:04');
INSERT INTO `sys_job_log` VALUES (452, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:24:30', '2025-06-27 20:24:33', 2677, NULL, '2025-06-27 20:24:34');
INSERT INTO `sys_job_log` VALUES (453, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:25:00', '2025-06-27 20:25:03', 2688, NULL, '2025-06-27 20:25:04');
INSERT INTO `sys_job_log` VALUES (454, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:25:30', '2025-06-27 20:25:33', 2587, NULL, '2025-06-27 20:25:34');
INSERT INTO `sys_job_log` VALUES (455, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:26:00', '2025-06-27 20:26:03', 2653, NULL, '2025-06-27 20:26:04');
INSERT INTO `sys_job_log` VALUES (456, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:26:30', '2025-06-27 20:26:33', 2660, NULL, '2025-06-27 20:26:34');
INSERT INTO `sys_job_log` VALUES (457, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:27:00', '2025-06-27 20:27:03', 2904, NULL, '2025-06-27 20:27:04');
INSERT INTO `sys_job_log` VALUES (458, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:27:30', '2025-06-27 20:27:33', 2614, NULL, '2025-06-27 20:27:34');
INSERT INTO `sys_job_log` VALUES (459, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:28:00', '2025-06-27 20:28:03', 2712, NULL, '2025-06-27 20:28:04');
INSERT INTO `sys_job_log` VALUES (460, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:28:30', '2025-06-27 20:28:33', 2602, NULL, '2025-06-27 20:28:34');
INSERT INTO `sys_job_log` VALUES (461, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:29:00', '2025-06-27 20:29:03', 2671, NULL, '2025-06-27 20:29:04');
INSERT INTO `sys_job_log` VALUES (462, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:29:30', '2025-06-27 20:29:33', 2624, NULL, '2025-06-27 20:29:34');
INSERT INTO `sys_job_log` VALUES (463, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:30:00', '2025-06-27 20:30:03', 2682, NULL, '2025-06-27 20:30:04');
INSERT INTO `sys_job_log` VALUES (464, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:30:30', '2025-06-27 20:30:33', 2665, NULL, '2025-06-27 20:30:34');
INSERT INTO `sys_job_log` VALUES (465, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:31:00', '2025-06-27 20:31:03', 2654, NULL, '2025-06-27 20:31:04');
INSERT INTO `sys_job_log` VALUES (466, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:31:30', '2025-06-27 20:31:33', 2632, NULL, '2025-06-27 20:31:34');
INSERT INTO `sys_job_log` VALUES (467, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:32:00', '2025-06-27 20:32:03', 3216, NULL, '2025-06-27 20:32:04');
INSERT INTO `sys_job_log` VALUES (468, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:32:30', '2025-06-27 20:32:33', 2696, NULL, '2025-06-27 20:32:34');
INSERT INTO `sys_job_log` VALUES (469, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:33:00', '2025-06-27 20:33:03', 2585, NULL, '2025-06-27 20:33:04');
INSERT INTO `sys_job_log` VALUES (470, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:33:30', '2025-06-27 20:33:33', 2649, NULL, '2025-06-27 20:33:34');
INSERT INTO `sys_job_log` VALUES (471, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:34:00', '2025-06-27 20:34:03', 2690, NULL, '2025-06-27 20:34:04');
INSERT INTO `sys_job_log` VALUES (472, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:34:30', '2025-06-27 20:34:32', 2267, NULL, '2025-06-27 20:34:33');
INSERT INTO `sys_job_log` VALUES (473, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:35:00', '2025-06-27 20:35:03', 2665, NULL, '2025-06-27 20:35:04');
INSERT INTO `sys_job_log` VALUES (474, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:35:30', '2025-06-27 20:35:33', 2651, NULL, '2025-06-27 20:35:34');
INSERT INTO `sys_job_log` VALUES (475, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:36:00', '2025-06-27 20:36:03', 2718, NULL, '2025-06-27 20:36:04');
INSERT INTO `sys_job_log` VALUES (476, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:36:30', '2025-06-27 20:36:33', 2664, NULL, '2025-06-27 20:36:34');
INSERT INTO `sys_job_log` VALUES (477, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:37:00', '2025-06-27 20:37:02', 2304, NULL, '2025-06-27 20:37:03');
INSERT INTO `sys_job_log` VALUES (478, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:37:30', '2025-06-27 20:37:33', 2673, NULL, '2025-06-27 20:37:34');
INSERT INTO `sys_job_log` VALUES (479, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:38:00', '2025-06-27 20:38:03', 2679, NULL, '2025-06-27 20:38:04');
INSERT INTO `sys_job_log` VALUES (480, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:38:30', '2025-06-27 20:38:33', 2688, NULL, '2025-06-27 20:38:34');
INSERT INTO `sys_job_log` VALUES (481, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:39:00', '2025-06-27 20:39:03', 2676, NULL, '2025-06-27 20:39:04');
INSERT INTO `sys_job_log` VALUES (482, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:39:30', '2025-06-27 20:39:33', 2656, NULL, '2025-06-27 20:39:34');
INSERT INTO `sys_job_log` VALUES (483, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:40:00', '2025-06-27 20:40:03', 2584, NULL, '2025-06-27 20:40:04');
INSERT INTO `sys_job_log` VALUES (484, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:40:30', '2025-06-27 20:40:33', 2701, NULL, '2025-06-27 20:40:34');
INSERT INTO `sys_job_log` VALUES (485, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:41:00', '2025-06-27 20:41:03', 2793, NULL, '2025-06-27 20:41:04');
INSERT INTO `sys_job_log` VALUES (486, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:41:30', '2025-06-27 20:41:33', 2662, NULL, '2025-06-27 20:41:34');
INSERT INTO `sys_job_log` VALUES (487, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:42:00', '2025-06-27 20:42:03', 2651, NULL, '2025-06-27 20:42:04');
INSERT INTO `sys_job_log` VALUES (488, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:42:30', '2025-06-27 20:42:33', 2710, NULL, '2025-06-27 20:42:34');
INSERT INTO `sys_job_log` VALUES (489, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:43:00', '2025-06-27 20:43:03', 2668, NULL, '2025-06-27 20:43:04');
INSERT INTO `sys_job_log` VALUES (490, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:43:30', '2025-06-27 20:43:33', 2818, NULL, '2025-06-27 20:43:34');
INSERT INTO `sys_job_log` VALUES (491, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:44:00', '2025-06-27 20:44:03', 2662, NULL, '2025-06-27 20:44:04');
INSERT INTO `sys_job_log` VALUES (492, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:44:30', '2025-06-27 20:44:33', 2664, NULL, '2025-06-27 20:44:34');
INSERT INTO `sys_job_log` VALUES (493, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:45:00', '2025-06-27 20:45:03', 2683, NULL, '2025-06-27 20:45:04');
INSERT INTO `sys_job_log` VALUES (494, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:45:30', '2025-06-27 20:45:33', 2656, NULL, '2025-06-27 20:45:34');
INSERT INTO `sys_job_log` VALUES (495, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:46:00', '2025-06-27 20:46:03', 2685, NULL, '2025-06-27 20:46:04');
INSERT INTO `sys_job_log` VALUES (496, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:46:30', '2025-06-27 20:46:33', 2681, NULL, '2025-06-27 20:46:34');
INSERT INTO `sys_job_log` VALUES (497, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:47:00', '2025-06-27 20:47:03', 2546, NULL, '2025-06-27 20:47:04');
INSERT INTO `sys_job_log` VALUES (498, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:47:30', '2025-06-27 20:47:33', 2688, NULL, '2025-06-27 20:47:34');
INSERT INTO `sys_job_log` VALUES (499, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:48:00', '2025-06-27 20:48:03', 2652, NULL, '2025-06-27 20:48:04');
INSERT INTO `sys_job_log` VALUES (500, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:48:30', '2025-06-27 20:48:33', 2752, NULL, '2025-06-27 20:48:34');
INSERT INTO `sys_job_log` VALUES (501, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:49:00', '2025-06-27 20:49:02', 2431, NULL, '2025-06-27 20:49:04');
INSERT INTO `sys_job_log` VALUES (502, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:49:30', '2025-06-27 20:49:33', 2561, NULL, '2025-06-27 20:49:34');
INSERT INTO `sys_job_log` VALUES (503, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:50:00', '2025-06-27 20:50:03', 2555, NULL, '2025-06-27 20:50:04');
INSERT INTO `sys_job_log` VALUES (504, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:50:30', '2025-06-27 20:50:33', 2668, NULL, '2025-06-27 20:50:34');
INSERT INTO `sys_job_log` VALUES (505, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:51:00', '2025-06-27 20:51:03', 2668, NULL, '2025-06-27 20:51:04');
INSERT INTO `sys_job_log` VALUES (506, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:51:30', '2025-06-27 20:51:33', 2583, NULL, '2025-06-27 20:51:34');
INSERT INTO `sys_job_log` VALUES (507, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:52:00', '2025-06-27 20:52:03', 2679, NULL, '2025-06-27 20:52:04');
INSERT INTO `sys_job_log` VALUES (508, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:52:30', '2025-06-27 20:52:33', 2669, NULL, '2025-06-27 20:52:34');
INSERT INTO `sys_job_log` VALUES (509, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:53:00', '2025-06-27 20:53:03', 2678, NULL, '2025-06-27 20:53:04');
INSERT INTO `sys_job_log` VALUES (510, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:53:30', '2025-06-27 20:53:33', 2578, NULL, '2025-06-27 20:53:34');
INSERT INTO `sys_job_log` VALUES (511, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:54:00', '2025-06-27 20:54:03', 2680, NULL, '2025-06-27 20:54:04');
INSERT INTO `sys_job_log` VALUES (512, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:54:30', '2025-06-27 20:54:33', 2682, NULL, '2025-06-27 20:54:34');
INSERT INTO `sys_job_log` VALUES (513, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:55:00', '2025-06-27 20:55:03', 2593, NULL, '2025-06-27 20:55:04');
INSERT INTO `sys_job_log` VALUES (514, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:55:30', '2025-06-27 20:55:33', 2652, NULL, '2025-06-27 20:55:34');
INSERT INTO `sys_job_log` VALUES (515, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:56:00', '2025-06-27 20:56:03', 2653, NULL, '2025-06-27 20:56:04');
INSERT INTO `sys_job_log` VALUES (516, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:56:30', '2025-06-27 20:56:33', 2654, NULL, '2025-06-27 20:56:34');
INSERT INTO `sys_job_log` VALUES (517, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:57:00', '2025-06-27 20:57:03', 2651, NULL, '2025-06-27 20:57:04');
INSERT INTO `sys_job_log` VALUES (518, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:57:30', '2025-06-27 20:57:33', 2655, NULL, '2025-06-27 20:57:34');
INSERT INTO `sys_job_log` VALUES (519, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:58:00', '2025-06-27 20:58:03', 2701, NULL, '2025-06-27 20:58:04');
INSERT INTO `sys_job_log` VALUES (520, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:58:30', '2025-06-27 20:58:33', 2612, NULL, '2025-06-27 20:58:33');
INSERT INTO `sys_job_log` VALUES (521, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:59:00', '2025-06-27 20:59:03', 2676, NULL, '2025-06-27 20:59:04');
INSERT INTO `sys_job_log` VALUES (522, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 20:59:30', '2025-06-27 20:59:33', 2572, NULL, '2025-06-27 20:59:34');
INSERT INTO `sys_job_log` VALUES (523, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:00:00', '2025-06-27 21:00:03', 2952, NULL, '2025-06-27 21:00:04');
INSERT INTO `sys_job_log` VALUES (524, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:00:30', '2025-06-27 21:00:33', 2678, NULL, '2025-06-27 21:00:34');
INSERT INTO `sys_job_log` VALUES (525, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:01:00', '2025-06-27 21:01:03', 2652, NULL, '2025-06-27 21:01:04');
INSERT INTO `sys_job_log` VALUES (526, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:01:30', '2025-06-27 21:01:33', 2630, NULL, '2025-06-27 21:01:34');
INSERT INTO `sys_job_log` VALUES (527, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:02:00', '2025-06-27 21:02:02', 2435, NULL, '2025-06-27 21:02:03');
INSERT INTO `sys_job_log` VALUES (528, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:02:30', '2025-06-27 21:02:33', 2602, NULL, '2025-06-27 21:02:34');
INSERT INTO `sys_job_log` VALUES (529, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:03:00', '2025-06-27 21:03:02', 2340, NULL, '2025-06-27 21:03:03');
INSERT INTO `sys_job_log` VALUES (530, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:03:30', '2025-06-27 21:03:32', 2346, NULL, '2025-06-27 21:03:33');
INSERT INTO `sys_job_log` VALUES (531, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:04:00', '2025-06-27 21:04:03', 2654, NULL, '2025-06-27 21:04:04');
INSERT INTO `sys_job_log` VALUES (532, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:04:30', '2025-06-27 21:04:33', 2823, NULL, '2025-06-27 21:04:34');
INSERT INTO `sys_job_log` VALUES (533, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:05:00', '2025-06-27 21:05:02', 2402, NULL, '2025-06-27 21:05:03');
INSERT INTO `sys_job_log` VALUES (534, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:05:30', '2025-06-27 21:05:33', 2559, NULL, '2025-06-27 21:05:34');
INSERT INTO `sys_job_log` VALUES (535, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:06:00', '2025-06-27 21:06:03', 2669, NULL, '2025-06-27 21:06:04');
INSERT INTO `sys_job_log` VALUES (536, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:06:30', '2025-06-27 21:06:33', 2664, NULL, '2025-06-27 21:06:34');
INSERT INTO `sys_job_log` VALUES (537, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:07:00', '2025-06-27 21:07:02', 2276, NULL, '2025-06-27 21:07:04');
INSERT INTO `sys_job_log` VALUES (538, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:07:30', '2025-06-27 21:07:33', 2704, NULL, '2025-06-27 21:07:35');
INSERT INTO `sys_job_log` VALUES (539, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:08:00', '2025-06-27 21:08:03', 3323, NULL, '2025-06-27 21:08:05');
INSERT INTO `sys_job_log` VALUES (540, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:08:30', '2025-06-27 21:08:33', 2696, NULL, '2025-06-27 21:08:34');
INSERT INTO `sys_job_log` VALUES (541, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:09:00', '2025-06-27 21:09:03', 2574, NULL, '2025-06-27 21:09:04');
INSERT INTO `sys_job_log` VALUES (542, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:09:30', '2025-06-27 21:09:33', 2700, NULL, '2025-06-27 21:09:34');
INSERT INTO `sys_job_log` VALUES (543, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:10:00', '2025-06-27 21:10:03', 2610, NULL, '2025-06-27 21:10:04');
INSERT INTO `sys_job_log` VALUES (544, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:10:30', '2025-06-27 21:10:33', 2602, NULL, '2025-06-27 21:10:34');
INSERT INTO `sys_job_log` VALUES (545, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:11:00', '2025-06-27 21:11:03', 2583, NULL, '2025-06-27 21:11:04');
INSERT INTO `sys_job_log` VALUES (546, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:11:30', '2025-06-27 21:11:33', 2649, NULL, '2025-06-27 21:11:34');
INSERT INTO `sys_job_log` VALUES (547, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:12:00', '2025-06-27 21:12:03', 2665, NULL, '2025-06-27 21:12:04');
INSERT INTO `sys_job_log` VALUES (548, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:12:30', '2025-06-27 21:12:33', 2704, NULL, '2025-06-27 21:12:34');
INSERT INTO `sys_job_log` VALUES (549, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:13:00', '2025-06-27 21:13:03', 2652, NULL, '2025-06-27 21:13:04');
INSERT INTO `sys_job_log` VALUES (550, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:13:30', '2025-06-27 21:13:33', 2608, NULL, '2025-06-27 21:13:34');
INSERT INTO `sys_job_log` VALUES (551, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:14:00', '2025-06-27 21:14:03', 2671, NULL, '2025-06-27 21:14:04');
INSERT INTO `sys_job_log` VALUES (552, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:14:30', '2025-06-27 21:14:33', 2667, NULL, '2025-06-27 21:14:34');
INSERT INTO `sys_job_log` VALUES (553, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:15:00', '2025-06-27 21:15:03', 3178, NULL, '2025-06-27 21:15:05');
INSERT INTO `sys_job_log` VALUES (554, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:15:30', '2025-06-27 21:15:33', 2655, NULL, '2025-06-27 21:15:34');
INSERT INTO `sys_job_log` VALUES (555, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:16:00', '2025-06-27 21:16:03', 2638, NULL, '2025-06-27 21:16:04');
INSERT INTO `sys_job_log` VALUES (556, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:16:30', '2025-06-27 21:16:33', 2627, NULL, '2025-06-27 21:16:34');
INSERT INTO `sys_job_log` VALUES (557, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:17:00', '2025-06-27 21:17:03', 2627, NULL, '2025-06-27 21:17:04');
INSERT INTO `sys_job_log` VALUES (558, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:17:30', '2025-06-27 21:17:33', 2526, NULL, '2025-06-27 21:17:34');
INSERT INTO `sys_job_log` VALUES (559, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:18:00', '2025-06-27 21:18:02', 2448, NULL, '2025-06-27 21:18:04');
INSERT INTO `sys_job_log` VALUES (560, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:18:30', '2025-06-27 21:18:33', 2536, NULL, '2025-06-27 21:18:34');
INSERT INTO `sys_job_log` VALUES (561, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:19:00', '2025-06-27 21:19:03', 2545, NULL, '2025-06-27 21:19:04');
INSERT INTO `sys_job_log` VALUES (562, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:19:30', '2025-06-27 21:19:33', 2547, NULL, '2025-06-27 21:19:34');
INSERT INTO `sys_job_log` VALUES (563, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:20:00', '2025-06-27 21:20:02', 2452, NULL, '2025-06-27 21:20:04');
INSERT INTO `sys_job_log` VALUES (564, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:20:30', '2025-06-27 21:20:33', 2564, NULL, '2025-06-27 21:20:34');
INSERT INTO `sys_job_log` VALUES (565, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:21:00', '2025-06-27 21:21:03', 2560, NULL, '2025-06-27 21:21:04');
INSERT INTO `sys_job_log` VALUES (566, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:21:30', '2025-06-27 21:21:33', 2558, NULL, '2025-06-27 21:21:34');
INSERT INTO `sys_job_log` VALUES (567, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:22:00', '2025-06-27 21:22:03', 2558, NULL, '2025-06-27 21:22:04');
INSERT INTO `sys_job_log` VALUES (568, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:22:30', '2025-06-27 21:22:33', 2667, NULL, '2025-06-27 21:22:34');
INSERT INTO `sys_job_log` VALUES (569, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:23:00', '2025-06-27 21:23:03', 2560, NULL, '2025-06-27 21:23:04');
INSERT INTO `sys_job_log` VALUES (570, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:23:30', '2025-06-27 21:23:33', 2666, NULL, '2025-06-27 21:23:34');
INSERT INTO `sys_job_log` VALUES (571, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:24:00', '2025-06-27 21:24:03', 2688, NULL, '2025-06-27 21:24:04');
INSERT INTO `sys_job_log` VALUES (572, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:24:30', '2025-06-27 21:24:33', 2584, NULL, '2025-06-27 21:24:34');
INSERT INTO `sys_job_log` VALUES (573, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:25:00', '2025-06-27 21:25:03', 2579, NULL, '2025-06-27 21:25:04');
INSERT INTO `sys_job_log` VALUES (574, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:25:30', '2025-06-27 21:25:33', 2651, NULL, '2025-06-27 21:25:34');
INSERT INTO `sys_job_log` VALUES (575, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:26:00', '2025-06-27 21:26:03', 2588, NULL, '2025-06-27 21:26:04');
INSERT INTO `sys_job_log` VALUES (576, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:26:30', '2025-06-27 21:26:33', 2587, NULL, '2025-06-27 21:26:34');
INSERT INTO `sys_job_log` VALUES (577, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:27:00', '2025-06-27 21:27:03', 2671, NULL, '2025-06-27 21:27:04');
INSERT INTO `sys_job_log` VALUES (578, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:27:30', '2025-06-27 21:27:33', 2652, NULL, '2025-06-27 21:27:34');
INSERT INTO `sys_job_log` VALUES (579, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:28:00', '2025-06-27 21:28:03', 2659, NULL, '2025-06-27 21:28:04');
INSERT INTO `sys_job_log` VALUES (580, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:28:30', '2025-06-27 21:28:33', 2659, NULL, '2025-06-27 21:28:34');
INSERT INTO `sys_job_log` VALUES (581, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:29:00', '2025-06-27 21:29:03', 2624, NULL, '2025-06-27 21:29:04');
INSERT INTO `sys_job_log` VALUES (582, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:29:30', '2025-06-27 21:29:33', 2514, NULL, '2025-06-27 21:29:34');
INSERT INTO `sys_job_log` VALUES (583, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:30:00', '2025-06-27 21:30:03', 2621, NULL, '2025-06-27 21:30:04');
INSERT INTO `sys_job_log` VALUES (584, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:30:30', '2025-06-27 21:30:33', 2618, NULL, '2025-06-27 21:30:34');
INSERT INTO `sys_job_log` VALUES (585, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:31:00', '2025-06-27 21:31:03', 2620, NULL, '2025-06-27 21:31:04');
INSERT INTO `sys_job_log` VALUES (586, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:31:30', '2025-06-27 21:31:33', 2628, NULL, '2025-06-27 21:31:34');
INSERT INTO `sys_job_log` VALUES (587, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:32:00', '2025-06-27 21:32:03', 2525, NULL, '2025-06-27 21:32:03');
INSERT INTO `sys_job_log` VALUES (588, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:32:30', '2025-06-27 21:32:32', 2438, NULL, '2025-06-27 21:32:34');
INSERT INTO `sys_job_log` VALUES (589, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:33:00', '2025-06-27 21:33:02', 2409, NULL, '2025-06-27 21:33:04');
INSERT INTO `sys_job_log` VALUES (590, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:33:30', '2025-06-27 21:33:32', 2449, NULL, '2025-06-27 21:33:34');
INSERT INTO `sys_job_log` VALUES (591, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:34:00', '2025-06-27 21:34:03', 2544, NULL, '2025-06-27 21:34:04');
INSERT INTO `sys_job_log` VALUES (592, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:34:30', '2025-06-27 21:34:33', 2579, NULL, '2025-06-27 21:34:34');
INSERT INTO `sys_job_log` VALUES (593, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:35:00', '2025-06-27 21:35:03', 2551, NULL, '2025-06-27 21:35:04');
INSERT INTO `sys_job_log` VALUES (594, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:35:30', '2025-06-27 21:35:33', 2553, NULL, '2025-06-27 21:35:34');
INSERT INTO `sys_job_log` VALUES (595, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:36:00', '2025-06-27 21:36:03', 2553, NULL, '2025-06-27 21:36:04');
INSERT INTO `sys_job_log` VALUES (596, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:36:30', '2025-06-27 21:36:33', 2554, NULL, '2025-06-27 21:36:33');
INSERT INTO `sys_job_log` VALUES (597, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:37:00', '2025-06-27 21:37:02', 2270, NULL, '2025-06-27 21:37:03');
INSERT INTO `sys_job_log` VALUES (598, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:37:30', '2025-06-27 21:37:33', 2560, NULL, '2025-06-27 21:37:34');
INSERT INTO `sys_job_log` VALUES (599, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:38:00', '2025-06-27 21:38:03', 2674, NULL, '2025-06-27 21:38:03');
INSERT INTO `sys_job_log` VALUES (600, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:38:30', '2025-06-27 21:38:33', 2681, NULL, '2025-06-27 21:38:34');
INSERT INTO `sys_job_log` VALUES (601, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:39:00', '2025-06-27 21:39:03', 2681, NULL, '2025-06-27 21:39:04');
INSERT INTO `sys_job_log` VALUES (602, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:39:30', '2025-06-27 21:39:32', 2364, NULL, '2025-06-27 21:39:34');
INSERT INTO `sys_job_log` VALUES (603, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:40:00', '2025-06-27 21:40:02', 2484, NULL, '2025-06-27 21:40:04');
INSERT INTO `sys_job_log` VALUES (604, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:40:30', '2025-06-27 21:40:33', 2706, NULL, '2025-06-27 21:40:34');
INSERT INTO `sys_job_log` VALUES (605, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:41:00', '2025-06-27 21:41:03', 2568, NULL, '2025-06-27 21:41:04');
INSERT INTO `sys_job_log` VALUES (606, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:41:30', '2025-06-27 21:41:33', 2656, NULL, '2025-06-27 21:41:34');
INSERT INTO `sys_job_log` VALUES (607, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:42:00', '2025-06-27 21:42:03', 2643, NULL, '2025-06-27 21:42:04');
INSERT INTO `sys_job_log` VALUES (608, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:42:30', '2025-06-27 21:42:33', 2608, NULL, '2025-06-27 21:42:34');
INSERT INTO `sys_job_log` VALUES (609, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:43:00', '2025-06-27 21:43:03', 2681, NULL, '2025-06-27 21:43:04');
INSERT INTO `sys_job_log` VALUES (610, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:43:30', '2025-06-27 21:43:33', 2605, NULL, '2025-06-27 21:43:34');
INSERT INTO `sys_job_log` VALUES (611, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:44:00', '2025-06-27 21:44:03', 2667, NULL, '2025-06-27 21:44:04');
INSERT INTO `sys_job_log` VALUES (612, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:44:30', '2025-06-27 21:44:33', 2687, NULL, '2025-06-27 21:44:34');
INSERT INTO `sys_job_log` VALUES (613, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:45:00', '2025-06-27 21:45:03', 2616, NULL, '2025-06-27 21:45:04');
INSERT INTO `sys_job_log` VALUES (614, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:45:30', '2025-06-27 21:45:33', 2622, NULL, '2025-06-27 21:45:34');
INSERT INTO `sys_job_log` VALUES (615, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:46:00', '2025-06-27 21:46:03', 2637, NULL, '2025-06-27 21:46:04');
INSERT INTO `sys_job_log` VALUES (616, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:46:30', '2025-06-27 21:46:33', 2656, NULL, '2025-06-27 21:46:34');
INSERT INTO `sys_job_log` VALUES (617, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:47:00', '2025-06-27 21:47:03', 2686, NULL, '2025-06-27 21:47:04');
INSERT INTO `sys_job_log` VALUES (618, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:47:30', '2025-06-27 21:47:33', 2517, NULL, '2025-06-27 21:47:34');
INSERT INTO `sys_job_log` VALUES (619, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:48:00', '2025-06-27 21:48:03', 2545, NULL, '2025-06-27 21:48:04');
INSERT INTO `sys_job_log` VALUES (620, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:48:30', '2025-06-27 21:48:33', 2543, NULL, '2025-06-27 21:48:34');
INSERT INTO `sys_job_log` VALUES (621, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:49:00', '2025-06-27 21:49:02', 2451, NULL, '2025-06-27 21:49:04');
INSERT INTO `sys_job_log` VALUES (622, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:49:30', '2025-06-27 21:49:33', 2541, NULL, '2025-06-27 21:49:34');
INSERT INTO `sys_job_log` VALUES (623, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:50:00', '2025-06-27 21:50:02', 2457, NULL, '2025-06-27 21:50:04');
INSERT INTO `sys_job_log` VALUES (624, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:50:30', '2025-06-27 21:50:32', 2450, NULL, '2025-06-27 21:50:33');
INSERT INTO `sys_job_log` VALUES (625, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:51:00', '2025-06-27 21:51:03', 2667, NULL, '2025-06-27 21:51:04');
INSERT INTO `sys_job_log` VALUES (626, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:51:30', '2025-06-27 21:51:32', 2444, NULL, '2025-06-27 21:51:34');
INSERT INTO `sys_job_log` VALUES (627, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:52:00', '2025-06-27 21:52:03', 2587, NULL, '2025-06-27 21:52:04');
INSERT INTO `sys_job_log` VALUES (628, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:52:30', '2025-06-27 21:52:33', 2620, NULL, '2025-06-27 21:52:34');
INSERT INTO `sys_job_log` VALUES (629, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:53:00', '2025-06-27 21:53:03', 2674, NULL, '2025-06-27 21:53:04');
INSERT INTO `sys_job_log` VALUES (630, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:53:30', '2025-06-27 21:53:33', 3092, NULL, '2025-06-27 21:53:34');
INSERT INTO `sys_job_log` VALUES (631, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:54:00', '2025-06-27 21:54:02', 2318, NULL, '2025-06-27 21:54:03');
INSERT INTO `sys_job_log` VALUES (632, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:54:30', '2025-06-27 21:54:33', 2575, NULL, '2025-06-27 21:54:33');
INSERT INTO `sys_job_log` VALUES (633, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:55:00', '2025-06-27 21:55:02', 2473, NULL, '2025-06-27 21:55:04');
INSERT INTO `sys_job_log` VALUES (634, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:55:30', '2025-06-27 21:55:32', 2373, NULL, '2025-06-27 21:55:33');
INSERT INTO `sys_job_log` VALUES (635, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:56:00', '2025-06-27 21:56:03', 2582, NULL, '2025-06-27 21:56:04');
INSERT INTO `sys_job_log` VALUES (636, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:56:30', '2025-06-27 21:56:33', 2698, NULL, '2025-06-27 21:56:34');
INSERT INTO `sys_job_log` VALUES (637, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:57:00', '2025-06-27 21:57:03', 2652, NULL, '2025-06-27 21:57:03');
INSERT INTO `sys_job_log` VALUES (638, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:57:30', '2025-06-27 21:57:33', 2611, NULL, '2025-06-27 21:57:34');
INSERT INTO `sys_job_log` VALUES (639, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:58:00', '2025-06-27 21:58:03', 2607, NULL, '2025-06-27 21:58:04');
INSERT INTO `sys_job_log` VALUES (640, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:58:30', '2025-06-27 21:58:32', 2259, NULL, '2025-06-27 21:58:33');
INSERT INTO `sys_job_log` VALUES (641, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:59:00', '2025-06-27 21:59:03', 2616, NULL, '2025-06-27 21:59:04');
INSERT INTO `sys_job_log` VALUES (642, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 21:59:30', '2025-06-27 21:59:33', 2934, NULL, '2025-06-27 21:59:34');
INSERT INTO `sys_job_log` VALUES (643, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:00:00', '2025-06-27 22:00:03', 2602, NULL, '2025-06-27 22:00:04');
INSERT INTO `sys_job_log` VALUES (644, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:00:30', '2025-06-27 22:00:33', 2540, NULL, '2025-06-27 22:00:34');
INSERT INTO `sys_job_log` VALUES (645, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:01:00', '2025-06-27 22:01:03', 2528, NULL, '2025-06-27 22:01:03');
INSERT INTO `sys_job_log` VALUES (646, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:01:30', '2025-06-27 22:01:33', 2648, NULL, '2025-06-27 22:01:34');
INSERT INTO `sys_job_log` VALUES (647, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:02:00', '2025-06-27 22:02:03', 2640, NULL, '2025-06-27 22:02:04');
INSERT INTO `sys_job_log` VALUES (648, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:02:30', '2025-06-27 22:02:33', 2551, NULL, '2025-06-27 22:02:34');
INSERT INTO `sys_job_log` VALUES (649, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:03:00', '2025-06-27 22:03:03', 2529, NULL, '2025-06-27 22:03:04');
INSERT INTO `sys_job_log` VALUES (650, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:03:30', '2025-06-27 22:03:33', 2539, NULL, '2025-06-27 22:03:34');
INSERT INTO `sys_job_log` VALUES (651, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:04:00', '2025-06-27 22:04:02', 2435, NULL, '2025-06-27 22:04:04');
INSERT INTO `sys_job_log` VALUES (652, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:04:30', '2025-06-27 22:04:33', 2548, NULL, '2025-06-27 22:04:34');
INSERT INTO `sys_job_log` VALUES (653, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:05:00', '2025-06-27 22:05:02', 2456, NULL, '2025-06-27 22:05:04');
INSERT INTO `sys_job_log` VALUES (654, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:05:30', '2025-06-27 22:05:33', 2570, NULL, '2025-06-27 22:05:33');
INSERT INTO `sys_job_log` VALUES (655, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:06:00', '2025-06-27 22:06:02', 2449, NULL, '2025-06-27 22:06:04');
INSERT INTO `sys_job_log` VALUES (656, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:06:30', '2025-06-27 22:06:33', 2552, NULL, '2025-06-27 22:06:34');
INSERT INTO `sys_job_log` VALUES (657, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:07:00', '2025-06-27 22:07:02', 2275, NULL, '2025-06-27 22:07:03');
INSERT INTO `sys_job_log` VALUES (658, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:07:30', '2025-06-27 22:07:33', 2674, NULL, '2025-06-27 22:07:34');
INSERT INTO `sys_job_log` VALUES (659, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:08:00', '2025-06-27 22:08:03', 2656, NULL, '2025-06-27 22:08:04');
INSERT INTO `sys_job_log` VALUES (660, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:08:30', '2025-06-27 22:08:32', 2462, NULL, '2025-06-27 22:08:33');
INSERT INTO `sys_job_log` VALUES (661, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:09:00', '2025-06-27 22:09:03', 2529, NULL, '2025-06-27 22:09:04');
INSERT INTO `sys_job_log` VALUES (662, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:09:30', '2025-06-27 22:09:32', 2272, NULL, '2025-06-27 22:09:33');
INSERT INTO `sys_job_log` VALUES (663, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:10:00', '2025-06-27 22:10:03', 2675, NULL, '2025-06-27 22:10:04');
INSERT INTO `sys_job_log` VALUES (664, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:10:30', '2025-06-27 22:10:32', 2281, NULL, '2025-06-27 22:10:33');
INSERT INTO `sys_job_log` VALUES (665, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:11:00', '2025-06-27 22:11:02', 2405, NULL, '2025-06-27 22:11:03');
INSERT INTO `sys_job_log` VALUES (666, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:11:30', '2025-06-27 22:11:32', 2459, NULL, '2025-06-27 22:11:33');
INSERT INTO `sys_job_log` VALUES (667, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:12:00', '2025-06-27 22:12:03', 2501, NULL, '2025-06-27 22:12:03');
INSERT INTO `sys_job_log` VALUES (668, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:12:30', '2025-06-27 22:12:32', 2480, NULL, '2025-06-27 22:12:34');
INSERT INTO `sys_job_log` VALUES (669, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:13:00', '2025-06-27 22:13:03', 2622, NULL, '2025-06-27 22:13:04');
INSERT INTO `sys_job_log` VALUES (670, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:13:30', '2025-06-27 22:13:33', 2612, NULL, '2025-06-27 22:13:34');
INSERT INTO `sys_job_log` VALUES (671, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:14:00', '2025-06-27 22:14:03', 2609, NULL, '2025-06-27 22:14:04');
INSERT INTO `sys_job_log` VALUES (672, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:14:30', '2025-06-27 22:14:33', 2508, NULL, '2025-06-27 22:14:34');
INSERT INTO `sys_job_log` VALUES (673, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:15:00', '2025-06-27 22:15:03', 2613, NULL, '2025-06-27 22:15:04');
INSERT INTO `sys_job_log` VALUES (674, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:15:30', '2025-06-27 22:15:33', 2624, NULL, '2025-06-27 22:15:34');
INSERT INTO `sys_job_log` VALUES (675, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:16:30', '2025-06-27 22:16:33', 2618, NULL, '2025-06-27 22:16:34');
INSERT INTO `sys_job_log` VALUES (676, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:17:00', '2025-06-27 22:17:03', 2681, NULL, '2025-06-27 22:17:04');
INSERT INTO `sys_job_log` VALUES (677, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:17:30', '2025-06-27 22:17:32', 2382, NULL, '2025-06-27 22:17:33');
INSERT INTO `sys_job_log` VALUES (678, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:18:00', '2025-06-27 22:18:02', 2459, NULL, '2025-06-27 22:18:03');
INSERT INTO `sys_job_log` VALUES (679, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:18:30', '2025-06-27 22:18:32', 2247, NULL, '2025-06-27 22:18:33');
INSERT INTO `sys_job_log` VALUES (680, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:19:00', '2025-06-27 22:19:02', 2269, NULL, '2025-06-27 22:19:03');
INSERT INTO `sys_job_log` VALUES (681, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:19:30', '2025-06-27 22:19:32', 2441, NULL, '2025-06-27 22:19:34');
INSERT INTO `sys_job_log` VALUES (682, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:20:00', '2025-06-27 22:20:02', 2257, NULL, '2025-06-27 22:20:03');
INSERT INTO `sys_job_log` VALUES (683, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:20:30', '2025-06-27 22:20:33', 2561, NULL, '2025-06-27 22:20:34');
INSERT INTO `sys_job_log` VALUES (684, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:21:00', '2025-06-27 22:21:03', 2504, NULL, '2025-06-27 22:21:04');
INSERT INTO `sys_job_log` VALUES (685, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:21:30', '2025-06-27 22:21:32', 2455, NULL, '2025-06-27 22:21:34');
INSERT INTO `sys_job_log` VALUES (686, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:22:00', '2025-06-27 22:22:03', 2539, NULL, '2025-06-27 22:22:04');
INSERT INTO `sys_job_log` VALUES (687, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:22:30', '2025-06-27 22:22:33', 2662, NULL, '2025-06-27 22:22:34');
INSERT INTO `sys_job_log` VALUES (688, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:23:00', '2025-06-27 22:23:03', 2667, NULL, '2025-06-27 22:23:04');
INSERT INTO `sys_job_log` VALUES (689, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:23:30', '2025-06-27 22:23:33', 2556, NULL, '2025-06-27 22:23:34');
INSERT INTO `sys_job_log` VALUES (690, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:24:00', '2025-06-27 22:24:03', 2579, NULL, '2025-06-27 22:24:04');
INSERT INTO `sys_job_log` VALUES (691, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:24:30', '2025-06-27 22:24:33', 2576, NULL, '2025-06-27 22:24:34');
INSERT INTO `sys_job_log` VALUES (692, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:25:00', '2025-06-27 22:25:03', 2572, NULL, '2025-06-27 22:25:03');
INSERT INTO `sys_job_log` VALUES (693, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:25:30', '2025-06-27 22:25:32', 2354, NULL, '2025-06-27 22:25:33');
INSERT INTO `sys_job_log` VALUES (694, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:26:00', '2025-06-27 22:26:03', 2584, NULL, '2025-06-27 22:26:04');
INSERT INTO `sys_job_log` VALUES (695, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:26:30', '2025-06-27 22:26:32', 2480, NULL, '2025-06-27 22:26:34');
INSERT INTO `sys_job_log` VALUES (696, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:27:00', '2025-06-27 22:27:02', 2487, NULL, '2025-06-27 22:27:04');
INSERT INTO `sys_job_log` VALUES (697, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:27:30', '2025-06-27 22:27:32', 2482, NULL, '2025-06-27 22:27:34');
INSERT INTO `sys_job_log` VALUES (698, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:28:00', '2025-06-27 22:28:02', 2231, NULL, '2025-06-27 22:28:03');
INSERT INTO `sys_job_log` VALUES (699, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:28:30', '2025-06-27 22:28:33', 2646, NULL, '2025-06-27 22:28:34');
INSERT INTO `sys_job_log` VALUES (700, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:29:00', '2025-06-27 22:29:02', 2318, NULL, '2025-06-27 22:29:03');
INSERT INTO `sys_job_log` VALUES (701, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:29:30', '2025-06-27 22:29:32', 2477, NULL, '2025-06-27 22:29:33');
INSERT INTO `sys_job_log` VALUES (702, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:30:00', '2025-06-27 22:30:02', 2401, NULL, '2025-06-27 22:30:03');
INSERT INTO `sys_job_log` VALUES (703, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:30:30', '2025-06-27 22:30:33', 2605, NULL, '2025-06-27 22:30:34');
INSERT INTO `sys_job_log` VALUES (704, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:31:00', '2025-06-27 22:31:03', 2519, NULL, '2025-06-27 22:31:03');
INSERT INTO `sys_job_log` VALUES (705, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:31:30', '2025-06-27 22:31:33', 2541, NULL, '2025-06-27 22:31:34');
INSERT INTO `sys_job_log` VALUES (706, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:32:00', '2025-06-27 22:32:02', 2311, NULL, '2025-06-27 22:32:03');
INSERT INTO `sys_job_log` VALUES (707, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:32:30', '2025-06-27 22:32:33', 2527, NULL, '2025-06-27 22:32:34');
INSERT INTO `sys_job_log` VALUES (708, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:33:00', '2025-06-27 22:33:02', 2459, NULL, '2025-06-27 22:33:04');
INSERT INTO `sys_job_log` VALUES (709, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:33:30', '2025-06-27 22:33:32', 2230, NULL, '2025-06-27 22:33:33');
INSERT INTO `sys_job_log` VALUES (710, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:34:00', '2025-06-27 22:34:02', 2447, NULL, '2025-06-27 22:34:04');
INSERT INTO `sys_job_log` VALUES (711, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:34:30', '2025-06-27 22:34:32', 2438, NULL, '2025-06-27 22:34:34');
INSERT INTO `sys_job_log` VALUES (712, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:35:00', '2025-06-27 22:35:02', 2230, NULL, '2025-06-27 22:35:03');
INSERT INTO `sys_job_log` VALUES (713, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:35:30', '2025-06-27 22:35:32', 2490, NULL, '2025-06-27 22:35:34');
INSERT INTO `sys_job_log` VALUES (714, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:36:00', '2025-06-27 22:36:02', 2412, NULL, '2025-06-27 22:36:03');
INSERT INTO `sys_job_log` VALUES (715, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:36:30', '2025-06-27 22:36:32', 2449, NULL, '2025-06-27 22:36:33');
INSERT INTO `sys_job_log` VALUES (716, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:37:00', '2025-06-27 22:37:02', 2242, NULL, '2025-06-27 22:37:03');
INSERT INTO `sys_job_log` VALUES (717, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:37:30', '2025-06-27 22:37:33', 2555, NULL, '2025-06-27 22:37:33');
INSERT INTO `sys_job_log` VALUES (718, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:38:00', '2025-06-27 22:38:02', 2229, NULL, '2025-06-27 22:38:03');
INSERT INTO `sys_job_log` VALUES (719, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:38:30', '2025-06-27 22:38:33', 2665, NULL, '2025-06-27 22:38:34');
INSERT INTO `sys_job_log` VALUES (720, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:39:00', '2025-06-27 22:39:03', 2569, NULL, '2025-06-27 22:39:04');
INSERT INTO `sys_job_log` VALUES (721, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:39:30', '2025-06-27 22:39:33', 2575, NULL, '2025-06-27 22:39:34');
INSERT INTO `sys_job_log` VALUES (722, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:40:00', '2025-06-27 22:40:03', 2588, NULL, '2025-06-27 22:40:04');
INSERT INTO `sys_job_log` VALUES (723, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:40:30', '2025-06-27 22:40:32', 2475, NULL, '2025-06-27 22:40:34');
INSERT INTO `sys_job_log` VALUES (724, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:41:00', '2025-06-27 22:41:03', 2572, NULL, '2025-06-27 22:41:04');
INSERT INTO `sys_job_log` VALUES (725, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:41:30', '2025-06-27 22:41:33', 2558, NULL, '2025-06-27 22:41:34');
INSERT INTO `sys_job_log` VALUES (726, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:42:00', '2025-06-27 22:42:03', 2588, NULL, '2025-06-27 22:42:04');
INSERT INTO `sys_job_log` VALUES (727, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:42:30', '2025-06-27 22:42:32', 2477, NULL, '2025-06-27 22:42:33');
INSERT INTO `sys_job_log` VALUES (728, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:43:00', '2025-06-27 22:43:03', 2601, NULL, '2025-06-27 22:43:04');
INSERT INTO `sys_job_log` VALUES (729, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:43:30', '2025-06-27 22:43:33', 2593, NULL, '2025-06-27 22:43:33');
INSERT INTO `sys_job_log` VALUES (730, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:44:00', '2025-06-27 22:44:03', 2662, NULL, '2025-06-27 22:44:04');
INSERT INTO `sys_job_log` VALUES (731, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:44:30', '2025-06-27 22:44:32', 2365, NULL, '2025-06-27 22:44:33');
INSERT INTO `sys_job_log` VALUES (732, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:45:00', '2025-06-27 22:45:02', 2365, NULL, '2025-06-27 22:45:03');
INSERT INTO `sys_job_log` VALUES (733, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:45:30', '2025-06-27 22:45:32', 2461, NULL, '2025-06-27 22:45:33');
INSERT INTO `sys_job_log` VALUES (734, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:46:00', '2025-06-27 22:46:03', 2637, NULL, '2025-06-27 22:46:04');
INSERT INTO `sys_job_log` VALUES (735, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:46:30', '2025-06-27 22:46:33', 2610, NULL, '2025-06-27 22:46:34');
INSERT INTO `sys_job_log` VALUES (736, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:47:00', '2025-06-27 22:47:03', 2647, NULL, '2025-06-27 22:47:04');
INSERT INTO `sys_job_log` VALUES (737, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:47:30', '2025-06-27 22:47:33', 2632, NULL, '2025-06-27 22:47:34');
INSERT INTO `sys_job_log` VALUES (738, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:48:00', '2025-06-27 22:48:03', 2695, NULL, '2025-06-27 22:48:04');
INSERT INTO `sys_job_log` VALUES (739, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:48:30', '2025-06-27 22:48:33', 2492, NULL, '2025-06-27 22:48:33');
INSERT INTO `sys_job_log` VALUES (740, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:49:00', '2025-06-27 22:49:02', 2291, NULL, '2025-06-27 22:49:03');
INSERT INTO `sys_job_log` VALUES (741, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:49:30', '2025-06-27 22:49:33', 2648, NULL, '2025-06-27 22:49:34');
INSERT INTO `sys_job_log` VALUES (742, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:50:00', '2025-06-27 22:50:03', 2556, NULL, '2025-06-27 22:50:04');
INSERT INTO `sys_job_log` VALUES (743, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:50:30', '2025-06-27 22:50:33', 2496, NULL, '2025-06-27 22:50:34');
INSERT INTO `sys_job_log` VALUES (744, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:51:00', '2025-06-27 22:51:03', 2554, NULL, '2025-06-27 22:51:04');
INSERT INTO `sys_job_log` VALUES (745, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:51:30', '2025-06-27 22:51:33', 2554, NULL, '2025-06-27 22:51:34');
INSERT INTO `sys_job_log` VALUES (746, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:52:00', '2025-06-27 22:52:02', 2432, NULL, '2025-06-27 22:52:04');
INSERT INTO `sys_job_log` VALUES (747, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:52:30', '2025-06-27 22:52:33', 2656, NULL, '2025-06-27 22:52:34');
INSERT INTO `sys_job_log` VALUES (748, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:53:00', '2025-06-27 22:53:03', 2659, NULL, '2025-06-27 22:53:04');
INSERT INTO `sys_job_log` VALUES (749, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:53:30', '2025-06-27 22:53:33', 2662, NULL, '2025-06-27 22:53:34');
INSERT INTO `sys_job_log` VALUES (750, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:54:00', '2025-06-27 22:54:03', 2570, NULL, '2025-06-27 22:54:04');
INSERT INTO `sys_job_log` VALUES (751, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:54:30', '2025-06-27 22:54:33', 2583, NULL, '2025-06-27 22:54:34');
INSERT INTO `sys_job_log` VALUES (752, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:55:00', '2025-06-27 22:55:02', 2463, NULL, '2025-06-27 22:55:04');
INSERT INTO `sys_job_log` VALUES (753, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:55:30', '2025-06-27 22:55:33', 2592, NULL, '2025-06-27 22:55:34');
INSERT INTO `sys_job_log` VALUES (754, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:56:00', '2025-06-27 22:56:03', 2588, NULL, '2025-06-27 22:56:04');
INSERT INTO `sys_job_log` VALUES (755, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:56:30', '2025-06-27 22:56:33', 2683, NULL, '2025-06-27 22:56:34');
INSERT INTO `sys_job_log` VALUES (756, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:57:00', '2025-06-27 22:57:02', 2479, NULL, '2025-06-27 22:57:04');
INSERT INTO `sys_job_log` VALUES (757, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:57:30', '2025-06-27 22:57:32', 2439, NULL, '2025-06-27 22:57:33');
INSERT INTO `sys_job_log` VALUES (758, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:58:00', '2025-06-27 22:58:03', 2501, NULL, '2025-06-27 22:58:03');
INSERT INTO `sys_job_log` VALUES (759, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:58:30', '2025-06-27 22:58:32', 2321, NULL, '2025-06-27 22:58:33');
INSERT INTO `sys_job_log` VALUES (760, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:59:00', '2025-06-27 22:59:03', 2497, NULL, '2025-06-27 22:59:04');
INSERT INTO `sys_job_log` VALUES (761, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 22:59:30', '2025-06-27 22:59:33', 2602, NULL, '2025-06-27 22:59:34');
INSERT INTO `sys_job_log` VALUES (762, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:00:00', '2025-06-27 23:00:03', 2611, NULL, '2025-06-27 23:00:04');
INSERT INTO `sys_job_log` VALUES (763, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:00:30', '2025-06-27 23:00:33', 2605, NULL, '2025-06-27 23:00:34');
INSERT INTO `sys_job_log` VALUES (764, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:01:00', '2025-06-27 23:01:03', 2611, NULL, '2025-06-27 23:01:04');
INSERT INTO `sys_job_log` VALUES (765, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:01:30', '2025-06-27 23:01:33', 2559, NULL, '2025-06-27 23:01:34');
INSERT INTO `sys_job_log` VALUES (766, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:02:00', '2025-06-27 23:02:03', 2561, NULL, '2025-06-27 23:02:04');
INSERT INTO `sys_job_log` VALUES (767, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:02:30', '2025-06-27 23:02:33', 2620, NULL, '2025-06-27 23:02:34');
INSERT INTO `sys_job_log` VALUES (768, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:03:00', '2025-06-27 23:03:03', 2602, NULL, '2025-06-27 23:03:04');
INSERT INTO `sys_job_log` VALUES (769, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:03:30', '2025-06-27 23:03:33', 2631, NULL, '2025-06-27 23:03:34');
INSERT INTO `sys_job_log` VALUES (770, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:04:00', '2025-06-27 23:04:02', 2432, NULL, '2025-06-27 23:04:03');
INSERT INTO `sys_job_log` VALUES (771, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:04:30', '2025-06-27 23:04:33', 2532, NULL, '2025-06-27 23:04:34');
INSERT INTO `sys_job_log` VALUES (772, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:05:00', '2025-06-27 23:05:03', 2526, NULL, '2025-06-27 23:05:04');
INSERT INTO `sys_job_log` VALUES (773, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:05:30', '2025-06-27 23:05:32', 2435, NULL, '2025-06-27 23:05:34');
INSERT INTO `sys_job_log` VALUES (774, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:06:00', '2025-06-27 23:06:02', 2331, NULL, '2025-06-27 23:06:03');
INSERT INTO `sys_job_log` VALUES (775, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:06:30', '2025-06-27 23:06:33', 2555, NULL, '2025-06-27 23:06:34');
INSERT INTO `sys_job_log` VALUES (776, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:07:00', '2025-06-27 23:07:03', 2544, NULL, '2025-06-27 23:07:04');
INSERT INTO `sys_job_log` VALUES (777, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:07:30', '2025-06-27 23:07:33', 2602, NULL, '2025-06-27 23:07:33');
INSERT INTO `sys_job_log` VALUES (778, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:08:00', '2025-06-27 23:08:03', 2541, NULL, '2025-06-27 23:08:04');
INSERT INTO `sys_job_log` VALUES (779, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:08:30', '2025-06-27 23:08:33', 2675, NULL, '2025-06-27 23:08:34');
INSERT INTO `sys_job_log` VALUES (780, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:09:00', '2025-06-27 23:09:03', 2647, NULL, '2025-06-27 23:09:04');
INSERT INTO `sys_job_log` VALUES (781, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:09:30', '2025-06-27 23:09:33', 2603, NULL, '2025-06-27 23:09:34');
INSERT INTO `sys_job_log` VALUES (782, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:10:00', '2025-06-27 23:10:03', 2569, NULL, '2025-06-27 23:10:04');
INSERT INTO `sys_job_log` VALUES (783, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:10:30', '2025-06-27 23:10:32', 2475, NULL, '2025-06-27 23:10:33');
INSERT INTO `sys_job_log` VALUES (784, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:11:00', '2025-06-27 23:11:03', 2683, NULL, '2025-06-27 23:11:04');
INSERT INTO `sys_job_log` VALUES (785, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:11:30', '2025-06-27 23:11:32', 2469, NULL, '2025-06-27 23:11:33');
INSERT INTO `sys_job_log` VALUES (786, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:12:00', '2025-06-27 23:12:02', 2262, NULL, '2025-06-27 23:12:03');
INSERT INTO `sys_job_log` VALUES (787, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:12:30', '2025-06-27 23:12:32', 2376, NULL, '2025-06-27 23:12:33');
INSERT INTO `sys_job_log` VALUES (788, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:13:00', '2025-06-27 23:13:02', 2416, NULL, '2025-06-27 23:13:03');
INSERT INTO `sys_job_log` VALUES (789, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:13:30', '2025-06-27 23:13:33', 2608, NULL, '2025-06-27 23:13:34');
INSERT INTO `sys_job_log` VALUES (790, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:14:00', '2025-06-27 23:14:02', 2254, NULL, '2025-06-27 23:14:03');
INSERT INTO `sys_job_log` VALUES (791, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:14:30', '2025-06-27 23:14:32', 2249, NULL, '2025-06-27 23:14:33');
INSERT INTO `sys_job_log` VALUES (792, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:15:00', '2025-06-27 23:15:03', 2496, NULL, '2025-06-27 23:15:03');
INSERT INTO `sys_job_log` VALUES (793, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:15:30', '2025-06-27 23:15:33', 2600, NULL, '2025-06-27 23:15:34');
INSERT INTO `sys_job_log` VALUES (794, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:16:00', '2025-06-27 23:16:03', 2511, NULL, '2025-06-27 23:16:04');
INSERT INTO `sys_job_log` VALUES (795, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:16:30', '2025-06-27 23:16:33', 2601, NULL, '2025-06-27 23:16:34');
INSERT INTO `sys_job_log` VALUES (796, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:17:00', '2025-06-27 23:17:03', 2622, NULL, '2025-06-27 23:17:04');
INSERT INTO `sys_job_log` VALUES (797, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:17:30', '2025-06-27 23:17:32', 2273, NULL, '2025-06-27 23:17:33');
INSERT INTO `sys_job_log` VALUES (798, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:18:00', '2025-06-27 23:18:03', 2618, NULL, '2025-06-27 23:18:04');
INSERT INTO `sys_job_log` VALUES (799, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:18:30', '2025-06-27 23:18:33', 2626, NULL, '2025-06-27 23:18:34');
INSERT INTO `sys_job_log` VALUES (800, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:19:00', '2025-06-27 23:19:03', 2531, NULL, '2025-06-27 23:19:04');
INSERT INTO `sys_job_log` VALUES (801, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:19:30', '2025-06-27 23:19:32', 2411, NULL, '2025-06-27 23:19:33');
INSERT INTO `sys_job_log` VALUES (802, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:20:00', '2025-06-27 23:20:03', 2539, NULL, '2025-06-27 23:20:03');
INSERT INTO `sys_job_log` VALUES (803, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:20:30', '2025-06-27 23:20:32', 2449, NULL, '2025-06-27 23:20:34');
INSERT INTO `sys_job_log` VALUES (804, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:21:00', '2025-06-27 23:21:03', 2547, NULL, '2025-06-27 23:21:04');
INSERT INTO `sys_job_log` VALUES (805, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:21:30', '2025-06-27 23:21:33', 2636, NULL, '2025-06-27 23:21:34');
INSERT INTO `sys_job_log` VALUES (806, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:22:00', '2025-06-27 23:22:03', 2547, NULL, '2025-06-27 23:22:04');
INSERT INTO `sys_job_log` VALUES (807, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:22:30', '2025-06-27 23:22:33', 2653, NULL, '2025-06-27 23:22:34');
INSERT INTO `sys_job_log` VALUES (808, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:23:00', '2025-06-27 23:23:03', 2664, NULL, '2025-06-27 23:23:04');
INSERT INTO `sys_job_log` VALUES (809, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:23:30', '2025-06-27 23:23:33', 2658, NULL, '2025-06-27 23:23:34');
INSERT INTO `sys_job_log` VALUES (810, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:24:00', '2025-06-27 23:24:03', 2560, NULL, '2025-06-27 23:24:04');
INSERT INTO `sys_job_log` VALUES (811, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:24:30', '2025-06-27 23:24:33', 2573, NULL, '2025-06-27 23:24:34');
INSERT INTO `sys_job_log` VALUES (812, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:25:00', '2025-06-27 23:25:02', 2417, NULL, '2025-06-27 23:25:04');
INSERT INTO `sys_job_log` VALUES (813, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:25:30', '2025-06-27 23:25:32', 2477, NULL, '2025-06-27 23:25:34');
INSERT INTO `sys_job_log` VALUES (814, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:26:00', '2025-06-27 23:26:02', 2469, NULL, '2025-06-27 23:26:04');
INSERT INTO `sys_job_log` VALUES (815, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:26:30', '2025-06-27 23:26:32', 2484, NULL, '2025-06-27 23:26:34');
INSERT INTO `sys_job_log` VALUES (816, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:27:00', '2025-06-27 23:27:03', 2607, NULL, '2025-06-27 23:27:04');
INSERT INTO `sys_job_log` VALUES (817, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:27:30', '2025-06-27 23:27:33', 2578, NULL, '2025-06-27 23:27:34');
INSERT INTO `sys_job_log` VALUES (818, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:28:00', '2025-06-27 23:28:03', 2595, NULL, '2025-06-27 23:28:04');
INSERT INTO `sys_job_log` VALUES (819, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:28:30', '2025-06-27 23:28:32', 2391, NULL, '2025-06-27 23:28:33');
INSERT INTO `sys_job_log` VALUES (820, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:29:00', '2025-06-27 23:29:02', 2447, NULL, '2025-06-27 23:29:03');
INSERT INTO `sys_job_log` VALUES (821, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:29:30', '2025-06-27 23:29:33', 2609, NULL, '2025-06-27 23:29:33');
INSERT INTO `sys_job_log` VALUES (822, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:30:00', '2025-06-27 23:30:02', 2262, NULL, '2025-06-27 23:30:03');
INSERT INTO `sys_job_log` VALUES (823, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:30:30', '2025-06-27 23:30:33', 2545, NULL, '2025-06-27 23:30:34');
INSERT INTO `sys_job_log` VALUES (824, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:31:00', '2025-06-27 23:31:03', 2606, NULL, '2025-06-27 23:31:04');
INSERT INTO `sys_job_log` VALUES (825, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:31:30', '2025-06-27 23:31:33', 2616, NULL, '2025-06-27 23:31:34');
INSERT INTO `sys_job_log` VALUES (826, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:32:00', '2025-06-27 23:32:03', 2622, NULL, '2025-06-27 23:32:04');
INSERT INTO `sys_job_log` VALUES (827, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:32:30', '2025-06-27 23:32:33', 2620, NULL, '2025-06-27 23:32:34');
INSERT INTO `sys_job_log` VALUES (828, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:33:00', '2025-06-27 23:33:02', 2389, NULL, '2025-06-27 23:33:03');
INSERT INTO `sys_job_log` VALUES (829, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:33:30', '2025-06-27 23:33:33', 2620, NULL, '2025-06-27 23:33:34');
INSERT INTO `sys_job_log` VALUES (830, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:34:00', '2025-06-27 23:34:03', 2544, NULL, '2025-06-27 23:34:04');
INSERT INTO `sys_job_log` VALUES (831, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:34:30', '2025-06-27 23:34:33', 2625, NULL, '2025-06-27 23:34:34');
INSERT INTO `sys_job_log` VALUES (832, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:35:00', '2025-06-27 23:35:03', 2544, NULL, '2025-06-27 23:35:04');
INSERT INTO `sys_job_log` VALUES (833, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:35:30', '2025-06-27 23:35:33', 2528, NULL, '2025-06-27 23:35:34');
INSERT INTO `sys_job_log` VALUES (834, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:36:00', '2025-06-27 23:36:03', 2544, NULL, '2025-06-27 23:36:04');
INSERT INTO `sys_job_log` VALUES (835, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:36:30', '2025-06-27 23:36:33', 2539, NULL, '2025-06-27 23:36:34');
INSERT INTO `sys_job_log` VALUES (836, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:37:00', '2025-06-27 23:37:02', 2297, NULL, '2025-06-27 23:37:03');
INSERT INTO `sys_job_log` VALUES (837, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:37:30', '2025-06-27 23:37:33', 2565, NULL, '2025-06-27 23:37:34');
INSERT INTO `sys_job_log` VALUES (838, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:38:00', '2025-06-27 23:38:03', 2559, NULL, '2025-06-27 23:38:04');
INSERT INTO `sys_job_log` VALUES (839, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:38:30', '2025-06-27 23:38:33', 2572, NULL, '2025-06-27 23:38:34');
INSERT INTO `sys_job_log` VALUES (840, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:39:00', '2025-06-27 23:39:03', 2572, NULL, '2025-06-27 23:39:04');
INSERT INTO `sys_job_log` VALUES (841, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:39:30', '2025-06-27 23:39:33', 2562, NULL, '2025-06-27 23:39:34');
INSERT INTO `sys_job_log` VALUES (842, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:40:00', '2025-06-27 23:40:03', 2562, NULL, '2025-06-27 23:40:04');
INSERT INTO `sys_job_log` VALUES (843, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:40:30', '2025-06-27 23:40:33', 2571, NULL, '2025-06-27 23:40:34');
INSERT INTO `sys_job_log` VALUES (844, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:41:00', '2025-06-27 23:41:02', 2330, NULL, '2025-06-27 23:41:03');
INSERT INTO `sys_job_log` VALUES (845, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:41:30', '2025-06-27 23:41:32', 2425, NULL, '2025-06-27 23:41:33');
INSERT INTO `sys_job_log` VALUES (846, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:42:00', '2025-06-27 23:42:02', 2482, NULL, '2025-06-27 23:42:04');
INSERT INTO `sys_job_log` VALUES (847, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:42:30', '2025-06-27 23:42:32', 2269, NULL, '2025-06-27 23:42:33');
INSERT INTO `sys_job_log` VALUES (848, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:43:00', '2025-06-27 23:43:03', 2586, NULL, '2025-06-27 23:43:04');
INSERT INTO `sys_job_log` VALUES (849, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:43:30', '2025-06-27 23:43:32', 2490, NULL, '2025-06-27 23:43:34');
INSERT INTO `sys_job_log` VALUES (850, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:44:00', '2025-06-27 23:44:03', 2603, NULL, '2025-06-27 23:44:04');
INSERT INTO `sys_job_log` VALUES (851, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:44:30', '2025-06-27 23:44:33', 2603, NULL, '2025-06-27 23:44:34');
INSERT INTO `sys_job_log` VALUES (852, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:45:00', '2025-06-27 23:45:03', 2619, NULL, '2025-06-27 23:45:04');
INSERT INTO `sys_job_log` VALUES (853, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:45:30', '2025-06-27 23:45:33', 2623, NULL, '2025-06-27 23:45:33');
INSERT INTO `sys_job_log` VALUES (854, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:46:00', '2025-06-27 23:46:03', 2620, NULL, '2025-06-27 23:46:04');
INSERT INTO `sys_job_log` VALUES (855, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:46:30', '2025-06-27 23:46:33', 2504, NULL, '2025-06-27 23:46:33');
INSERT INTO `sys_job_log` VALUES (856, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:47:00', '2025-06-27 23:47:03', 2524, NULL, '2025-06-27 23:47:04');
INSERT INTO `sys_job_log` VALUES (857, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:47:30', '2025-06-27 23:47:33', 2614, NULL, '2025-06-27 23:47:34');
INSERT INTO `sys_job_log` VALUES (858, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:48:00', '2025-06-27 23:48:03', 2530, NULL, '2025-06-27 23:48:04');
INSERT INTO `sys_job_log` VALUES (859, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:48:30', '2025-06-27 23:48:33', 2619, NULL, '2025-06-27 23:48:34');
INSERT INTO `sys_job_log` VALUES (860, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:49:00', '2025-06-27 23:49:02', 2357, NULL, '2025-06-27 23:49:03');
INSERT INTO `sys_job_log` VALUES (861, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:49:30', '2025-06-27 23:49:33', 2640, NULL, '2025-06-27 23:49:34');
INSERT INTO `sys_job_log` VALUES (862, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:50:00', '2025-06-27 23:50:02', 2274, NULL, '2025-06-27 23:50:03');
INSERT INTO `sys_job_log` VALUES (863, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:50:30', '2025-06-27 23:50:33', 2548, NULL, '2025-06-27 23:50:34');
INSERT INTO `sys_job_log` VALUES (864, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:51:00', '2025-06-27 23:51:03', 2648, NULL, '2025-06-27 23:51:04');
INSERT INTO `sys_job_log` VALUES (865, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:51:30', '2025-06-27 23:51:32', 2452, NULL, '2025-06-27 23:51:34');
INSERT INTO `sys_job_log` VALUES (866, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:52:00', '2025-06-27 23:52:02', 2258, NULL, '2025-06-27 23:52:03');
INSERT INTO `sys_job_log` VALUES (867, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:52:30', '2025-06-27 23:52:33', 2560, NULL, '2025-06-27 23:52:34');
INSERT INTO `sys_job_log` VALUES (868, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:53:00', '2025-06-27 23:53:02', 2273, NULL, '2025-06-27 23:53:03');
INSERT INTO `sys_job_log` VALUES (869, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:53:30', '2025-06-27 23:53:33', 2562, NULL, '2025-06-27 23:53:34');
INSERT INTO `sys_job_log` VALUES (870, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:54:00', '2025-06-27 23:54:03', 2672, NULL, '2025-06-27 23:54:04');
INSERT INTO `sys_job_log` VALUES (871, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:54:30', '2025-06-27 23:54:33', 2667, NULL, '2025-06-27 23:54:34');
INSERT INTO `sys_job_log` VALUES (872, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:55:00', '2025-06-27 23:55:02', 2423, NULL, '2025-06-27 23:55:03');
INSERT INTO `sys_job_log` VALUES (873, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:55:30', '2025-06-27 23:55:33', 2696, NULL, '2025-06-27 23:55:34');
INSERT INTO `sys_job_log` VALUES (874, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:56:00', '2025-06-27 23:56:03', 2590, NULL, '2025-06-27 23:56:04');
INSERT INTO `sys_job_log` VALUES (875, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:56:30', '2025-06-27 23:56:33', 2575, NULL, '2025-06-27 23:56:34');
INSERT INTO `sys_job_log` VALUES (876, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:57:00', '2025-06-27 23:57:03', 2495, NULL, '2025-06-27 23:57:03');
INSERT INTO `sys_job_log` VALUES (877, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:57:30', '2025-06-27 23:57:32', 2481, NULL, '2025-06-27 23:57:34');
INSERT INTO `sys_job_log` VALUES (878, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:58:00', '2025-06-27 23:58:03', 2585, NULL, '2025-06-27 23:58:04');
INSERT INTO `sys_job_log` VALUES (879, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:58:30', '2025-06-27 23:58:32', 2389, NULL, '2025-06-27 23:58:33');
INSERT INTO `sys_job_log` VALUES (880, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:59:00', '2025-06-27 23:59:02', 2320, NULL, '2025-06-27 23:59:03');
INSERT INTO `sys_job_log` VALUES (881, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-27 23:59:30', '2025-06-27 23:59:33', 2527, NULL, '2025-06-27 23:59:34');
INSERT INTO `sys_job_log` VALUES (882, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 00:00:00', '2025-06-28 00:00:02', 2240, NULL, '2025-06-28 00:00:03');
INSERT INTO `sys_job_log` VALUES (883, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 00:00:30', '2025-06-28 00:00:33', 2589, NULL, '2025-06-28 00:00:34');
INSERT INTO `sys_job_log` VALUES (884, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 00:01:00', '2025-06-28 00:01:02', 2237, NULL, '2025-06-28 00:01:03');
INSERT INTO `sys_job_log` VALUES (885, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 00:01:30', '2025-06-28 00:01:33', 2618, NULL, '2025-06-28 00:01:33');
INSERT INTO `sys_job_log` VALUES (886, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 00:02:00', '2025-06-28 00:02:03', 2505, NULL, '2025-06-28 00:02:03');
INSERT INTO `sys_job_log` VALUES (887, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 00:02:30', '2025-06-28 00:02:33', 2508, NULL, '2025-06-28 00:02:33');
INSERT INTO `sys_job_log` VALUES (888, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 00:03:00', '2025-06-28 00:03:02', 2468, NULL, '2025-06-28 00:03:03');
INSERT INTO `sys_job_log` VALUES (889, 2, 'logCleanTask', '日志清理任务', 1, '2025-06-28 11:26:30', '2025-06-28 11:26:32', 1350, NULL, '2025-06-28 11:26:32');
INSERT INTO `sys_job_log` VALUES (890, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 11:26:30', '2025-06-28 11:26:33', 2874, NULL, '2025-06-28 11:26:34');
INSERT INTO `sys_job_log` VALUES (891, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 13:27:03', '2025-06-28 13:27:07', 3770, NULL, '2025-06-28 13:27:08');
INSERT INTO `sys_job_log` VALUES (892, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 13:27:30', '2025-06-28 13:27:33', 2487, NULL, '2025-06-28 13:27:34');
INSERT INTO `sys_job_log` VALUES (893, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 13:28:01', '2025-06-28 13:28:04', 2595, NULL, '2025-06-28 13:28:05');
INSERT INTO `sys_job_log` VALUES (894, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 13:28:30', '2025-06-28 13:28:33', 2669, NULL, '2025-06-28 13:28:34');
INSERT INTO `sys_job_log` VALUES (895, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 18:57:36', '2025-06-28 18:57:38', 2703, NULL, '2025-06-28 18:57:39');
INSERT INTO `sys_job_log` VALUES (896, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 18:58:00', '2025-06-28 18:58:02', 2246, NULL, '2025-06-28 18:58:03');
INSERT INTO `sys_job_log` VALUES (897, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 18:58:30', '2025-06-28 18:58:33', 2532, NULL, '2025-06-28 18:58:34');
INSERT INTO `sys_job_log` VALUES (898, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 18:59:00', '2025-06-28 18:59:03', 2552, NULL, '2025-06-28 18:59:03');
INSERT INTO `sys_job_log` VALUES (899, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 18:59:30', '2025-06-28 18:59:32', 2423, NULL, '2025-06-28 18:59:33');
INSERT INTO `sys_job_log` VALUES (900, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:00:00', '2025-06-28 19:00:03', 2543, NULL, '2025-06-28 19:00:04');
INSERT INTO `sys_job_log` VALUES (901, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:00:30', '2025-06-28 19:00:33', 2538, NULL, '2025-06-28 19:00:34');
INSERT INTO `sys_job_log` VALUES (902, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:01:00', '2025-06-28 19:01:03', 2574, NULL, '2025-06-28 19:01:03');
INSERT INTO `sys_job_log` VALUES (903, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:01:30', '2025-06-28 19:01:33', 2662, NULL, '2025-06-28 19:01:34');
INSERT INTO `sys_job_log` VALUES (904, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:02:00', '2025-06-28 19:02:03', 2572, NULL, '2025-06-28 19:02:04');
INSERT INTO `sys_job_log` VALUES (905, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:02:30', '2025-06-28 19:02:33', 2493, NULL, '2025-06-28 19:02:33');
INSERT INTO `sys_job_log` VALUES (906, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:03:00', '2025-06-28 19:03:02', 2440, NULL, '2025-06-28 19:03:04');
INSERT INTO `sys_job_log` VALUES (907, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:03:30', '2025-06-28 19:03:33', 2682, NULL, '2025-06-28 19:03:34');
INSERT INTO `sys_job_log` VALUES (908, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:04:00', '2025-06-28 19:04:03', 2572, NULL, '2025-06-28 19:04:04');
INSERT INTO `sys_job_log` VALUES (909, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:04:30', '2025-06-28 19:04:33', 2590, NULL, '2025-06-28 19:04:34');
INSERT INTO `sys_job_log` VALUES (910, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:05:00', '2025-06-28 19:05:03', 2573, NULL, '2025-06-28 19:05:04');
INSERT INTO `sys_job_log` VALUES (911, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:05:30', '2025-06-28 19:05:33', 2588, NULL, '2025-06-28 19:05:34');
INSERT INTO `sys_job_log` VALUES (912, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:06:00', '2025-06-28 19:06:03', 2500, NULL, '2025-06-28 19:06:04');
INSERT INTO `sys_job_log` VALUES (913, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:06:30', '2025-06-28 19:06:33', 2622, NULL, '2025-06-28 19:06:34');
INSERT INTO `sys_job_log` VALUES (914, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:07:00', '2025-06-28 19:07:03', 2587, NULL, '2025-06-28 19:07:04');
INSERT INTO `sys_job_log` VALUES (915, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:07:30', '2025-06-28 19:07:32', 2470, NULL, '2025-06-28 19:07:40');
INSERT INTO `sys_job_log` VALUES (916, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:08:00', '2025-06-28 19:08:03', 2604, NULL, '2025-06-28 19:08:04');
INSERT INTO `sys_job_log` VALUES (917, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:08:30', '2025-06-28 19:08:33', 2640, NULL, '2025-06-28 19:08:34');
INSERT INTO `sys_job_log` VALUES (918, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:09:00', '2025-06-28 19:09:03', 2652, NULL, '2025-06-28 19:09:04');
INSERT INTO `sys_job_log` VALUES (919, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:09:30', '2025-06-28 19:09:33', 2654, NULL, '2025-06-28 19:09:34');
INSERT INTO `sys_job_log` VALUES (920, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:10:00', '2025-06-28 19:10:02', 2443, NULL, '2025-06-28 19:10:03');
INSERT INTO `sys_job_log` VALUES (921, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:10:30', '2025-06-28 19:10:33', 2658, NULL, '2025-06-28 19:10:34');
INSERT INTO `sys_job_log` VALUES (922, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:11:00', '2025-06-28 19:11:03', 2557, NULL, '2025-06-28 19:11:04');
INSERT INTO `sys_job_log` VALUES (923, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:11:30', '2025-06-28 19:11:33', 2592, NULL, '2025-06-28 19:11:34');
INSERT INTO `sys_job_log` VALUES (924, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:12:00', '2025-06-28 19:12:03', 2675, NULL, '2025-06-28 19:12:04');
INSERT INTO `sys_job_log` VALUES (925, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:12:30', '2025-06-28 19:12:33', 2576, NULL, '2025-06-28 19:12:34');
INSERT INTO `sys_job_log` VALUES (926, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:13:00', '2025-06-28 19:13:03', 2588, NULL, '2025-06-28 19:13:04');
INSERT INTO `sys_job_log` VALUES (927, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:13:30', '2025-06-28 19:13:33', 2595, NULL, '2025-06-28 19:13:34');
INSERT INTO `sys_job_log` VALUES (928, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:14:00', '2025-06-28 19:14:02', 2389, NULL, '2025-06-28 19:14:03');
INSERT INTO `sys_job_log` VALUES (929, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:14:30', '2025-06-28 19:14:33', 2479, NULL, '2025-06-28 19:14:33');
INSERT INTO `sys_job_log` VALUES (930, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:15:00', '2025-06-28 19:15:03', 2490, NULL, '2025-06-28 19:15:04');
INSERT INTO `sys_job_log` VALUES (931, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:15:30', '2025-06-28 19:15:33', 2609, NULL, '2025-06-28 19:15:34');
INSERT INTO `sys_job_log` VALUES (932, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:16:00', '2025-06-28 19:16:03', 2606, NULL, '2025-06-28 19:16:04');
INSERT INTO `sys_job_log` VALUES (933, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:16:30', '2025-06-28 19:16:33', 2593, NULL, '2025-06-28 19:16:34');
INSERT INTO `sys_job_log` VALUES (934, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:17:00', '2025-06-28 19:17:03', 2605, NULL, '2025-06-28 19:17:04');
INSERT INTO `sys_job_log` VALUES (935, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:17:30', '2025-06-28 19:17:33', 2493, NULL, '2025-06-28 19:17:34');
INSERT INTO `sys_job_log` VALUES (936, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:18:00', '2025-06-28 19:18:02', 2357, NULL, '2025-06-28 19:18:03');
INSERT INTO `sys_job_log` VALUES (937, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:18:30', '2025-06-28 19:18:33', 2607, NULL, '2025-06-28 19:18:34');
INSERT INTO `sys_job_log` VALUES (938, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:19:00', '2025-06-28 19:19:02', 2364, NULL, '2025-06-28 19:19:04');
INSERT INTO `sys_job_log` VALUES (939, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:19:30', '2025-06-28 19:19:33', 2525, NULL, '2025-06-28 19:19:34');
INSERT INTO `sys_job_log` VALUES (940, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:20:00', '2025-06-28 19:20:03', 2509, NULL, '2025-06-28 19:20:03');
INSERT INTO `sys_job_log` VALUES (941, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:20:30', '2025-06-28 19:20:33', 2523, NULL, '2025-06-28 19:20:34');
INSERT INTO `sys_job_log` VALUES (942, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:21:00', '2025-06-28 19:21:03', 2654, NULL, '2025-06-28 19:21:04');
INSERT INTO `sys_job_log` VALUES (943, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:21:30', '2025-06-28 19:21:33', 2623, NULL, '2025-06-28 19:21:34');
INSERT INTO `sys_job_log` VALUES (944, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:22:00', '2025-06-28 19:22:02', 2429, NULL, '2025-06-28 19:22:04');
INSERT INTO `sys_job_log` VALUES (945, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:22:30', '2025-06-28 19:22:33', 2527, NULL, '2025-06-28 19:22:34');
INSERT INTO `sys_job_log` VALUES (946, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:23:00', '2025-06-28 19:23:03', 2641, NULL, '2025-06-28 19:23:04');
INSERT INTO `sys_job_log` VALUES (947, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:23:30', '2025-06-28 19:23:33', 2644, NULL, '2025-06-28 19:23:34');
INSERT INTO `sys_job_log` VALUES (948, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:24:00', '2025-06-28 19:24:03', 2653, NULL, '2025-06-28 19:24:04');
INSERT INTO `sys_job_log` VALUES (949, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:24:30', '2025-06-28 19:24:33', 2545, NULL, '2025-06-28 19:24:34');
INSERT INTO `sys_job_log` VALUES (950, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:25:00', '2025-06-28 19:25:03', 2672, NULL, '2025-06-28 19:25:04');
INSERT INTO `sys_job_log` VALUES (951, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:25:30', '2025-06-28 19:25:33', 2559, NULL, '2025-06-28 19:25:34');
INSERT INTO `sys_job_log` VALUES (952, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:26:00', '2025-06-28 19:26:02', 2342, NULL, '2025-06-28 19:26:03');
INSERT INTO `sys_job_log` VALUES (953, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:26:30', '2025-06-28 19:26:33', 2554, NULL, '2025-06-28 19:26:34');
INSERT INTO `sys_job_log` VALUES (954, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:27:00', '2025-06-28 19:27:03', 2556, NULL, '2025-06-28 19:27:04');
INSERT INTO `sys_job_log` VALUES (955, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:27:30', '2025-06-28 19:27:33', 2533, NULL, '2025-06-28 19:27:33');
INSERT INTO `sys_job_log` VALUES (956, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:28:00', '2025-06-28 19:28:03', 2581, NULL, '2025-06-28 19:28:04');
INSERT INTO `sys_job_log` VALUES (957, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:28:30', '2025-06-28 19:28:33', 2575, NULL, '2025-06-28 19:28:34');
INSERT INTO `sys_job_log` VALUES (958, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:29:00', '2025-06-28 19:29:03', 2586, NULL, '2025-06-28 19:29:04');
INSERT INTO `sys_job_log` VALUES (959, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:29:30', '2025-06-28 19:29:33', 2588, NULL, '2025-06-28 19:29:34');
INSERT INTO `sys_job_log` VALUES (960, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:30:00', '2025-06-28 19:30:03', 2493, NULL, '2025-06-28 19:30:03');
INSERT INTO `sys_job_log` VALUES (961, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:30:30', '2025-06-28 19:30:33', 2510, NULL, '2025-06-28 19:30:34');
INSERT INTO `sys_job_log` VALUES (962, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:31:00', '2025-06-28 19:31:03', 2567, NULL, '2025-06-28 19:31:03');
INSERT INTO `sys_job_log` VALUES (963, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:31:30', '2025-06-28 19:31:33', 2610, NULL, '2025-06-28 19:31:34');
INSERT INTO `sys_job_log` VALUES (964, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:32:00', '2025-06-28 19:32:03', 2604, NULL, '2025-06-28 19:32:04');
INSERT INTO `sys_job_log` VALUES (965, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:32:30', '2025-06-28 19:32:33', 2623, NULL, '2025-06-28 19:32:34');
INSERT INTO `sys_job_log` VALUES (966, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:33:00', '2025-06-28 19:33:03', 2526, NULL, '2025-06-28 19:33:04');
INSERT INTO `sys_job_log` VALUES (967, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:33:30', '2025-06-28 19:33:33', 2609, NULL, '2025-06-28 19:33:34');
INSERT INTO `sys_job_log` VALUES (968, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:34:00', '2025-06-28 19:34:02', 2413, NULL, '2025-06-28 19:34:03');
INSERT INTO `sys_job_log` VALUES (969, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:34:30', '2025-06-28 19:34:33', 2608, NULL, '2025-06-28 19:34:34');
INSERT INTO `sys_job_log` VALUES (970, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:35:00', '2025-06-28 19:35:03', 2644, NULL, '2025-06-28 19:35:04');
INSERT INTO `sys_job_log` VALUES (971, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:35:30', '2025-06-28 19:35:33', 2524, NULL, '2025-06-28 19:35:34');
INSERT INTO `sys_job_log` VALUES (972, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:36:00', '2025-06-28 19:36:03', 2623, NULL, '2025-06-28 19:36:04');
INSERT INTO `sys_job_log` VALUES (973, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:36:30', '2025-06-28 19:36:33', 2663, NULL, '2025-06-28 19:36:34');
INSERT INTO `sys_job_log` VALUES (974, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:37:00', '2025-06-28 19:37:03', 2638, NULL, '2025-06-28 19:37:04');
INSERT INTO `sys_job_log` VALUES (975, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:37:30', '2025-06-28 19:37:33', 2530, NULL, '2025-06-28 19:37:34');
INSERT INTO `sys_job_log` VALUES (976, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:38:00', '2025-06-28 19:38:02', 2444, NULL, '2025-06-28 19:38:04');
INSERT INTO `sys_job_log` VALUES (977, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:38:30', '2025-06-28 19:38:33', 2660, NULL, '2025-06-28 19:38:34');
INSERT INTO `sys_job_log` VALUES (978, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:39:00', '2025-06-28 19:39:03', 2660, NULL, '2025-06-28 19:39:04');
INSERT INTO `sys_job_log` VALUES (979, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:39:30', '2025-06-28 19:39:33', 2579, NULL, '2025-06-28 19:39:34');
INSERT INTO `sys_job_log` VALUES (980, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:40:00', '2025-06-28 19:40:03', 2653, NULL, '2025-06-28 19:40:04');
INSERT INTO `sys_job_log` VALUES (981, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:40:30', '2025-06-28 19:40:33', 2509, NULL, '2025-06-28 19:40:34');
INSERT INTO `sys_job_log` VALUES (982, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:41:00', '2025-06-28 19:41:03', 2576, NULL, '2025-06-28 19:41:04');
INSERT INTO `sys_job_log` VALUES (983, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:41:30', '2025-06-28 19:41:33', 2525, NULL, '2025-06-28 19:41:34');
INSERT INTO `sys_job_log` VALUES (984, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:42:00', '2025-06-28 19:42:02', 2382, NULL, '2025-06-28 19:42:04');
INSERT INTO `sys_job_log` VALUES (985, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:42:30', '2025-06-28 19:42:32', 2478, NULL, '2025-06-28 19:42:33');
INSERT INTO `sys_job_log` VALUES (986, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:43:00', '2025-06-28 19:43:03', 2590, NULL, '2025-06-28 19:43:04');
INSERT INTO `sys_job_log` VALUES (987, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:43:30', '2025-06-28 19:43:33', 2595, NULL, '2025-06-28 19:43:34');
INSERT INTO `sys_job_log` VALUES (988, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:44:00', '2025-06-28 19:44:03', 2593, NULL, '2025-06-28 19:44:04');
INSERT INTO `sys_job_log` VALUES (989, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:44:30', '2025-06-28 19:44:33', 2595, NULL, '2025-06-28 19:44:34');
INSERT INTO `sys_job_log` VALUES (990, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:45:00', '2025-06-28 19:45:03', 2508, NULL, '2025-06-28 19:45:04');
INSERT INTO `sys_job_log` VALUES (991, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:45:30', '2025-06-28 19:45:33', 2687, NULL, '2025-06-28 19:45:34');
INSERT INTO `sys_job_log` VALUES (992, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:46:00', '2025-06-28 19:46:03', 2490, NULL, '2025-06-28 19:46:04');
INSERT INTO `sys_job_log` VALUES (993, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:46:30', '2025-06-28 19:46:33', 2611, NULL, '2025-06-28 19:46:34');
INSERT INTO `sys_job_log` VALUES (994, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:47:00', '2025-06-28 19:47:03', 2509, NULL, '2025-06-28 19:47:03');
INSERT INTO `sys_job_log` VALUES (995, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:47:30', '2025-06-28 19:47:33', 2576, NULL, '2025-06-28 19:47:34');
INSERT INTO `sys_job_log` VALUES (996, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:48:00', '2025-06-28 19:48:03', 2609, NULL, '2025-06-28 19:48:04');
INSERT INTO `sys_job_log` VALUES (997, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:48:30', '2025-06-28 19:48:33', 2604, NULL, '2025-06-28 19:48:34');
INSERT INTO `sys_job_log` VALUES (998, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:49:00', '2025-06-28 19:49:03', 2627, NULL, '2025-06-28 19:49:04');
INSERT INTO `sys_job_log` VALUES (999, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:49:30', '2025-06-28 19:49:33', 2621, NULL, '2025-06-28 19:49:34');
INSERT INTO `sys_job_log` VALUES (1000, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:50:00', '2025-06-28 19:50:03', 2620, NULL, '2025-06-28 19:50:04');
INSERT INTO `sys_job_log` VALUES (1001, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:50:30', '2025-06-28 19:50:33', 2624, NULL, '2025-06-28 19:50:34');
INSERT INTO `sys_job_log` VALUES (1002, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:51:00', '2025-06-28 19:51:03', 2542, NULL, '2025-06-28 19:51:04');
INSERT INTO `sys_job_log` VALUES (1003, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:51:30', '2025-06-28 19:51:33', 2638, NULL, '2025-06-28 19:51:34');
INSERT INTO `sys_job_log` VALUES (1004, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:52:00', '2025-06-28 19:52:03', 2628, NULL, '2025-06-28 19:52:04');
INSERT INTO `sys_job_log` VALUES (1005, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:52:30', '2025-06-28 19:52:33', 2594, NULL, '2025-06-28 19:52:34');
INSERT INTO `sys_job_log` VALUES (1006, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:53:00', '2025-06-28 19:53:03', 2658, NULL, '2025-06-28 19:53:04');
INSERT INTO `sys_job_log` VALUES (1007, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:53:30', '2025-06-28 19:53:33', 2653, NULL, '2025-06-28 19:53:34');
INSERT INTO `sys_job_log` VALUES (1008, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:54:00', '2025-06-28 19:54:03', 2537, NULL, '2025-06-28 19:54:04');
INSERT INTO `sys_job_log` VALUES (1009, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:54:30', '2025-06-28 19:54:33', 2574, NULL, '2025-06-28 19:54:34');
INSERT INTO `sys_job_log` VALUES (1010, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:55:00', '2025-06-28 19:55:03', 2655, NULL, '2025-06-28 19:55:04');
INSERT INTO `sys_job_log` VALUES (1011, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:55:30', '2025-06-28 19:55:33', 2563, NULL, '2025-06-28 19:55:34');
INSERT INTO `sys_job_log` VALUES (1012, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:56:00', '2025-06-28 19:56:03', 2672, NULL, '2025-06-28 19:56:04');
INSERT INTO `sys_job_log` VALUES (1013, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:56:30', '2025-06-28 19:56:33', 2675, NULL, '2025-06-28 19:56:34');
INSERT INTO `sys_job_log` VALUES (1014, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:57:00', '2025-06-28 19:57:03', 2558, NULL, '2025-06-28 19:57:04');
INSERT INTO `sys_job_log` VALUES (1015, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 19:57:30', '2025-06-28 19:57:32', 2471, NULL, '2025-06-28 19:57:34');
INSERT INTO `sys_job_log` VALUES (1016, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:39:13', '2025-06-28 20:39:17', 4232, NULL, '2025-06-28 20:39:18');
INSERT INTO `sys_job_log` VALUES (1017, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:39:30', '2025-06-28 20:39:33', 2616, NULL, '2025-06-28 20:39:34');
INSERT INTO `sys_job_log` VALUES (1018, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:40:00', '2025-06-28 20:40:03', 2617, NULL, '2025-06-28 20:40:04');
INSERT INTO `sys_job_log` VALUES (1019, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:40:30', '2025-06-28 20:40:33', 2611, NULL, '2025-06-28 20:40:34');
INSERT INTO `sys_job_log` VALUES (1020, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:41:00', '2025-06-28 20:41:03', 2535, NULL, '2025-06-28 20:41:04');
INSERT INTO `sys_job_log` VALUES (1021, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:41:30', '2025-06-28 20:41:32', 2460, NULL, '2025-06-28 20:41:33');
INSERT INTO `sys_job_log` VALUES (1022, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:42:00', '2025-06-28 20:42:04', 3654, NULL, '2025-06-28 20:42:05');
INSERT INTO `sys_job_log` VALUES (1023, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:42:30', '2025-06-28 20:42:33', 2525, NULL, '2025-06-28 20:42:34');
INSERT INTO `sys_job_log` VALUES (1024, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:43:00', '2025-06-28 20:43:03', 2632, NULL, '2025-06-28 20:43:04');
INSERT INTO `sys_job_log` VALUES (1025, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:43:30', '2025-06-28 20:43:33', 2538, NULL, '2025-06-28 20:43:34');
INSERT INTO `sys_job_log` VALUES (1026, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:44:00', '2025-06-28 20:44:02', 2265, NULL, '2025-06-28 20:44:03');
INSERT INTO `sys_job_log` VALUES (1027, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:44:30', '2025-06-28 20:44:33', 2634, NULL, '2025-06-28 20:44:34');
INSERT INTO `sys_job_log` VALUES (1028, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:45:00', '2025-06-28 20:45:03', 2593, NULL, '2025-06-28 20:45:04');
INSERT INTO `sys_job_log` VALUES (1029, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:45:30', '2025-06-28 20:45:33', 2696, NULL, '2025-06-28 20:45:34');
INSERT INTO `sys_job_log` VALUES (1030, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:46:00', '2025-06-28 20:46:02', 2417, NULL, '2025-06-28 20:46:03');
INSERT INTO `sys_job_log` VALUES (1031, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:46:30', '2025-06-28 20:46:33', 2566, NULL, '2025-06-28 20:46:33');
INSERT INTO `sys_job_log` VALUES (1032, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:47:00', '2025-06-28 20:47:03', 2550, NULL, '2025-06-28 20:47:03');
INSERT INTO `sys_job_log` VALUES (1033, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:47:30', '2025-06-28 20:47:32', 2452, NULL, '2025-06-28 20:47:33');
INSERT INTO `sys_job_log` VALUES (1034, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:48:00', '2025-06-28 20:48:03', 2565, NULL, '2025-06-28 20:48:03');
INSERT INTO `sys_job_log` VALUES (1035, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:48:30', '2025-06-28 20:48:33', 2668, NULL, '2025-06-28 20:48:34');
INSERT INTO `sys_job_log` VALUES (1036, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:49:00', '2025-06-28 20:49:02', 2466, NULL, '2025-06-28 20:49:03');
INSERT INTO `sys_job_log` VALUES (1037, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:49:30', '2025-06-28 20:49:33', 2512, NULL, '2025-06-28 20:49:33');
INSERT INTO `sys_job_log` VALUES (1038, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:50:00', '2025-06-28 20:50:03', 2588, NULL, '2025-06-28 20:50:04');
INSERT INTO `sys_job_log` VALUES (1039, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:50:30', '2025-06-28 20:50:32', 2281, NULL, '2025-06-28 20:50:33');
INSERT INTO `sys_job_log` VALUES (1040, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:51:00', '2025-06-28 20:51:02', 2424, NULL, '2025-06-28 20:51:03');
INSERT INTO `sys_job_log` VALUES (1041, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:51:30', '2025-06-28 20:51:33', 2599, NULL, '2025-06-28 20:51:34');
INSERT INTO `sys_job_log` VALUES (1042, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:52:00', '2025-06-28 20:52:03', 2536, NULL, '2025-06-28 20:52:04');
INSERT INTO `sys_job_log` VALUES (1043, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:52:30', '2025-06-28 20:52:33', 2483, NULL, '2025-06-28 20:52:34');
INSERT INTO `sys_job_log` VALUES (1044, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:53:00', '2025-06-28 20:53:03', 2585, NULL, '2025-06-28 20:53:04');
INSERT INTO `sys_job_log` VALUES (1045, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:53:30', '2025-06-28 20:53:32', 2268, NULL, '2025-06-28 20:53:33');
INSERT INTO `sys_job_log` VALUES (1046, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:54:00', '2025-06-28 20:54:02', 2390, NULL, '2025-06-28 20:54:03');
INSERT INTO `sys_job_log` VALUES (1047, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:54:30', '2025-06-28 20:54:33', 2551, NULL, '2025-06-28 20:54:34');
INSERT INTO `sys_job_log` VALUES (1048, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:55:00', '2025-06-28 20:55:03', 2603, NULL, '2025-06-28 20:55:04');
INSERT INTO `sys_job_log` VALUES (1049, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:55:30', '2025-06-28 20:55:33', 2622, NULL, '2025-06-28 20:55:34');
INSERT INTO `sys_job_log` VALUES (1050, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:56:00', '2025-06-28 20:56:03', 2619, NULL, '2025-06-28 20:56:04');
INSERT INTO `sys_job_log` VALUES (1051, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:56:30', '2025-06-28 20:56:33', 2633, NULL, '2025-06-28 20:56:34');
INSERT INTO `sys_job_log` VALUES (1052, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:57:00', '2025-06-28 20:57:03', 2525, NULL, '2025-06-28 20:57:04');
INSERT INTO `sys_job_log` VALUES (1053, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:57:30', '2025-06-28 20:57:33', 2636, NULL, '2025-06-28 20:57:34');
INSERT INTO `sys_job_log` VALUES (1054, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:58:00', '2025-06-28 20:58:03', 2636, NULL, '2025-06-28 20:58:04');
INSERT INTO `sys_job_log` VALUES (1055, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:58:30', '2025-06-28 20:58:33', 2541, NULL, '2025-06-28 20:58:34');
INSERT INTO `sys_job_log` VALUES (1056, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:59:00', '2025-06-28 20:59:02', 2266, NULL, '2025-06-28 20:59:03');
INSERT INTO `sys_job_log` VALUES (1057, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 20:59:30', '2025-06-28 20:59:33', 2545, NULL, '2025-06-28 20:59:34');
INSERT INTO `sys_job_log` VALUES (1058, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:00:00', '2025-06-28 21:00:02', 2448, NULL, '2025-06-28 21:00:03');
INSERT INTO `sys_job_log` VALUES (1059, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:00:30', '2025-06-28 21:00:33', 2654, NULL, '2025-06-28 21:00:34');
INSERT INTO `sys_job_log` VALUES (1060, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:01:00', '2025-06-28 21:01:02', 2253, NULL, '2025-06-28 21:01:03');
INSERT INTO `sys_job_log` VALUES (1061, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:01:30', '2025-06-28 21:01:33', 2549, NULL, '2025-06-28 21:01:33');
INSERT INTO `sys_job_log` VALUES (1062, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:02:00', '2025-06-28 21:02:03', 2679, NULL, '2025-06-28 21:02:04');
INSERT INTO `sys_job_log` VALUES (1063, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:02:30', '2025-06-28 21:02:33', 2550, NULL, '2025-06-28 21:02:34');
INSERT INTO `sys_job_log` VALUES (1064, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:03:00', '2025-06-28 21:03:03', 2646, NULL, '2025-06-28 21:03:04');
INSERT INTO `sys_job_log` VALUES (1065, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:03:30', '2025-06-28 21:03:33', 2650, NULL, '2025-06-28 21:03:34');
INSERT INTO `sys_job_log` VALUES (1066, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:04:00', '2025-06-28 21:04:03', 2535, NULL, '2025-06-28 21:04:04');
INSERT INTO `sys_job_log` VALUES (1067, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:04:30', '2025-06-28 21:04:32', 2449, NULL, '2025-06-28 21:04:33');
INSERT INTO `sys_job_log` VALUES (1068, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:05:00', '2025-06-28 21:05:02', 2470, NULL, '2025-06-28 21:05:03');
INSERT INTO `sys_job_log` VALUES (1069, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:05:30', '2025-06-28 21:05:33', 2581, NULL, '2025-06-28 21:05:33');
INSERT INTO `sys_job_log` VALUES (1070, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:06:00', '2025-06-28 21:06:03', 2590, NULL, '2025-06-28 21:06:03');
INSERT INTO `sys_job_log` VALUES (1071, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:06:30', '2025-06-28 21:06:32', 2257, NULL, '2025-06-28 21:06:33');
INSERT INTO `sys_job_log` VALUES (1072, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:07:00', '2025-06-28 21:07:02', 2493, NULL, '2025-06-28 21:07:04');
INSERT INTO `sys_job_log` VALUES (1073, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:07:30', '2025-06-28 21:07:32', 2358, NULL, '2025-06-28 21:07:33');
INSERT INTO `sys_job_log` VALUES (1074, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:08:00', '2025-06-28 21:08:02', 2310, NULL, '2025-06-28 21:08:03');
INSERT INTO `sys_job_log` VALUES (1075, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:08:30', '2025-06-28 21:08:32', 2244, NULL, '2025-06-28 21:08:33');
INSERT INTO `sys_job_log` VALUES (1076, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:09:00', '2025-06-28 21:09:02', 2492, NULL, '2025-06-28 21:09:03');
INSERT INTO `sys_job_log` VALUES (1077, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:09:30', '2025-06-28 21:09:32', 2252, NULL, '2025-06-28 21:09:33');
INSERT INTO `sys_job_log` VALUES (1078, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:10:00', '2025-06-28 21:10:03', 2505, NULL, '2025-06-28 21:10:04');
INSERT INTO `sys_job_log` VALUES (1079, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:10:30', '2025-06-28 21:10:33', 2618, NULL, '2025-06-28 21:10:34');
INSERT INTO `sys_job_log` VALUES (1080, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:11:00', '2025-06-28 21:11:02', 2401, NULL, '2025-06-28 21:11:03');
INSERT INTO `sys_job_log` VALUES (1081, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:11:30', '2025-06-28 21:11:32', 2362, NULL, '2025-06-28 21:11:33');
INSERT INTO `sys_job_log` VALUES (1082, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:12:00', '2025-06-28 21:12:02', 2379, NULL, '2025-06-28 21:12:03');
INSERT INTO `sys_job_log` VALUES (1083, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:12:30', '2025-06-28 21:12:33', 2538, NULL, '2025-06-28 21:12:34');
INSERT INTO `sys_job_log` VALUES (1084, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:13:00', '2025-06-28 21:13:03', 2619, NULL, '2025-06-28 21:13:04');
INSERT INTO `sys_job_log` VALUES (1085, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:13:30', '2025-06-28 21:13:32', 2467, NULL, '2025-06-28 21:13:33');
INSERT INTO `sys_job_log` VALUES (1086, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:14:00', '2025-06-28 21:14:02', 2244, NULL, '2025-06-28 21:14:03');
INSERT INTO `sys_job_log` VALUES (1087, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:14:30', '2025-06-28 21:14:32', 2299, NULL, '2025-06-28 21:14:33');
INSERT INTO `sys_job_log` VALUES (1088, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:15:00', '2025-06-28 21:15:03', 2536, NULL, '2025-06-28 21:15:04');
INSERT INTO `sys_job_log` VALUES (1089, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:15:30', '2025-06-28 21:15:33', 2570, NULL, '2025-06-28 21:15:34');
INSERT INTO `sys_job_log` VALUES (1090, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:16:00', '2025-06-28 21:16:03', 2656, NULL, '2025-06-28 21:16:04');
INSERT INTO `sys_job_log` VALUES (1091, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:16:30', '2025-06-28 21:16:33', 2569, NULL, '2025-06-28 21:16:34');
INSERT INTO `sys_job_log` VALUES (1092, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:17:00', '2025-06-28 21:17:03', 2622, NULL, '2025-06-28 21:17:04');
INSERT INTO `sys_job_log` VALUES (1093, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:17:30', '2025-06-28 21:17:33', 2534, NULL, '2025-06-28 21:17:34');
INSERT INTO `sys_job_log` VALUES (1094, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:18:00', '2025-06-28 21:18:03', 2619, NULL, '2025-06-28 21:18:04');
INSERT INTO `sys_job_log` VALUES (1095, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:18:30', '2025-06-28 21:18:33', 2571, NULL, '2025-06-28 21:18:34');
INSERT INTO `sys_job_log` VALUES (1096, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:19:00', '2025-06-28 21:19:02', 2475, NULL, '2025-06-28 21:19:04');
INSERT INTO `sys_job_log` VALUES (1097, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:19:30', '2025-06-28 21:19:33', 2576, NULL, '2025-06-28 21:19:34');
INSERT INTO `sys_job_log` VALUES (1098, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:20:00', '2025-06-28 21:20:03', 2524, NULL, '2025-06-28 21:20:04');
INSERT INTO `sys_job_log` VALUES (1099, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:20:30', '2025-06-28 21:20:33', 2602, NULL, '2025-06-28 21:20:34');
INSERT INTO `sys_job_log` VALUES (1100, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:21:00', '2025-06-28 21:21:03', 2555, NULL, '2025-06-28 21:21:04');
INSERT INTO `sys_job_log` VALUES (1101, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:21:30', '2025-06-28 21:21:33', 2613, NULL, '2025-06-28 21:21:34');
INSERT INTO `sys_job_log` VALUES (1102, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:22:00', '2025-06-28 21:22:02', 2371, NULL, '2025-06-28 21:22:03');
INSERT INTO `sys_job_log` VALUES (1103, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:22:30', '2025-06-28 21:22:33', 2503, NULL, '2025-06-28 21:22:34');
INSERT INTO `sys_job_log` VALUES (1104, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:23:00', '2025-06-28 21:23:03', 2617, NULL, '2025-06-28 21:23:04');
INSERT INTO `sys_job_log` VALUES (1105, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:23:30', '2025-06-28 21:23:32', 2320, NULL, '2025-06-28 21:23:33');
INSERT INTO `sys_job_log` VALUES (1106, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:24:00', '2025-06-28 21:24:03', 2505, NULL, '2025-06-28 21:24:04');
INSERT INTO `sys_job_log` VALUES (1107, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:24:30', '2025-06-28 21:24:32', 2460, NULL, '2025-06-28 21:24:33');
INSERT INTO `sys_job_log` VALUES (1108, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:25:00', '2025-06-28 21:25:03', 2501, NULL, '2025-06-28 21:25:04');
INSERT INTO `sys_job_log` VALUES (1109, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:25:30', '2025-06-28 21:25:33', 2624, NULL, '2025-06-28 21:25:34');
INSERT INTO `sys_job_log` VALUES (1110, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:26:00', '2025-06-28 21:26:03', 2617, NULL, '2025-06-28 21:26:04');
INSERT INTO `sys_job_log` VALUES (1111, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:26:30', '2025-06-28 21:26:32', 2432, NULL, '2025-06-28 21:26:34');
INSERT INTO `sys_job_log` VALUES (1112, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:27:00', '2025-06-28 21:27:03', 2596, NULL, '2025-06-28 21:27:04');
INSERT INTO `sys_job_log` VALUES (1113, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:27:30', '2025-06-28 21:27:32', 2309, NULL, '2025-06-28 21:27:33');
INSERT INTO `sys_job_log` VALUES (1114, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:28:00', '2025-06-28 21:28:03', 2647, NULL, '2025-06-28 21:28:04');
INSERT INTO `sys_job_log` VALUES (1115, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:28:30', '2025-06-28 21:28:33', 2653, NULL, '2025-06-28 21:28:34');
INSERT INTO `sys_job_log` VALUES (1116, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:29:00', '2025-06-28 21:29:02', 2485, NULL, '2025-06-28 21:29:03');
INSERT INTO `sys_job_log` VALUES (1117, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:29:30', '2025-06-28 21:29:33', 2645, NULL, '2025-06-28 21:29:34');
INSERT INTO `sys_job_log` VALUES (1118, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:30:00', '2025-06-28 21:30:03', 2643, NULL, '2025-06-28 21:30:04');
INSERT INTO `sys_job_log` VALUES (1119, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:30:30', '2025-06-28 21:30:33', 2646, NULL, '2025-06-28 21:30:34');
INSERT INTO `sys_job_log` VALUES (1120, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:31:00', '2025-06-28 21:31:03', 2645, NULL, '2025-06-28 21:31:04');
INSERT INTO `sys_job_log` VALUES (1121, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:31:30', '2025-06-28 21:31:33', 2554, NULL, '2025-06-28 21:31:34');
INSERT INTO `sys_job_log` VALUES (1122, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:32:00', '2025-06-28 21:32:03', 2650, NULL, '2025-06-28 21:32:04');
INSERT INTO `sys_job_log` VALUES (1123, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:32:30', '2025-06-28 21:32:33', 2661, NULL, '2025-06-28 21:32:34');
INSERT INTO `sys_job_log` VALUES (1124, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:33:00', '2025-06-28 21:33:02', 2467, NULL, '2025-06-28 21:33:03');
INSERT INTO `sys_job_log` VALUES (1125, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:33:30', '2025-06-28 21:33:33', 2550, NULL, '2025-06-28 21:33:33');
INSERT INTO `sys_job_log` VALUES (1126, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:34:00', '2025-06-28 21:34:03', 2649, NULL, '2025-06-28 21:34:04');
INSERT INTO `sys_job_log` VALUES (1127, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:34:30', '2025-06-28 21:34:33', 2568, NULL, '2025-06-28 21:34:34');
INSERT INTO `sys_job_log` VALUES (1128, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:35:00', '2025-06-28 21:35:02', 2475, NULL, '2025-06-28 21:35:03');
INSERT INTO `sys_job_log` VALUES (1129, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:35:30', '2025-06-28 21:35:32', 2482, NULL, '2025-06-28 21:35:33');
INSERT INTO `sys_job_log` VALUES (1130, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:36:00', '2025-06-28 21:36:02', 2387, NULL, '2025-06-28 21:36:03');
INSERT INTO `sys_job_log` VALUES (1131, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:36:30', '2025-06-28 21:36:32', 2241, NULL, '2025-06-28 21:36:33');
INSERT INTO `sys_job_log` VALUES (1132, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:37:00', '2025-06-28 21:37:03', 2540, NULL, '2025-06-28 21:37:03');
INSERT INTO `sys_job_log` VALUES (1133, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:37:30', '2025-06-28 21:37:32', 2482, NULL, '2025-06-28 21:37:33');
INSERT INTO `sys_job_log` VALUES (1134, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:38:00', '2025-06-28 21:38:03', 2602, NULL, '2025-06-28 21:38:04');
INSERT INTO `sys_job_log` VALUES (1135, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:38:30', '2025-06-28 21:38:32', 2252, NULL, '2025-06-28 21:38:33');
INSERT INTO `sys_job_log` VALUES (1136, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:53:30', '2025-06-28 21:53:32', 2277, NULL, '2025-06-28 21:53:33');
INSERT INTO `sys_job_log` VALUES (1137, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:54:00', '2025-06-28 21:54:03', 2613, NULL, '2025-06-28 21:54:04');
INSERT INTO `sys_job_log` VALUES (1138, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:54:30', '2025-06-28 21:54:33', 2601, NULL, '2025-06-28 21:54:34');
INSERT INTO `sys_job_log` VALUES (1139, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:55:00', '2025-06-28 21:55:02', 2265, NULL, '2025-06-28 21:55:03');
INSERT INTO `sys_job_log` VALUES (1140, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:55:30', '2025-06-28 21:55:32', 2412, NULL, '2025-06-28 21:55:33');
INSERT INTO `sys_job_log` VALUES (1141, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:56:00', '2025-06-28 21:56:03', 2523, NULL, '2025-06-28 21:56:04');
INSERT INTO `sys_job_log` VALUES (1142, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:56:30', '2025-06-28 21:56:33', 2626, NULL, '2025-06-28 21:56:34');
INSERT INTO `sys_job_log` VALUES (1143, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:57:00', '2025-06-28 21:57:03', 2518, NULL, '2025-06-28 21:57:03');
INSERT INTO `sys_job_log` VALUES (1144, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:57:30', '2025-06-28 21:57:33', 2533, NULL, '2025-06-28 21:57:34');
INSERT INTO `sys_job_log` VALUES (1145, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:58:00', '2025-06-28 21:58:03', 2530, NULL, '2025-06-28 21:58:04');
INSERT INTO `sys_job_log` VALUES (1146, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:58:30', '2025-06-28 21:58:33', 2633, NULL, '2025-06-28 21:58:34');
INSERT INTO `sys_job_log` VALUES (1147, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:59:00', '2025-06-28 21:59:03', 2598, NULL, '2025-06-28 21:59:04');
INSERT INTO `sys_job_log` VALUES (1148, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 21:59:30', '2025-06-28 21:59:33', 2577, NULL, '2025-06-28 21:59:33');
INSERT INTO `sys_job_log` VALUES (1149, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:00:00', '2025-06-28 22:00:02', 2465, NULL, '2025-06-28 22:00:03');
INSERT INTO `sys_job_log` VALUES (1150, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:01:00', '2025-06-28 22:01:03', 2661, NULL, '2025-06-28 22:01:04');
INSERT INTO `sys_job_log` VALUES (1151, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:01:30', '2025-06-28 22:01:33', 2550, NULL, '2025-06-28 22:01:34');
INSERT INTO `sys_job_log` VALUES (1152, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:02:00', '2025-06-28 22:02:03', 2551, NULL, '2025-06-28 22:02:04');
INSERT INTO `sys_job_log` VALUES (1153, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:02:30', '2025-06-28 22:02:33', 2892, NULL, '2025-06-28 22:02:34');
INSERT INTO `sys_job_log` VALUES (1154, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:03:00', '2025-06-28 22:03:03', 2569, NULL, '2025-06-28 22:03:04');
INSERT INTO `sys_job_log` VALUES (1155, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:03:30', '2025-06-28 22:03:33', 2663, NULL, '2025-06-28 22:03:34');
INSERT INTO `sys_job_log` VALUES (1156, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:04:00', '2025-06-28 22:04:02', 2247, NULL, '2025-06-28 22:04:03');
INSERT INTO `sys_job_log` VALUES (1157, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:04:30', '2025-06-28 22:04:33', 2569, NULL, '2025-06-28 22:04:34');
INSERT INTO `sys_job_log` VALUES (1158, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:05:00', '2025-06-28 22:05:03', 2565, NULL, '2025-06-28 22:05:04');
INSERT INTO `sys_job_log` VALUES (1159, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:05:30', '2025-06-28 22:05:33', 2574, NULL, '2025-06-28 22:05:34');
INSERT INTO `sys_job_log` VALUES (1160, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:06:00', '2025-06-28 22:06:03', 2591, NULL, '2025-06-28 22:06:04');
INSERT INTO `sys_job_log` VALUES (1161, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:06:30', '2025-06-28 22:06:33', 2575, NULL, '2025-06-28 22:06:34');
INSERT INTO `sys_job_log` VALUES (1162, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:07:00', '2025-06-28 22:07:03', 2582, NULL, '2025-06-28 22:07:04');
INSERT INTO `sys_job_log` VALUES (1163, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:07:30', '2025-06-28 22:07:33', 2584, NULL, '2025-06-28 22:07:34');
INSERT INTO `sys_job_log` VALUES (1164, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:08:00', '2025-06-28 22:08:03', 2594, NULL, '2025-06-28 22:08:04');
INSERT INTO `sys_job_log` VALUES (1165, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:08:30', '2025-06-28 22:08:32', 2242, NULL, '2025-06-28 22:08:33');
INSERT INTO `sys_job_log` VALUES (1166, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:09:00', '2025-06-28 22:09:02', 2409, NULL, '2025-06-28 22:09:03');
INSERT INTO `sys_job_log` VALUES (1167, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:09:30', '2025-06-28 22:09:33', 2602, NULL, '2025-06-28 22:09:34');
INSERT INTO `sys_job_log` VALUES (1168, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:10:00', '2025-06-28 22:10:03', 2512, NULL, '2025-06-28 22:10:04');
INSERT INTO `sys_job_log` VALUES (1169, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:10:30', '2025-06-28 22:10:32', 2251, NULL, '2025-06-28 22:10:33');
INSERT INTO `sys_job_log` VALUES (1170, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:11:00', '2025-06-28 22:11:03', 2611, NULL, '2025-06-28 22:11:04');
INSERT INTO `sys_job_log` VALUES (1171, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:11:30', '2025-06-28 22:11:33', 2614, NULL, '2025-06-28 22:11:34');
INSERT INTO `sys_job_log` VALUES (1172, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:12:00', '2025-06-28 22:12:03', 2571, NULL, '2025-06-28 22:12:04');
INSERT INTO `sys_job_log` VALUES (1173, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:12:30', '2025-06-28 22:12:33', 2527, NULL, '2025-06-28 22:12:34');
INSERT INTO `sys_job_log` VALUES (1174, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:13:00', '2025-06-28 22:13:03', 2520, NULL, '2025-06-28 22:13:04');
INSERT INTO `sys_job_log` VALUES (1175, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:13:30', '2025-06-28 22:13:33', 2628, NULL, '2025-06-28 22:13:34');
INSERT INTO `sys_job_log` VALUES (1176, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:14:00', '2025-06-28 22:14:03', 2612, NULL, '2025-06-28 22:14:04');
INSERT INTO `sys_job_log` VALUES (1177, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:14:30', '2025-06-28 22:14:33', 2641, NULL, '2025-06-28 22:14:34');
INSERT INTO `sys_job_log` VALUES (1178, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:15:00', '2025-06-28 22:15:03', 2489, NULL, '2025-06-28 22:15:03');
INSERT INTO `sys_job_log` VALUES (1179, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:16:00', '2025-06-28 22:16:03', 2654, NULL, '2025-06-28 22:16:04');
INSERT INTO `sys_job_log` VALUES (1180, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:16:30', '2025-06-28 22:16:33', 2650, NULL, '2025-06-28 22:16:34');
INSERT INTO `sys_job_log` VALUES (1181, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:17:00', '2025-06-28 22:17:03', 2673, NULL, '2025-06-28 22:17:04');
INSERT INTO `sys_job_log` VALUES (1182, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:17:30', '2025-06-28 22:17:33', 2659, NULL, '2025-06-28 22:17:34');
INSERT INTO `sys_job_log` VALUES (1183, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:18:00', '2025-06-28 22:18:03', 2504, NULL, '2025-06-28 22:18:03');
INSERT INTO `sys_job_log` VALUES (1184, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:18:30', '2025-06-28 22:18:33', 2571, NULL, '2025-06-28 22:18:34');
INSERT INTO `sys_job_log` VALUES (1185, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:19:00', '2025-06-28 22:19:02', 2468, NULL, '2025-06-28 22:19:04');
INSERT INTO `sys_job_log` VALUES (1186, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:19:30', '2025-06-28 22:19:32', 2465, NULL, '2025-06-28 22:19:33');
INSERT INTO `sys_job_log` VALUES (1187, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:20:00', '2025-06-28 22:20:02', 2368, NULL, '2025-06-28 22:20:04');
INSERT INTO `sys_job_log` VALUES (1188, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:20:30', '2025-06-28 22:20:33', 2530, NULL, '2025-06-28 22:20:34');
INSERT INTO `sys_job_log` VALUES (1189, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:21:00', '2025-06-28 22:21:03', 2582, NULL, '2025-06-28 22:21:04');
INSERT INTO `sys_job_log` VALUES (1190, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:21:30', '2025-06-28 22:21:32', 2449, NULL, '2025-06-28 22:21:33');
INSERT INTO `sys_job_log` VALUES (1191, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:22:00', '2025-06-28 22:22:02', 2238, NULL, '2025-06-28 22:22:03');
INSERT INTO `sys_job_log` VALUES (1192, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:22:30', '2025-06-28 22:22:33', 2544, NULL, '2025-06-28 22:22:33');
INSERT INTO `sys_job_log` VALUES (1193, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:23:00', '2025-06-28 22:23:02', 2244, NULL, '2025-06-28 22:23:03');
INSERT INTO `sys_job_log` VALUES (1194, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:23:30', '2025-06-28 22:23:32', 2246, NULL, '2025-06-28 22:23:34');
INSERT INTO `sys_job_log` VALUES (1195, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:24:00', '2025-06-28 22:24:03', 2859, NULL, '2025-06-28 22:24:04');
INSERT INTO `sys_job_log` VALUES (1196, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:25:00', '2025-06-28 22:25:03', 2613, NULL, '2025-06-28 22:25:04');
INSERT INTO `sys_job_log` VALUES (1197, 4, 'sysLogCleanTask', '系统日志清理', 1, '2025-06-28 22:25:25', '2025-06-28 22:25:26', 823, NULL, '2025-06-28 22:25:27');
INSERT INTO `sys_job_log` VALUES (1198, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:25:30', '2025-06-28 22:25:33', 2511, NULL, '2025-06-28 22:25:34');
INSERT INTO `sys_job_log` VALUES (1199, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:26:00', '2025-06-28 22:26:03', 2624, NULL, '2025-06-28 22:26:04');
INSERT INTO `sys_job_log` VALUES (1200, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:26:30', '2025-06-28 22:26:32', 2417, NULL, '2025-06-28 22:26:33');
INSERT INTO `sys_job_log` VALUES (1201, 4, 'sysLogCleanTask', '系统日志清理', 1, '2025-06-28 22:26:53', '2025-06-28 22:26:54', 922, NULL, '2025-06-28 22:26:55');
INSERT INTO `sys_job_log` VALUES (1202, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:27:00', '2025-06-28 22:27:03', 2518, NULL, '2025-06-28 22:27:03');
INSERT INTO `sys_job_log` VALUES (1203, 4, 'sysLogCleanTask', '系统日志清理', 1, '2025-06-28 22:27:21', '2025-06-28 22:27:22', 706, NULL, '2025-06-28 22:27:22');
INSERT INTO `sys_job_log` VALUES (1204, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:27:30', '2025-06-28 22:27:33', 2623, NULL, '2025-06-28 22:27:34');
INSERT INTO `sys_job_log` VALUES (1205, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:28:00', '2025-06-28 22:28:03', 2620, NULL, '2025-06-28 22:28:04');
INSERT INTO `sys_job_log` VALUES (1206, 4, 'sysLogCleanTask', '系统日志清理', 1, '2025-06-28 22:28:31', '2025-06-28 22:28:32', 807, NULL, '2025-06-28 22:28:33');
INSERT INTO `sys_job_log` VALUES (1207, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:28:30', '2025-06-28 22:28:33', 2524, NULL, '2025-06-28 22:28:34');
INSERT INTO `sys_job_log` VALUES (1208, 4, 'sysLogCleanTask', '系统日志清理', 1, '2025-06-28 22:28:58', '2025-06-28 22:28:59', 731, NULL, '2025-06-28 22:29:00');
INSERT INTO `sys_job_log` VALUES (1209, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:29:00', '2025-06-28 22:29:02', 2376, NULL, '2025-06-28 22:29:03');
INSERT INTO `sys_job_log` VALUES (1210, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:29:30', '2025-06-28 22:29:33', 2577, NULL, '2025-06-28 22:29:34');
INSERT INTO `sys_job_log` VALUES (1211, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:30:00', '2025-06-28 22:30:03', 2649, NULL, '2025-06-28 22:30:04');
INSERT INTO `sys_job_log` VALUES (1212, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:30:30', '2025-06-28 22:30:33', 2641, NULL, '2025-06-28 22:30:34');
INSERT INTO `sys_job_log` VALUES (1213, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:31:00', '2025-06-28 22:31:03', 2654, NULL, '2025-06-28 22:31:04');
INSERT INTO `sys_job_log` VALUES (1214, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:31:30', '2025-06-28 22:31:33', 2593, NULL, '2025-06-28 22:31:34');
INSERT INTO `sys_job_log` VALUES (1215, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:32:00', '2025-06-28 22:32:03', 2609, NULL, '2025-06-28 22:32:04');
INSERT INTO `sys_job_log` VALUES (1216, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:32:30', '2025-06-28 22:32:33', 2661, NULL, '2025-06-28 22:32:34');
INSERT INTO `sys_job_log` VALUES (1217, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:33:00', '2025-06-28 22:33:03', 2561, NULL, '2025-06-28 22:33:04');
INSERT INTO `sys_job_log` VALUES (1218, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:33:30', '2025-06-28 22:33:33', 2659, NULL, '2025-06-28 22:33:34');
INSERT INTO `sys_job_log` VALUES (1219, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:34:00', '2025-06-28 22:34:02', 2238, NULL, '2025-06-28 22:34:03');
INSERT INTO `sys_job_log` VALUES (1220, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:34:30', '2025-06-28 22:34:33', 2566, NULL, '2025-06-28 22:34:34');
INSERT INTO `sys_job_log` VALUES (1221, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:35:00', '2025-06-28 22:35:02', 2423, NULL, '2025-06-28 22:35:03');
INSERT INTO `sys_job_log` VALUES (1222, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:35:30', '2025-06-28 22:35:33', 2586, NULL, '2025-06-28 22:35:34');
INSERT INTO `sys_job_log` VALUES (1223, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:36:00', '2025-06-28 22:36:02', 2369, NULL, '2025-06-28 22:36:03');
INSERT INTO `sys_job_log` VALUES (1224, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:36:30', '2025-06-28 22:36:32', 2470, NULL, '2025-06-28 22:36:34');
INSERT INTO `sys_job_log` VALUES (1225, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:37:00', '2025-06-28 22:37:03', 2522, NULL, '2025-06-28 22:37:04');
INSERT INTO `sys_job_log` VALUES (1226, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:37:30', '2025-06-28 22:37:33', 2587, NULL, '2025-06-28 22:37:34');
INSERT INTO `sys_job_log` VALUES (1227, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:38:00', '2025-06-28 22:38:03', 2565, NULL, '2025-06-28 22:38:04');
INSERT INTO `sys_job_log` VALUES (1228, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:38:30', '2025-06-28 22:38:32', 2252, NULL, '2025-06-28 22:38:33');
INSERT INTO `sys_job_log` VALUES (1229, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:39:00', '2025-06-28 22:39:03', 2606, NULL, '2025-06-28 22:39:04');
INSERT INTO `sys_job_log` VALUES (1230, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:39:30', '2025-06-28 22:39:33', 2596, NULL, '2025-06-28 22:39:34');
INSERT INTO `sys_job_log` VALUES (1231, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:40:00', '2025-06-28 22:40:02', 2428, NULL, '2025-06-28 22:40:03');
INSERT INTO `sys_job_log` VALUES (1232, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:40:30', '2025-06-28 22:40:33', 2613, NULL, '2025-06-28 22:40:34');
INSERT INTO `sys_job_log` VALUES (1233, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:41:00', '2025-06-28 22:41:03', 2632, NULL, '2025-06-28 22:41:03');
INSERT INTO `sys_job_log` VALUES (1234, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:41:30', '2025-06-28 22:41:33', 2611, NULL, '2025-06-28 22:41:33');
INSERT INTO `sys_job_log` VALUES (1235, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:42:00', '2025-06-28 22:42:03', 2610, NULL, '2025-06-28 22:42:03');
INSERT INTO `sys_job_log` VALUES (1236, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:42:30', '2025-06-28 22:42:33', 2707, NULL, '2025-06-28 22:42:34');
INSERT INTO `sys_job_log` VALUES (1237, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:43:00', '2025-06-28 22:43:03', 2631, NULL, '2025-06-28 22:43:04');
INSERT INTO `sys_job_log` VALUES (1238, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:43:30', '2025-06-28 22:43:33', 2630, NULL, '2025-06-28 22:43:34');
INSERT INTO `sys_job_log` VALUES (1239, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:44:00', '2025-06-28 22:44:02', 2387, NULL, '2025-06-28 22:44:03');
INSERT INTO `sys_job_log` VALUES (1240, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:44:30', '2025-06-28 22:44:33', 2540, NULL, '2025-06-28 22:44:34');
INSERT INTO `sys_job_log` VALUES (1241, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:45:00', '2025-06-28 22:45:02', 2272, NULL, '2025-06-28 22:45:03');
INSERT INTO `sys_job_log` VALUES (1242, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:45:30', '2025-06-28 22:45:33', 2642, NULL, '2025-06-28 22:45:34');
INSERT INTO `sys_job_log` VALUES (1243, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:46:00', '2025-06-28 22:46:03', 2659, NULL, '2025-06-28 22:46:04');
INSERT INTO `sys_job_log` VALUES (1244, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:46:30', '2025-06-28 22:46:33', 2648, NULL, '2025-06-28 22:46:34');
INSERT INTO `sys_job_log` VALUES (1245, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:47:00', '2025-06-28 22:47:03', 2558, NULL, '2025-06-28 22:47:04');
INSERT INTO `sys_job_log` VALUES (1246, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:47:30', '2025-06-28 22:47:33', 2555, NULL, '2025-06-28 22:47:33');
INSERT INTO `sys_job_log` VALUES (1247, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:48:00', '2025-06-28 22:48:03', 2666, NULL, '2025-06-28 22:48:04');
INSERT INTO `sys_job_log` VALUES (1248, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:48:30', '2025-06-28 22:48:33', 2661, NULL, '2025-06-28 22:48:34');
INSERT INTO `sys_job_log` VALUES (1249, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:49:00', '2025-06-28 22:49:03', 2569, NULL, '2025-06-28 22:49:03');
INSERT INTO `sys_job_log` VALUES (1250, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:49:30', '2025-06-28 22:49:33', 2663, NULL, '2025-06-28 22:49:34');
INSERT INTO `sys_job_log` VALUES (1251, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:50:00', '2025-06-28 22:50:03', 2566, NULL, '2025-06-28 22:50:03');
INSERT INTO `sys_job_log` VALUES (1252, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:50:30', '2025-06-28 22:50:32', 2482, NULL, '2025-06-28 22:50:34');
INSERT INTO `sys_job_log` VALUES (1253, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:51:00', '2025-06-28 22:51:02', 2478, NULL, '2025-06-28 22:51:04');
INSERT INTO `sys_job_log` VALUES (1254, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:51:30', '2025-06-28 22:51:32', 2256, NULL, '2025-06-28 22:51:33');
INSERT INTO `sys_job_log` VALUES (1255, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:52:00', '2025-06-28 22:52:02', 2283, NULL, '2025-06-28 22:52:03');
INSERT INTO `sys_job_log` VALUES (1256, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:52:30', '2025-06-28 22:52:33', 2505, NULL, '2025-06-28 22:52:33');
INSERT INTO `sys_job_log` VALUES (1257, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:53:00', '2025-06-28 22:53:03', 2607, NULL, '2025-06-28 22:53:04');
INSERT INTO `sys_job_log` VALUES (1258, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:53:30', '2025-06-28 22:53:32', 2360, NULL, '2025-06-28 22:53:33');
INSERT INTO `sys_job_log` VALUES (1259, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:54:00', '2025-06-28 22:54:03', 2601, NULL, '2025-06-28 22:54:03');
INSERT INTO `sys_job_log` VALUES (1260, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:54:30', '2025-06-28 22:54:33', 2507, NULL, '2025-06-28 22:54:34');
INSERT INTO `sys_job_log` VALUES (1261, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:55:00', '2025-06-28 22:55:03', 2608, NULL, '2025-06-28 22:55:04');
INSERT INTO `sys_job_log` VALUES (1262, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:55:30', '2025-06-28 22:55:32', 2366, NULL, '2025-06-28 22:55:33');
INSERT INTO `sys_job_log` VALUES (1263, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:56:00', '2025-06-28 22:56:03', 2514, NULL, '2025-06-28 22:56:04');
INSERT INTO `sys_job_log` VALUES (1264, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:56:30', '2025-06-28 22:56:33', 2508, NULL, '2025-06-28 22:56:34');
INSERT INTO `sys_job_log` VALUES (1265, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:57:00', '2025-06-28 22:57:03', 2501, NULL, '2025-06-28 22:57:04');
INSERT INTO `sys_job_log` VALUES (1266, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:57:30', '2025-06-28 22:57:33', 2594, NULL, '2025-06-28 22:57:34');
INSERT INTO `sys_job_log` VALUES (1267, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:58:00', '2025-06-28 22:58:03', 2636, NULL, '2025-06-28 22:58:04');
INSERT INTO `sys_job_log` VALUES (1268, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:58:30', '2025-06-28 22:58:33', 2631, NULL, '2025-06-28 22:58:34');
INSERT INTO `sys_job_log` VALUES (1269, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:59:00', '2025-06-28 22:59:03', 2639, NULL, '2025-06-28 22:59:04');
INSERT INTO `sys_job_log` VALUES (1270, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 22:59:30', '2025-06-28 22:59:33', 2642, NULL, '2025-06-28 22:59:34');
INSERT INTO `sys_job_log` VALUES (1271, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:00:00', '2025-06-28 23:00:02', 2434, NULL, '2025-06-28 23:00:04');
INSERT INTO `sys_job_log` VALUES (1272, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:00:30', '2025-06-28 23:00:33', 2538, NULL, '2025-06-28 23:00:33');
INSERT INTO `sys_job_log` VALUES (1273, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:01:00', '2025-06-28 23:01:03', 2568, NULL, '2025-06-28 23:01:04');
INSERT INTO `sys_job_log` VALUES (1274, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:01:30', '2025-06-28 23:01:33', 2605, NULL, '2025-06-28 23:01:34');
INSERT INTO `sys_job_log` VALUES (1275, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:02:00', '2025-06-28 23:02:03', 2652, NULL, '2025-06-28 23:02:04');
INSERT INTO `sys_job_log` VALUES (1276, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:02:30', '2025-06-28 23:02:33', 2595, NULL, '2025-06-28 23:02:34');
INSERT INTO `sys_job_log` VALUES (1277, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:03:00', '2025-06-28 23:03:03', 2506, NULL, '2025-06-28 23:03:04');
INSERT INTO `sys_job_log` VALUES (1278, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:03:30', '2025-06-28 23:03:33', 2673, NULL, '2025-06-28 23:03:34');
INSERT INTO `sys_job_log` VALUES (1279, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:04:00', '2025-06-28 23:04:03', 2536, NULL, '2025-06-28 23:04:04');
INSERT INTO `sys_job_log` VALUES (1280, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:04:30', '2025-06-28 23:04:32', 2452, NULL, '2025-06-28 23:04:33');
INSERT INTO `sys_job_log` VALUES (1281, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:05:00', '2025-06-28 23:05:03', 2497, NULL, '2025-06-28 23:05:03');
INSERT INTO `sys_job_log` VALUES (1282, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:05:30', '2025-06-28 23:05:33', 2567, NULL, '2025-06-28 23:05:34');
INSERT INTO `sys_job_log` VALUES (1283, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:06:00', '2025-06-28 23:06:02', 2483, NULL, '2025-06-28 23:06:04');
INSERT INTO `sys_job_log` VALUES (1284, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:06:30', '2025-06-28 23:06:32', 2440, NULL, '2025-06-28 23:06:33');
INSERT INTO `sys_job_log` VALUES (1285, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:07:00', '2025-06-28 23:07:03', 2583, NULL, '2025-06-28 23:07:04');
INSERT INTO `sys_job_log` VALUES (1286, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:07:30', '2025-06-28 23:07:32', 2411, NULL, '2025-06-28 23:07:33');
INSERT INTO `sys_job_log` VALUES (1287, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:08:00', '2025-06-28 23:08:03', 2500, NULL, '2025-06-28 23:08:04');
INSERT INTO `sys_job_log` VALUES (1288, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:08:30', '2025-06-28 23:08:32', 2317, NULL, '2025-06-28 23:08:33');
INSERT INTO `sys_job_log` VALUES (1289, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:09:00', '2025-06-28 23:09:02', 2277, NULL, '2025-06-28 23:09:03');
INSERT INTO `sys_job_log` VALUES (1290, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:09:30', '2025-06-28 23:09:33', 2566, NULL, '2025-06-28 23:09:34');
INSERT INTO `sys_job_log` VALUES (1291, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:10:00', '2025-06-28 23:10:02', 2397, NULL, '2025-06-28 23:10:04');
INSERT INTO `sys_job_log` VALUES (1292, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:10:30', '2025-06-28 23:10:33', 2608, NULL, '2025-06-28 23:10:34');
INSERT INTO `sys_job_log` VALUES (1293, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:11:00', '2025-06-28 23:11:03', 2614, NULL, '2025-06-28 23:11:04');
INSERT INTO `sys_job_log` VALUES (1294, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:11:30', '2025-06-28 23:11:33', 2533, NULL, '2025-06-28 23:11:33');
INSERT INTO `sys_job_log` VALUES (1295, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:12:00', '2025-06-28 23:12:03', 2555, NULL, '2025-06-28 23:12:04');
INSERT INTO `sys_job_log` VALUES (1296, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:12:30', '2025-06-28 23:12:33', 2582, NULL, '2025-06-28 23:12:34');
INSERT INTO `sys_job_log` VALUES (1297, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:13:00', '2025-06-28 23:13:03', 2523, NULL, '2025-06-28 23:13:03');
INSERT INTO `sys_job_log` VALUES (1298, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:13:30', '2025-06-28 23:13:33', 2635, NULL, '2025-06-28 23:13:34');
INSERT INTO `sys_job_log` VALUES (1299, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:14:00', '2025-06-28 23:14:02', 2427, NULL, '2025-06-28 23:14:03');
INSERT INTO `sys_job_log` VALUES (1300, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:14:30', '2025-06-28 23:14:33', 2633, NULL, '2025-06-28 23:14:34');
INSERT INTO `sys_job_log` VALUES (1301, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:15:00', '2025-06-28 23:15:03', 2634, NULL, '2025-06-28 23:15:04');
INSERT INTO `sys_job_log` VALUES (1302, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:15:30', '2025-06-28 23:15:33', 2597, NULL, '2025-06-28 23:15:34');
INSERT INTO `sys_job_log` VALUES (1303, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:16:00', '2025-06-28 23:16:03', 2654, NULL, '2025-06-28 23:16:04');
INSERT INTO `sys_job_log` VALUES (1304, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:16:30', '2025-06-28 23:16:33', 2590, NULL, '2025-06-28 23:16:34');
INSERT INTO `sys_job_log` VALUES (1305, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:17:00', '2025-06-28 23:17:03', 2660, NULL, '2025-06-28 23:17:04');
INSERT INTO `sys_job_log` VALUES (1306, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:17:30', '2025-06-28 23:17:33', 2598, NULL, '2025-06-28 23:17:34');
INSERT INTO `sys_job_log` VALUES (1307, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:18:00', '2025-06-28 23:18:03', 2657, NULL, '2025-06-28 23:18:04');
INSERT INTO `sys_job_log` VALUES (1308, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:18:30', '2025-06-28 23:18:33', 2558, NULL, '2025-06-28 23:18:34');
INSERT INTO `sys_job_log` VALUES (1309, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:19:00', '2025-06-28 23:19:03', 2559, NULL, '2025-06-28 23:19:03');
INSERT INTO `sys_job_log` VALUES (1310, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:19:30', '2025-06-28 23:19:33', 2617, NULL, '2025-06-28 23:19:34');
INSERT INTO `sys_job_log` VALUES (1311, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:20:00', '2025-06-28 23:20:03', 2582, NULL, '2025-06-28 23:20:04');
INSERT INTO `sys_job_log` VALUES (1312, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:20:30', '2025-06-28 23:20:33', 2568, NULL, '2025-06-28 23:20:33');
INSERT INTO `sys_job_log` VALUES (1313, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:21:00', '2025-06-28 23:21:02', 2255, NULL, '2025-06-28 23:21:03');
INSERT INTO `sys_job_log` VALUES (1314, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:21:30', '2025-06-28 23:21:33', 2566, NULL, '2025-06-28 23:21:34');
INSERT INTO `sys_job_log` VALUES (1315, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:22:00', '2025-06-28 23:22:03', 2588, NULL, '2025-06-28 23:22:04');
INSERT INTO `sys_job_log` VALUES (1316, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:22:30', '2025-06-28 23:22:33', 2533, NULL, '2025-06-28 23:22:34');
INSERT INTO `sys_job_log` VALUES (1317, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:23:00', '2025-06-28 23:23:03', 2521, NULL, '2025-06-28 23:23:04');
INSERT INTO `sys_job_log` VALUES (1318, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:23:30', '2025-06-28 23:23:32', 2424, NULL, '2025-06-28 23:23:33');
INSERT INTO `sys_job_log` VALUES (1319, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:24:00', '2025-06-28 23:24:03', 2518, NULL, '2025-06-28 23:24:03');
INSERT INTO `sys_job_log` VALUES (1320, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:24:30', '2025-06-28 23:24:32', 2426, NULL, '2025-06-28 23:24:33');
INSERT INTO `sys_job_log` VALUES (1321, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:25:00', '2025-06-28 23:25:03', 2599, NULL, '2025-06-28 23:25:03');
INSERT INTO `sys_job_log` VALUES (1322, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:25:30', '2025-06-28 23:25:32', 2475, NULL, '2025-06-28 23:25:33');
INSERT INTO `sys_job_log` VALUES (1323, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:26:00', '2025-06-28 23:26:03', 2614, NULL, '2025-06-28 23:26:04');
INSERT INTO `sys_job_log` VALUES (1324, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-28 23:26:30', '2025-06-28 23:26:32', 2288, NULL, '2025-06-28 23:26:33');
INSERT INTO `sys_job_log` VALUES (1325, 1, 'testScheduledTask', '测试定时任务', 0, '2025-06-29 03:22:11', '2025-06-29 13:09:23', 35232314, 'Could not open JDBC Connection for transaction; nested exception is com.mysql.cj.jdbc.exceptions.CommunicationsException: Communications link failure\n\nThe last packet successfully received from the server was 19,609 milliseconds ago. The last packet sent successfully to the server was 5,958,469 milliseconds ago.', '2025-06-29 13:09:24');
INSERT INTO `sys_job_log` VALUES (1326, 2, 'logCleanTask', '日志清理任务', 1, '2025-06-29 03:22:11', '2025-06-29 13:09:24', 35232984, NULL, '2025-06-29 13:09:24');
INSERT INTO `sys_job_log` VALUES (1327, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:09:30', '2025-06-29 13:09:32', 2247, NULL, '2025-06-29 13:09:33');
INSERT INTO `sys_job_log` VALUES (1328, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:10:00', '2025-06-29 13:10:03', 2574, NULL, '2025-06-29 13:10:04');
INSERT INTO `sys_job_log` VALUES (1329, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:10:30', '2025-06-29 13:10:32', 2343, NULL, '2025-06-29 13:10:33');
INSERT INTO `sys_job_log` VALUES (1330, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:11:00', '2025-06-29 13:11:03', 2693, NULL, '2025-06-29 13:11:04');
INSERT INTO `sys_job_log` VALUES (1331, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:11:30', '2025-06-29 13:11:32', 2476, NULL, '2025-06-29 13:11:34');
INSERT INTO `sys_job_log` VALUES (1332, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:12:00', '2025-06-29 13:12:03', 2576, NULL, '2025-06-29 13:12:04');
INSERT INTO `sys_job_log` VALUES (1333, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:12:30', '2025-06-29 13:12:32', 2461, NULL, '2025-06-29 13:12:34');
INSERT INTO `sys_job_log` VALUES (1334, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:13:00', '2025-06-29 13:13:03', 2605, NULL, '2025-06-29 13:13:04');
INSERT INTO `sys_job_log` VALUES (1335, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:13:30', '2025-06-29 13:13:33', 2587, NULL, '2025-06-29 13:13:34');
INSERT INTO `sys_job_log` VALUES (1336, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:14:00', '2025-06-29 13:14:03', 2571, NULL, '2025-06-29 13:14:04');
INSERT INTO `sys_job_log` VALUES (1337, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:14:30', '2025-06-29 13:14:33', 2597, NULL, '2025-06-29 13:14:34');
INSERT INTO `sys_job_log` VALUES (1338, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:15:00', '2025-06-29 13:15:03', 2571, NULL, '2025-06-29 13:15:04');
INSERT INTO `sys_job_log` VALUES (1339, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:15:30', '2025-06-29 13:15:32', 2473, NULL, '2025-06-29 13:15:33');
INSERT INTO `sys_job_log` VALUES (1340, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:16:00', '2025-06-29 13:16:03', 2603, NULL, '2025-06-29 13:16:04');
INSERT INTO `sys_job_log` VALUES (1341, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:16:30', '2025-06-29 13:16:33', 2543, NULL, '2025-06-29 13:16:34');
INSERT INTO `sys_job_log` VALUES (1342, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:17:00', '2025-06-29 13:17:03', 2607, NULL, '2025-06-29 13:17:04');
INSERT INTO `sys_job_log` VALUES (1343, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:17:30', '2025-06-29 13:17:33', 2586, NULL, '2025-06-29 13:17:34');
INSERT INTO `sys_job_log` VALUES (1344, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:18:00', '2025-06-29 13:18:03', 2604, NULL, '2025-06-29 13:18:04');
INSERT INTO `sys_job_log` VALUES (1345, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:18:30', '2025-06-29 13:18:33', 2605, NULL, '2025-06-29 13:18:34');
INSERT INTO `sys_job_log` VALUES (1346, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:19:00', '2025-06-29 13:19:03', 2569, NULL, '2025-06-29 13:19:04');
INSERT INTO `sys_job_log` VALUES (1347, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:19:30', '2025-06-29 13:19:33', 2535, NULL, '2025-06-29 13:19:33');
INSERT INTO `sys_job_log` VALUES (1348, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:20:00', '2025-06-29 13:20:03', 2638, NULL, '2025-06-29 13:20:04');
INSERT INTO `sys_job_log` VALUES (1349, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:20:30', '2025-06-29 13:20:32', 2397, NULL, '2025-06-29 13:20:33');
INSERT INTO `sys_job_log` VALUES (1350, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:21:00', '2025-06-29 13:21:03', 2641, NULL, '2025-06-29 13:21:04');
INSERT INTO `sys_job_log` VALUES (1351, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:21:30', '2025-06-29 13:21:33', 2558, NULL, '2025-06-29 13:21:34');
INSERT INTO `sys_job_log` VALUES (1352, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:22:00', '2025-06-29 13:22:03', 2635, NULL, '2025-06-29 13:22:04');
INSERT INTO `sys_job_log` VALUES (1353, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:22:30', '2025-06-29 13:22:33', 2620, NULL, '2025-06-29 13:22:34');
INSERT INTO `sys_job_log` VALUES (1354, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:23:00', '2025-06-29 13:23:03', 2653, NULL, '2025-06-29 13:23:04');
INSERT INTO `sys_job_log` VALUES (1355, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:23:30', '2025-06-29 13:23:33', 2541, NULL, '2025-06-29 13:23:34');
INSERT INTO `sys_job_log` VALUES (1356, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:24:00', '2025-06-29 13:24:03', 2657, NULL, '2025-06-29 13:24:04');
INSERT INTO `sys_job_log` VALUES (1357, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:24:30', '2025-06-29 13:24:33', 2591, NULL, '2025-06-29 13:24:34');
INSERT INTO `sys_job_log` VALUES (1358, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:25:00', '2025-06-29 13:25:03', 2652, NULL, '2025-06-29 13:25:04');
INSERT INTO `sys_job_log` VALUES (1359, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:25:30', '2025-06-29 13:25:32', 2425, NULL, '2025-06-29 13:25:33');
INSERT INTO `sys_job_log` VALUES (1360, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:26:00', '2025-06-29 13:26:03', 2703, NULL, '2025-06-29 13:26:04');
INSERT INTO `sys_job_log` VALUES (1361, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:26:30', '2025-06-29 13:26:33', 2555, NULL, '2025-06-29 13:26:34');
INSERT INTO `sys_job_log` VALUES (1362, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:27:00', '2025-06-29 13:27:03', 2572, NULL, '2025-06-29 13:27:04');
INSERT INTO `sys_job_log` VALUES (1363, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:27:30', '2025-06-29 13:27:33', 2588, NULL, '2025-06-29 13:27:33');
INSERT INTO `sys_job_log` VALUES (1364, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:28:00', '2025-06-29 13:28:03', 2564, NULL, '2025-06-29 13:28:04');
INSERT INTO `sys_job_log` VALUES (1365, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:28:30', '2025-06-29 13:28:33', 2590, NULL, '2025-06-29 13:28:34');
INSERT INTO `sys_job_log` VALUES (1366, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:29:00', '2025-06-29 13:29:03', 2571, NULL, '2025-06-29 13:29:04');
INSERT INTO `sys_job_log` VALUES (1367, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:29:30', '2025-06-29 13:29:32', 2491, NULL, '2025-06-29 13:29:33');
INSERT INTO `sys_job_log` VALUES (1368, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:30:00', '2025-06-29 13:30:03', 2610, NULL, '2025-06-29 13:30:04');
INSERT INTO `sys_job_log` VALUES (1369, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:30:30', '2025-06-29 13:30:33', 2584, NULL, '2025-06-29 13:30:33');
INSERT INTO `sys_job_log` VALUES (1370, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:31:00', '2025-06-29 13:31:03', 2570, NULL, '2025-06-29 13:31:04');
INSERT INTO `sys_job_log` VALUES (1371, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:31:30', '2025-06-29 13:31:33', 2474, NULL, '2025-06-29 13:31:33');
INSERT INTO `sys_job_log` VALUES (1372, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:32:00', '2025-06-29 13:32:03', 2522, NULL, '2025-06-29 13:32:04');
INSERT INTO `sys_job_log` VALUES (1373, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:32:30', '2025-06-29 13:32:33', 2605, NULL, '2025-06-29 13:32:34');
INSERT INTO `sys_job_log` VALUES (1374, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:33:00', '2025-06-29 13:33:03', 2631, NULL, '2025-06-29 13:33:04');
INSERT INTO `sys_job_log` VALUES (1375, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:33:30', '2025-06-29 13:33:32', 2462, NULL, '2025-06-29 13:33:34');
INSERT INTO `sys_job_log` VALUES (1376, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:34:00', '2025-06-29 13:34:03', 2620, NULL, '2025-06-29 13:34:04');
INSERT INTO `sys_job_log` VALUES (1377, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:34:30', '2025-06-29 13:34:33', 2622, NULL, '2025-06-29 13:34:34');
INSERT INTO `sys_job_log` VALUES (1378, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:35:00', '2025-06-29 13:35:03', 2576, NULL, '2025-06-29 13:35:04');
INSERT INTO `sys_job_log` VALUES (1379, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:35:30', '2025-06-29 13:35:32', 2260, NULL, '2025-06-29 13:35:33');
INSERT INTO `sys_job_log` VALUES (1380, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:36:00', '2025-06-29 13:36:03', 2651, NULL, '2025-06-29 13:36:04');
INSERT INTO `sys_job_log` VALUES (1381, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:36:30', '2025-06-29 13:36:33', 2636, NULL, '2025-06-29 13:36:34');
INSERT INTO `sys_job_log` VALUES (1382, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:37:00', '2025-06-29 13:37:03', 2554, NULL, '2025-06-29 13:37:03');
INSERT INTO `sys_job_log` VALUES (1383, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:37:30', '2025-06-29 13:37:32', 2251, NULL, '2025-06-29 13:37:33');
INSERT INTO `sys_job_log` VALUES (1384, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:38:00', '2025-06-29 13:38:03', 2636, NULL, '2025-06-29 13:38:04');
INSERT INTO `sys_job_log` VALUES (1385, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:38:30', '2025-06-29 13:38:33', 2540, NULL, '2025-06-29 13:38:34');
INSERT INTO `sys_job_log` VALUES (1386, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:39:00', '2025-06-29 13:39:03', 2585, NULL, '2025-06-29 13:39:04');
INSERT INTO `sys_job_log` VALUES (1387, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:39:30', '2025-06-29 13:39:33', 2595, NULL, '2025-06-29 13:39:34');
INSERT INTO `sys_job_log` VALUES (1388, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:40:00', '2025-06-29 13:40:03', 2588, NULL, '2025-06-29 13:40:04');
INSERT INTO `sys_job_log` VALUES (1389, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:40:30', '2025-06-29 13:40:33', 2557, NULL, '2025-06-29 13:40:34');
INSERT INTO `sys_job_log` VALUES (1390, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:41:00', '2025-06-29 13:41:03', 2555, NULL, '2025-06-29 13:41:04');
INSERT INTO `sys_job_log` VALUES (1391, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:41:30', '2025-06-29 13:41:33', 2653, NULL, '2025-06-29 13:41:33');
INSERT INTO `sys_job_log` VALUES (1392, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:42:00', '2025-06-29 13:42:03', 2571, NULL, '2025-06-29 13:42:04');
INSERT INTO `sys_job_log` VALUES (1393, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:42:30', '2025-06-29 13:42:33', 2575, NULL, '2025-06-29 13:42:34');
INSERT INTO `sys_job_log` VALUES (1394, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:43:00', '2025-06-29 13:43:03', 2556, NULL, '2025-06-29 13:43:04');
INSERT INTO `sys_job_log` VALUES (1395, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:43:30', '2025-06-29 13:43:33', 2488, NULL, '2025-06-29 13:43:33');
INSERT INTO `sys_job_log` VALUES (1396, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:44:00', '2025-06-29 13:44:03', 2600, NULL, '2025-06-29 13:44:04');
INSERT INTO `sys_job_log` VALUES (1397, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:44:30', '2025-06-29 13:44:33', 2592, NULL, '2025-06-29 13:44:34');
INSERT INTO `sys_job_log` VALUES (1398, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:45:00', '2025-06-29 13:45:03', 2610, NULL, '2025-06-29 13:45:04');
INSERT INTO `sys_job_log` VALUES (1399, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:45:30', '2025-06-29 13:45:33', 2492, NULL, '2025-06-29 13:45:33');
INSERT INTO `sys_job_log` VALUES (1400, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:46:00', '2025-06-29 13:46:03', 2603, NULL, '2025-06-29 13:46:04');
INSERT INTO `sys_job_log` VALUES (1401, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:46:30', '2025-06-29 13:46:33', 2606, NULL, '2025-06-29 13:46:34');
INSERT INTO `sys_job_log` VALUES (1402, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:47:00', '2025-06-29 13:47:03', 2577, NULL, '2025-06-29 13:47:04');
INSERT INTO `sys_job_log` VALUES (1403, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:47:30', '2025-06-29 13:47:33', 2575, NULL, '2025-06-29 13:47:34');
INSERT INTO `sys_job_log` VALUES (1404, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:48:00', '2025-06-29 13:48:03', 2603, NULL, '2025-06-29 13:48:04');
INSERT INTO `sys_job_log` VALUES (1405, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:48:30', '2025-06-29 13:48:33', 2623, NULL, '2025-06-29 13:48:33');
INSERT INTO `sys_job_log` VALUES (1406, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:49:00', '2025-06-29 13:49:03', 2625, NULL, '2025-06-29 13:49:04');
INSERT INTO `sys_job_log` VALUES (1407, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:49:30', '2025-06-29 13:49:33', 2627, NULL, '2025-06-29 13:49:34');
INSERT INTO `sys_job_log` VALUES (1408, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:50:00', '2025-06-29 13:50:03', 2643, NULL, '2025-06-29 13:50:04');
INSERT INTO `sys_job_log` VALUES (1409, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:50:30', '2025-06-29 13:50:33', 2542, NULL, '2025-06-29 13:50:34');
INSERT INTO `sys_job_log` VALUES (1410, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:51:00', '2025-06-29 13:51:03', 2573, NULL, '2025-06-29 13:51:04');
INSERT INTO `sys_job_log` VALUES (1411, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:51:30', '2025-06-29 13:51:33', 2637, NULL, '2025-06-29 13:51:34');
INSERT INTO `sys_job_log` VALUES (1412, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:52:00', '2025-06-29 13:52:03', 2648, NULL, '2025-06-29 13:52:04');
INSERT INTO `sys_job_log` VALUES (1413, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:52:30', '2025-06-29 13:52:33', 2523, NULL, '2025-06-29 13:52:34');
INSERT INTO `sys_job_log` VALUES (1414, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:53:00', '2025-06-29 13:53:03', 2676, NULL, '2025-06-29 13:53:04');
INSERT INTO `sys_job_log` VALUES (1415, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:53:30', '2025-06-29 13:53:33', 2574, NULL, '2025-06-29 13:53:34');
INSERT INTO `sys_job_log` VALUES (1416, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:54:00', '2025-06-29 13:54:03', 2666, NULL, '2025-06-29 13:54:04');
INSERT INTO `sys_job_log` VALUES (1417, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:54:30', '2025-06-29 13:54:33', 2679, NULL, '2025-06-29 13:54:34');
INSERT INTO `sys_job_log` VALUES (1418, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:55:00', '2025-06-29 13:55:03', 2586, NULL, '2025-06-29 13:55:04');
INSERT INTO `sys_job_log` VALUES (1419, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:55:30', '2025-06-29 13:55:32', 2493, NULL, '2025-06-29 13:55:33');
INSERT INTO `sys_job_log` VALUES (1420, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:56:00', '2025-06-29 13:56:03', 2573, NULL, '2025-06-29 13:56:04');
INSERT INTO `sys_job_log` VALUES (1421, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:56:30', '2025-06-29 13:56:33', 2576, NULL, '2025-06-29 13:56:34');
INSERT INTO `sys_job_log` VALUES (1422, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:57:00', '2025-06-29 13:57:03', 2666, NULL, '2025-06-29 13:57:04');
INSERT INTO `sys_job_log` VALUES (1423, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:57:30', '2025-06-29 13:57:33', 2575, NULL, '2025-06-29 13:57:34');
INSERT INTO `sys_job_log` VALUES (1424, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:58:00', '2025-06-29 13:58:03', 2538, NULL, '2025-06-29 13:58:04');
INSERT INTO `sys_job_log` VALUES (1425, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:58:30', '2025-06-29 13:58:33', 2587, NULL, '2025-06-29 13:58:34');
INSERT INTO `sys_job_log` VALUES (1426, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:59:00', '2025-06-29 13:59:03', 2578, NULL, '2025-06-29 13:59:04');
INSERT INTO `sys_job_log` VALUES (1427, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 13:59:30', '2025-06-29 13:59:33', 2589, NULL, '2025-06-29 13:59:34');
INSERT INTO `sys_job_log` VALUES (1428, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:00:00', '2025-06-29 14:00:03', 2608, NULL, '2025-06-29 14:00:04');
INSERT INTO `sys_job_log` VALUES (1429, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:00:30', '2025-06-29 14:00:33', 2587, NULL, '2025-06-29 14:00:34');
INSERT INTO `sys_job_log` VALUES (1430, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:01:00', '2025-06-29 14:01:03', 2590, NULL, '2025-06-29 14:01:04');
INSERT INTO `sys_job_log` VALUES (1431, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:01:30', '2025-06-29 14:01:33', 2608, NULL, '2025-06-29 14:01:34');
INSERT INTO `sys_job_log` VALUES (1432, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:02:00', '2025-06-29 14:02:03', 2586, NULL, '2025-06-29 14:02:04');
INSERT INTO `sys_job_log` VALUES (1433, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:02:30', '2025-06-29 14:02:33', 2605, NULL, '2025-06-29 14:02:34');
INSERT INTO `sys_job_log` VALUES (1434, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:03:00', '2025-06-29 14:03:03', 2589, NULL, '2025-06-29 14:03:04');
INSERT INTO `sys_job_log` VALUES (1435, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:03:30', '2025-06-29 14:03:33', 2527, NULL, '2025-06-29 14:03:34');
INSERT INTO `sys_job_log` VALUES (1436, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:04:00', '2025-06-29 14:04:03', 2621, NULL, '2025-06-29 14:04:04');
INSERT INTO `sys_job_log` VALUES (1437, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:04:30', '2025-06-29 14:04:33', 2590, NULL, '2025-06-29 14:04:34');
INSERT INTO `sys_job_log` VALUES (1438, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:05:00', '2025-06-29 14:05:03', 2622, NULL, '2025-06-29 14:05:04');
INSERT INTO `sys_job_log` VALUES (1439, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:05:30', '2025-06-29 14:05:33', 2511, NULL, '2025-06-29 14:05:34');
INSERT INTO `sys_job_log` VALUES (1440, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:06:00', '2025-06-29 14:06:03', 2661, NULL, '2025-06-29 14:06:04');
INSERT INTO `sys_job_log` VALUES (1441, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:06:30', '2025-06-29 14:06:33', 2646, NULL, '2025-06-29 14:06:34');
INSERT INTO `sys_job_log` VALUES (1442, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:07:00', '2025-06-29 14:07:03', 2656, NULL, '2025-06-29 14:07:04');
INSERT INTO `sys_job_log` VALUES (1443, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:07:30', '2025-06-29 14:07:32', 2270, NULL, '2025-06-29 14:07:33');
INSERT INTO `sys_job_log` VALUES (1444, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:08:00', '2025-06-29 14:08:03', 2655, NULL, '2025-06-29 14:08:04');
INSERT INTO `sys_job_log` VALUES (1445, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:08:30', '2025-06-29 14:08:33', 2653, NULL, '2025-06-29 14:08:34');
INSERT INTO `sys_job_log` VALUES (1446, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:09:00', '2025-06-29 14:09:03', 2653, NULL, '2025-06-29 14:09:04');
INSERT INTO `sys_job_log` VALUES (1447, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:09:30', '2025-06-29 14:09:33', 2496, NULL, '2025-06-29 14:09:34');
INSERT INTO `sys_job_log` VALUES (1448, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:10:00', '2025-06-29 14:10:03', 2672, NULL, '2025-06-29 14:10:04');
INSERT INTO `sys_job_log` VALUES (1449, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:10:30', '2025-06-29 14:10:32', 2460, NULL, '2025-06-29 14:10:33');
INSERT INTO `sys_job_log` VALUES (1450, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:11:00', '2025-06-29 14:11:03', 2590, NULL, '2025-06-29 14:11:04');
INSERT INTO `sys_job_log` VALUES (1451, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:11:30', '2025-06-29 14:11:33', 2505, NULL, '2025-06-29 14:11:33');
INSERT INTO `sys_job_log` VALUES (1452, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:12:00', '2025-06-29 14:12:03', 2573, NULL, '2025-06-29 14:12:04');
INSERT INTO `sys_job_log` VALUES (1453, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:12:30', '2025-06-29 14:12:33', 2596, NULL, '2025-06-29 14:12:34');
INSERT INTO `sys_job_log` VALUES (1454, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:13:00', '2025-06-29 14:13:03', 2894, NULL, '2025-06-29 14:13:04');
INSERT INTO `sys_job_log` VALUES (1455, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:13:30', '2025-06-29 14:13:33', 2576, NULL, '2025-06-29 14:13:34');
INSERT INTO `sys_job_log` VALUES (1456, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:14:00', '2025-06-29 14:14:03', 2570, NULL, '2025-06-29 14:14:04');
INSERT INTO `sys_job_log` VALUES (1457, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:14:30', '2025-06-29 14:14:33', 2590, NULL, '2025-06-29 14:14:34');
INSERT INTO `sys_job_log` VALUES (1458, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:15:00', '2025-06-29 14:15:03', 2587, NULL, '2025-06-29 14:15:04');
INSERT INTO `sys_job_log` VALUES (1459, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:15:30', '2025-06-29 14:15:32', 2452, NULL, '2025-06-29 14:15:33');
INSERT INTO `sys_job_log` VALUES (1460, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:16:00', '2025-06-29 14:16:03', 2493, NULL, '2025-06-29 14:16:04');
INSERT INTO `sys_job_log` VALUES (1461, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:16:30', '2025-06-29 14:16:33', 2610, NULL, '2025-06-29 14:16:33');
INSERT INTO `sys_job_log` VALUES (1462, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:17:00', '2025-06-29 14:17:03', 2607, NULL, '2025-06-29 14:17:04');
INSERT INTO `sys_job_log` VALUES (1463, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:17:30', '2025-06-29 14:17:33', 2609, NULL, '2025-06-29 14:17:34');
INSERT INTO `sys_job_log` VALUES (1464, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:18:00', '2025-06-29 14:18:03', 2605, NULL, '2025-06-29 14:18:04');
INSERT INTO `sys_job_log` VALUES (1465, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:18:30', '2025-06-29 14:18:33', 2531, NULL, '2025-06-29 14:18:34');
INSERT INTO `sys_job_log` VALUES (1466, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:19:00', '2025-06-29 14:19:03', 2555, NULL, '2025-06-29 14:19:04');
INSERT INTO `sys_job_log` VALUES (1467, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:19:30', '2025-06-29 14:19:33', 2531, NULL, '2025-06-29 14:19:34');
INSERT INTO `sys_job_log` VALUES (1468, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:20:00', '2025-06-29 14:20:03', 2621, NULL, '2025-06-29 14:20:04');
INSERT INTO `sys_job_log` VALUES (1469, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:20:30', '2025-06-29 14:20:32', 2238, NULL, '2025-06-29 14:20:33');
INSERT INTO `sys_job_log` VALUES (1470, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:21:00', '2025-06-29 14:21:03', 2637, NULL, '2025-06-29 14:21:04');
INSERT INTO `sys_job_log` VALUES (1471, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:21:30', '2025-06-29 14:21:33', 2622, NULL, '2025-06-29 14:21:34');
INSERT INTO `sys_job_log` VALUES (1472, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:22:00', '2025-06-29 14:22:03', 2621, NULL, '2025-06-29 14:22:04');
INSERT INTO `sys_job_log` VALUES (1473, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:23:14', '2025-06-29 14:23:19', 4712, NULL, '2025-06-29 14:23:20');
INSERT INTO `sys_job_log` VALUES (1474, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:23:30', '2025-06-29 14:23:33', 2722, NULL, '2025-06-29 14:23:34');
INSERT INTO `sys_job_log` VALUES (1475, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:24:00', '2025-06-29 14:24:03', 3121, NULL, '2025-06-29 14:24:05');
INSERT INTO `sys_job_log` VALUES (1476, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:24:30', '2025-06-29 14:24:33', 2526, NULL, '2025-06-29 14:24:33');
INSERT INTO `sys_job_log` VALUES (1477, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:25:00', '2025-06-29 14:25:02', 2463, NULL, '2025-06-29 14:25:04');
INSERT INTO `sys_job_log` VALUES (1478, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:25:30', '2025-06-29 14:25:33', 2575, NULL, '2025-06-29 14:25:33');
INSERT INTO `sys_job_log` VALUES (1479, 1, 'testScheduledTask', '测试定时任务', 1, '2025-06-29 14:26:00', '2025-06-29 14:26:03', 3418, NULL, '2025-06-29 14:26:05');

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_log`;
CREATE TABLE `sys_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `operation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '方法名',
  `params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '参数',
  `time` bigint(20) NULL DEFAULT NULL COMMENT '执行时长(毫秒)',
  `ip` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_log
-- ----------------------------
INSERT INTO `sys_log` VALUES (20, 'admin', 'executeNowJob', 'com.example.module.admin.controller.SysJobController.executeNow', '[3]', 99, '127.0.0.1', '2025-06-28 22:17:40');
INSERT INTO `sys_log` VALUES (21, 'admin', 'cleanExpiredLogsJobLog', 'com.example.module.admin.controller.SysJobLogController.cleanExpiredLogs', '[30]', 496, '127.0.0.1', '2025-06-28 22:18:02');
INSERT INTO `sys_log` VALUES (26, 'admin', 'executeNowJob', 'com.example.module.admin.controller.SysJobController.executeNow', '[4]', 114, '127.0.0.1', '2025-06-28 22:28:31');
INSERT INTO `sys_log` VALUES (27, 'admin', 'executeNowJob', 'com.example.module.admin.controller.SysJobController.executeNow', '[4]', 101, '127.0.0.1', '2025-06-28 22:28:58');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单URL',
  `perms` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `type` tinyint(4) NULL DEFAULT NULL COMMENT '类型 0：目录，1：菜单，2：按钮',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态 0：禁用，1：正常',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `path` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路径URL的最后一部分',
  `no_cache` tinyint(1) NULL DEFAULT 0 COMMENT '是否缓存（0：不缓存，1：缓存）',
  `affix` tinyint(1) NULL DEFAULT 0 COMMENT '是否固定在标签栏（0：不固定，1：固定）',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单标题（显示名称）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 124 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, 0, 'system', '/system', NULL, 0, 'el-icon-s-tools', 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', 'system', 0, 0, '系统管理');
INSERT INTO `sys_menu` VALUES (2, 1, 'system admin', '/system/admin', NULL, 1, 'el-icon-s-management', 1, 1, '2025-06-15 12:50:38', '2025-06-21 21:11:56', 'admin', 0, 0, '管理员管理');
INSERT INTO `sys_menu` VALUES (3, 1, 'system role', '/system/role', NULL, 1, 'el-icon-user-solid', 2, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', 'role', 0, 0, '角色管理');
INSERT INTO `sys_menu` VALUES (4, 1, 'system menu', '/system/menu', NULL, 1, 'el-icon-menu', 3, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', 'menu', 0, 0, '菜单管理');
INSERT INTO `sys_menu` VALUES (5, 2, '查看', NULL, 'sys:admin:list,sys:admin:info', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '查看');
INSERT INTO `sys_menu` VALUES (6, 2, '新增', NULL, 'sys:admin:save', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '新增');
INSERT INTO `sys_menu` VALUES (7, 2, '修改', NULL, 'sys:admin:update', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '修改');
INSERT INTO `sys_menu` VALUES (8, 2, '删除', NULL, 'sys:admin:delete', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '删除');
INSERT INTO `sys_menu` VALUES (9, 3, '查看', NULL, 'sys:role:list,sys:role:info', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '查看');
INSERT INTO `sys_menu` VALUES (10, 3, '新增', NULL, 'sys:role:save', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '新增');
INSERT INTO `sys_menu` VALUES (11, 3, '修改', NULL, 'sys:role:update', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '修改');
INSERT INTO `sys_menu` VALUES (12, 3, '删除', NULL, 'sys:role:delete', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '删除');
INSERT INTO `sys_menu` VALUES (13, 4, '查看', NULL, 'sys:menu:list,sys:menu:info', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '查看');
INSERT INTO `sys_menu` VALUES (14, 4, '新增', NULL, 'sys:menu:save', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '新增');
INSERT INTO `sys_menu` VALUES (15, 4, '修改', NULL, 'sys:menu:update', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '修改');
INSERT INTO `sys_menu` VALUES (16, 4, '删除', NULL, 'sys:menu:delete', 2, NULL, 0, 1, '2025-06-15 12:50:38', '2025-06-20 15:18:28', NULL, 0, 0, '删除');
INSERT INTO `sys_menu` VALUES (101, 0, 'dashboard', '/dashboard', NULL, 0, 'el-icon-s-home', 1, 1, '2025-06-15 13:00:00', '2025-06-20 15:00:00', 'dashboard', 0, 1, '仪表盘');
INSERT INTO `sys_menu` VALUES (102, 0, 'product', '/product', NULL, 0, 'el-icon-s-goods', 2, 1, '2025-06-15 13:01:00', '2025-06-20 15:01:00', 'product', 0, 0, '商品管理');
INSERT INTO `sys_menu` VALUES (103, 0, 'order', '/order', NULL, 0, 'el-icon-s-order', 3, 1, '2025-06-15 13:02:00', '2025-06-20 15:02:00', 'order', 0, 0, '订单管理');
INSERT INTO `sys_menu` VALUES (104, 0, 'user', '/user', NULL, 0, 'el-icon-user', 4, 1, '2025-06-15 13:03:00', '2025-06-20 15:03:00', 'user', 0, 0, '用户管理');
INSERT INTO `sys_menu` VALUES (105, 0, 'marketing', '/marketing', NULL, 0, 'el-icon-s-marketing', 5, 1, '2025-06-15 13:04:00', '2025-06-20 15:04:00', 'marketing', 0, 0, '营销管理');
INSERT INTO `sys_menu` VALUES (106, 0, 'finance', '/finance', NULL, 0, 'el-icon-s-finance', 6, 1, '2025-06-15 13:05:00', '2025-06-20 15:05:00', 'finance', 0, 0, '财务管理');
INSERT INTO `sys_menu` VALUES (107, 0, 'content', '/content', NULL, 0, 'el-icon-document', 7, 1, '2025-06-15 13:06:00', '2025-06-20 15:06:00', 'content', 0, 0, '内容管理');
INSERT INTO `sys_menu` VALUES (108, 0, 'statistics', '/statistics', NULL, 0, 'el-icon-s-data', 8, 1, '2025-06-15 13:07:00', '2025-06-20 15:07:00', 'statistics', 0, 0, '统计分析');
INSERT INTO `sys_menu` VALUES (109, 0, 'settings', '/settings', NULL, 0, 'el-icon-setting', 9, 1, '2025-06-15 13:08:00', '2025-06-20 15:08:00', 'settings', 0, 0, '系统设置');
INSERT INTO `sys_menu` VALUES (110, 0, 'logs', '/logs', NULL, 0, 'el-icon-notebook-1', 10, 1, '2025-06-15 13:09:00', '2025-06-20 15:09:00', 'logs', 0, 0, '日志管理');
INSERT INTO `sys_menu` VALUES (111, 0, 'message', '/message', NULL, 0, 'el-icon-message', 11, 1, '2025-06-15 13:10:00', '2025-06-20 15:10:00', 'message', 0, 0, '消息中心');
INSERT INTO `sys_menu` VALUES (112, 0, 'storage', '/storage', NULL, 0, 'el-icon-folder', 12, 1, '2025-06-15 13:11:00', '2025-06-20 15:11:00', 'storage', 0, 0, '存储管理');
INSERT INTO `sys_menu` VALUES (113, 0, 'payment', '/payment', NULL, 0, 'el-icon-money', 13, 1, '2025-06-15 13:12:00', '2025-06-20 15:12:00', 'payment', 0, 0, '支付管理');
INSERT INTO `sys_menu` VALUES (114, 0, 'logistics', '/logistics', NULL, 0, 'el-icon-truck', 14, 1, '2025-06-15 13:13:00', '2025-06-20 15:13:00', 'logistics', 0, 0, '物流管理');
INSERT INTO `sys_menu` VALUES (115, 0, 'coupon', '/coupon', NULL, 0, 'el-icon-discount', 15, 1, '2025-06-15 13:14:00', '2025-06-20 15:14:00', 'coupon', 0, 0, '优惠券管理');
INSERT INTO `sys_menu` VALUES (116, 0, 'comment', '/comment', NULL, 0, 'el-icon-chat-dot-square', 16, 1, '2025-06-15 13:15:00', '2025-06-20 15:15:00', 'comment', 0, 0, '评论管理');
INSERT INTO `sys_menu` VALUES (117, 0, 'report', '/report', NULL, 0, 'el-icon-pie-chart', 17, 1, '2025-06-15 13:16:00', '2025-06-20 15:16:00', 'report', 0, 0, '报表管理');
INSERT INTO `sys_menu` VALUES (118, 0, 'category', '/category', NULL, 0, 'el-icon-collection', 18, 1, '2025-06-15 13:17:00', '2025-06-20 15:17:00', 'category', 0, 0, '分类管理');
INSERT INTO `sys_menu` VALUES (119, 0, 'tag', '/tag', NULL, 0, 'el-icon-collection-tag', 19, 1, '2025-06-15 13:18:00', '2025-06-20 15:18:00', 'tag', 0, 0, '标签管理');
INSERT INTO `sys_menu` VALUES (120, 0, 'notification', '/notification', NULL, 0, 'el-icon-bell', 20, 1, '2025-06-15 13:19:00', '2025-06-20 15:19:00', 'notification', 0, 0, '通知管理');
INSERT INTO `sys_menu` VALUES (122, 1, 'system job', '/system/job', '', 1, 'el-icon-pie-chart', 999, 1, '2025-06-27 17:22:32', '2025-06-27 09:23:47', NULL, 0, 0, '定时任务管理');
INSERT INTO `sys_menu` VALUES (123, 1, 'system conf', '/system/conf', '', 1, 'el-icon-setting', 999, 1, '2025-06-27 19:14:39', '2025-06-27 19:14:39', 'conf', 0, 0, '系统配置');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色标识',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '角色描述',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态 0：禁用，1：正常',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_role_code`(`role_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', '拥有所有权限', 1, '2025-05-25 03:30:45', '2025-06-13 12:50:09');
INSERT INTO `sys_role` VALUES (2, '财务主管1', 'future_manager', '', 1, '2025-06-13 21:46:35', '2025-06-22 20:48:20');
INSERT INTO `sys_role` VALUES (3, '运营经理', 'operation_manager', '负责平台运营管理，商品上下架、活动策划等', 1, '2025-01-01 10:00:00', '2025-01-01 10:00:00');
INSERT INTO `sys_role` VALUES (4, '商品管理员', 'product_admin', '负责商品信息管理、分类管理、库存管理', 1, '2025-01-02 10:00:00', '2025-01-02 10:00:00');
INSERT INTO `sys_role` VALUES (5, '订单管理员', 'order_admin', '负责订单处理、发货管理、售后处理', 1, '2025-01-03 10:00:00', '2025-01-03 10:00:00');
INSERT INTO `sys_role` VALUES (6, '客服专员', 'customer_service', '负责客户咨询、投诉处理、在线客服', 1, '2025-01-04 10:00:00', '2025-01-04 10:00:00');
INSERT INTO `sys_role` VALUES (7, '营销专员', 'marketing_specialist', '负责营销活动、优惠券管理、推广策略', 1, '2025-01-05 10:00:00', '2025-01-05 10:00:00');
INSERT INTO `sys_role` VALUES (8, '财务专员', 'finance_specialist', '负责财务数据查看、账单核对、收支统计', 1, '2025-01-06 10:00:00', '2025-01-06 10:00:00');
INSERT INTO `sys_role` VALUES (9, '仓库管理员', 'warehouse_admin', '负责库存管理、入库出库、盘点作业', 1, '2025-01-07 10:00:00', '2025-01-07 10:00:00');
INSERT INTO `sys_role` VALUES (11, '内容编辑', 'content_editor', '负责商品描述编辑、图片处理、内容审核', 1, '2025-01-09 10:00:00', '2025-01-09 10:00:00');
INSERT INTO `sys_role` VALUES (12, '采购专员', 'procurement_specialist', '负责供应商管理、采购计划、成本控制', 0, '2025-01-10 10:00:00', '2025-06-22 22:04:28');
INSERT INTO `sys_role` VALUES (13, '技术支持', 'tech_support', '负责系统维护、技术问题处理、用户支持', 1, '2025-01-11 10:00:00', '2025-01-11 10:00:00');
INSERT INTO `sys_role` VALUES (14, '质量检查员', 'quality_inspector', '负责商品质量检查、退换货审核、质量标准制定', 1, '2025-01-12 10:00:00', '2025-01-12 10:00:00');
INSERT INTO `sys_role` VALUES (15, '物流协调员', 'logistics_coordinator', '负责物流配送、快递合作、配送路线优化', 1, '2025-01-13 10:00:00', '2025-01-13 10:00:00');
INSERT INTO `sys_role` VALUES (16, '会员管理员', 'member_admin', '负责会员等级管理、积分系统、会员活动', 1, '2025-01-14 10:00:00', '2025-01-14 10:00:00');
INSERT INTO `sys_role` VALUES (17, '安全管理员', 'security_admin', '负责系统安全、权限管理、风险控制', 1, '2025-01-15 10:00:00', '2025-01-15 10:00:00');
INSERT INTO `sys_role` VALUES (18, '渠道专员', 'channel_specialist', '负责渠道合作、分销管理、合作伙伴维护', 1, '2025-01-16 10:00:00', '2025-01-16 10:00:00');
INSERT INTO `sys_role` VALUES (19, '品牌经理', 'brand_manager', '负责品牌建设、品牌推广、品牌形象维护', 1, '2025-01-17 10:00:00', '2025-01-17 10:00:00');
INSERT INTO `sys_role` VALUES (20, '培训专员', 'training_specialist', '负责员工培训、操作指导、知识库维护', 1, '2025-01-18 10:00:00', '2025-01-18 10:00:00');
INSERT INTO `sys_role` VALUES (21, '审计专员', 'audit_specialist', '负责内部审计、合规检查、风险评估', 1, '2025-01-19 10:00:00', '2025-01-19 10:00:00');
INSERT INTO `sys_role` VALUES (22, '店铺运营', 'shop_operator', '负责店铺日常运营、页面装修、活动执行', 1, '2025-01-20 10:00:00', '2025-01-20 10:00:00');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_role_menu`(`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 177 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色与菜单关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (64, 1, 1, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (65, 1, 6, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (66, 1, 7, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (67, 1, 8, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (68, 1, 13, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (69, 1, 14, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (70, 1, 15, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (71, 1, 16, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (72, 1, 2, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (73, 1, 101, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (74, 1, 4, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (75, 1, 9, '2025-06-25 21:39:06');
INSERT INTO `sys_role_menu` VALUES (163, 2, 1, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (164, 2, 5, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (165, 2, 7, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (166, 2, 2, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (167, 2, 3, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (168, 2, 4, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (169, 2, 107, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (170, 2, 9, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (171, 2, 11, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (172, 2, 13, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (173, 2, 15, '2025-06-25 22:49:02');
INSERT INTO `sys_role_menu` VALUES (174, 4, 6, '2025-06-28 22:03:13');
INSERT INTO `sys_role_menu` VALUES (175, 4, 2, '2025-06-28 22:03:13');
INSERT INTO `sys_role_menu` VALUES (176, 4, 1, '2025-06-28 22:03:13');

-- ----------------------------
-- Table structure for t_order
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '订单编号',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `total_amount` decimal(10, 2) NOT NULL COMMENT '订单总金额',
  `pay_amount` decimal(10, 2) NOT NULL COMMENT '实付金额',
  `discount_amount` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '优惠金额',
  `freight_amount` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '运费',
  `pay_type` tinyint(4) NULL DEFAULT NULL COMMENT '支付方式：1-微信支付，2-支付宝，3-银行卡',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `source` tinyint(4) NULL DEFAULT 1 COMMENT '订单来源：1-微信小程序，2-H5，3-APP',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '订单状态：0-待支付，1-已支付，2-已发货，3-已完成，4-已取消，5-已退款',
  `consignee` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人姓名',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人手机号',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货地址',
  `message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单留言',
  `pay_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付流水号',
  `delivery_company` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '物流公司',
  `delivery_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '物流单号',
  `delivery_time` datetime NULL DEFAULT NULL COMMENT '发货时间',
  `confirm_time` datetime NULL DEFAULT NULL COMMENT '确认收货时间',
  `cancel_time` datetime NULL DEFAULT NULL COMMENT '取消时间',
  `cancel_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '取消原因',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除：0-否，1-是',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_order_no`(`order_no`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES (1, 'O202305151001', 2, 199.00, 189.00, 10.00, 0.00, 1, '2023-05-15 10:15:23', 1, 3, '张三', '13800138001', '北京市朝阳区建国路88号', '请尽快发货', 'WX202305151001', '顺丰速运', 'SF1234567890', '2023-05-16 09:23:15', '2023-05-18 14:30:00', NULL, NULL, NULL, 0, '2023-05-15 10:01:23', '2025-05-24 12:55:30');
INSERT INTO `t_order` VALUES (2, 'O202305151002', 2, 299.00, 279.00, 20.00, 0.00, 1, '2023-05-15 10:30:45', 1, 3, '李四', '13800138002', '上海市浦东新区陆家嘴金融中心', '周末送达', 'WX202305151002', '顺丰速运', 'SF1234567891', '2023-05-16 10:45:32', '2023-05-18 18:20:15', NULL, NULL, NULL, 0, '2023-05-15 10:25:12', '2025-05-24 12:55:30');
INSERT INTO `t_order` VALUES (3, 'O202305151003', 2, 99.00, 99.00, 0.00, 0.00, 2, '2023-05-15 11:05:38', 2, 3, '王五', '13800138003', '广州市天河区天河路123号', NULL, 'ZFB202305151003', '圆通速递', 'YT1234567890', '2023-05-16 14:25:16', '2023-05-19 09:12:45', NULL, NULL, NULL, 0, '2023-05-15 11:01:38', '2025-05-24 12:55:30');
INSERT INTO `t_order` VALUES (4, 'O202305151004', 2, 599.00, 549.00, 50.00, 0.00, 1, '2023-05-15 13:42:51', 1, 3, '赵六', '13800138004', '深圳市南山区科技园', '请提前电话联系', 'WX202305151004', '中通快递', 'ZT1234567890', '2023-05-16 16:32:18', '2023-05-19 18:45:23', NULL, NULL, NULL, 0, '2023-05-15 13:30:21', '2025-05-24 12:55:30');
INSERT INTO `t_order` VALUES (5, 'O202305151005', 2, 899.00, 879.00, 20.00, 0.00, 1, '2023-05-15 14:53:27', 1, 3, '钱七', '13800138005', '杭州市西湖区西湖文化广场', NULL, 'WX202305151005', '申通快递', 'ST1234567890', '2023-05-17 09:12:35', '2023-05-20 10:30:45', NULL, NULL, NULL, 0, '2023-05-15 14:45:27', '2025-05-24 12:55:30');
INSERT INTO `t_order` VALUES (6, 'O202305151006', 2, 1299.00, 1199.00, 100.00, 0.00, 2, '2023-05-15 15:28:39', 3, 3, '孙八', '13800138006', '成都市锦江区锦江路456号', '需要发票', 'ZFB202305151006', '韵达快递', 'YD1234567890', '2023-05-17 11:42:18', '2023-05-21 14:25:36', NULL, NULL, NULL, 0, '2023-05-15 15:21:39', '2025-05-24 12:55:31');
INSERT INTO `t_order` VALUES (7, 'O202305151007', 2, 499.00, 459.00, 40.00, 0.00, 1, '2023-05-15 16:42:53', 1, 3, '张三', '13800138001', '北京市朝阳区建国路88号', NULL, 'WX202305151007', '顺丰速运', 'SF1234567892', '2023-05-17 14:23:45', '2023-05-21 19:30:25', NULL, NULL, NULL, 0, '2023-05-15 16:35:53', '2025-05-24 12:55:31');
INSERT INTO `t_order` VALUES (8, 'O202305151008', 2, 799.00, 749.00, 50.00, 0.00, 1, NULL, 1, 4, '李四', '13800138002', '上海市浦东新区陆家嘴金融中心', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '用户取消', 0, '2023-05-15 17:12:31', '2025-05-24 12:55:31');
INSERT INTO `t_order` VALUES (9, 'O202305151009', 2, 399.00, 369.00, 30.00, 0.00, NULL, NULL, 2, 0, '王五', '13800138003', '广州市天河区天河路123号', '请使用环保包装', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-15 18:05:43', '2025-05-24 12:55:31');
INSERT INTO `t_order` VALUES (10, 'O202305151010', 2, 699.00, 649.00, 50.00, 0.00, 3, '2023-05-15 19:32:45', 3, 2, '赵六', '13800138004', '深圳市南山区科技园', NULL, 'BANK202305151010', '京东物流', 'JD1234567890', '2023-05-17 16:28:43', NULL, NULL, NULL, NULL, 0, '2023-05-15 19:20:45', '2025-05-24 12:55:31');
INSERT INTO `t_order` VALUES (11, 'O202305151011', 2, 199.00, 199.00, 0.00, 0.00, NULL, NULL, 1, 0, '钱七', '13800138005', '杭州市西湖区西湖文化广场', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-15 20:15:37', '2025-05-24 12:55:32');
INSERT INTO `t_order` VALUES (12, 'O202305151012', 2, 299.00, 269.00, 30.00, 0.00, 1, '2023-05-15 21:05:28', 1, 1, '孙八', '13800138006', '成都市锦江区锦江路456号', NULL, 'WX202305151012', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-15 20:58:28', '2025-05-24 12:55:32');
INSERT INTO `t_order` VALUES (13, 'O202305151013', 2, 999.00, 899.00, 100.00, 0.00, 1, '2023-05-15 21:42:36', 1, 2, '周九', '13800138007', '武汉市江汉区江汉路789号', '需要礼品包装', 'WX202305151013', '邮政快递', 'YZ1234567890', '2023-05-17 18:36:42', NULL, NULL, NULL, NULL, 0, '2023-05-15 21:35:36', '2025-05-24 12:55:32');
INSERT INTO `t_order` VALUES (14, 'O202305151014', 2, 399.00, 399.00, 0.00, 0.00, 2, '2023-05-15 22:15:47', 2, 1, '吴十', '13800138008', '南京市鼓楼区中山路321号', NULL, 'ZFB202305151014', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-15 22:10:47', '2025-05-24 12:55:32');
INSERT INTO `t_order` VALUES (15, 'O202305151015', 2, 599.00, 569.00, 30.00, 0.00, NULL, NULL, 1, 0, '郑十一', '13800138009', '天津市和平区和平路159号', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-15 22:45:38', '2025-05-24 12:55:32');
INSERT INTO `t_order` VALUES (16, 'O202305151016', 2, 899.00, 849.00, 50.00, 0.00, 1, '2023-05-15 23:05:29', 1, 1, '冯十二', '13800138010', '重庆市渝北区渝北路753号', '请安全包装', 'WX202305151016', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-15 23:01:29', '2025-05-24 12:55:32');
INSERT INTO `t_order` VALUES (17, 'O202305151017', 2, 299.00, 289.00, 10.00, 0.00, 1, '2023-05-16 09:15:34', 1, 2, '张三', '13800138001', '北京市朝阳区建国路88号', NULL, 'WX202305151017', '顺丰速运', 'SF1234567893', '2023-05-17 19:42:36', NULL, NULL, NULL, NULL, 0, '2023-05-16 09:10:34', '2025-05-24 12:55:33');
INSERT INTO `t_order` VALUES (18, 'O202305151018', 2, 499.00, 459.00, 40.00, 0.00, 1, '2023-05-16 10:25:48', 1, 1, '李四', '13800138002', '上海市浦东新区陆家嘴金融中心', NULL, 'WX202305151018', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-16 10:20:48', '2025-05-24 12:55:33');
INSERT INTO `t_order` VALUES (19, 'O202305151019', 2, 799.00, 759.00, 40.00, 0.00, 2, '2023-05-16 11:35:42', 2, 1, '王五', '13800138003', '广州市天河区天河路123号', '周末勿扰', 'ZFB202305151019', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-16 11:30:42', '2025-05-24 12:55:33');
INSERT INTO `t_order` VALUES (20, 'O202305151020', 2, 1099.00, 999.00, 100.00, 0.00, NULL, NULL, 1, 0, '赵六', '13800138004', '深圳市南山区科技园', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, '2023-05-16 12:05:37', '2025-05-24 12:55:33');

-- ----------------------------
-- Table structure for wx_user
-- ----------------------------
DROP TABLE IF EXISTS `wx_user`;
CREATE TABLE `wx_user`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `open_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '微信openid',
  `union_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信unionid',
  `session_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '会话密钥',
  `nick_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `avatar_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像地址',
  `gender` tinyint(1) NULL DEFAULT 0 COMMENT '性别 0-未知 1-男 2-女',
  `country` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '国家',
  `province` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份',
  `city` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '城市',
  `language` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '语言',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号码',
  `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '状态 0-禁用 1-正常',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除 0-否 1-是',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_open_id`(`open_id`) USING BTREE,
  INDEX `idx_phone`(`phone`) USING BTREE,
  INDEX `idx_union_id`(`union_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '微信用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wx_user
-- ----------------------------
INSERT INTO `wx_user` VALUES (1, 'oXhGJ5Ug8Jxxxxxxxxx', 'o6_bmasdasdsad6_2sgVt7hMZOPfL', 'tiihtNczf5xxxxx==', '张三', 'https://thirdwx.qlogo.cn/mmopen/vi_32/xxx/132', 1, '中国', '广东', '深圳', 'zh_CN', '13800138000', '2025-05-23 10:34:51', '2025-05-23 10:34:51', '2025-05-23 10:34:51', 1, 0);
INSERT INTO `wx_user` VALUES (2, 'oQd-S5HSD6NBP6cD0tBIzrRRsNP4', NULL, 'z5MoZOCs8EosWQsmSnCrqQ==', NULL, 'http://qiniu.scor.vip/5f58a291-7731-40e1-ace3-951c3c6e1667.jpg', NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-05 11:31:45', '2025-05-24 12:47:53', '2025-06-05 03:31:59', 1, 0);

SET FOREIGN_KEY_CHECKS = 1;
