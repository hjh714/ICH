/*
 Navicat Premium Data Transfer

 Source Server         : test
 Source Server Type    : MySQL
 Source Server Version : 80044
 Source Host           : localhost:3306
 Source Schema         : ich

 Target Server Type    : MySQL
 Target Server Version : 80044
 File Encoding         : 65001

 Date: 09/11/2025 11:00:55
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for about
-- ----------------------------
DROP TABLE IF EXISTS `about`;
CREATE TABLE `about`  (
  `about_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '关于我们ID',
  `intro` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '介绍' COMMENT '介绍',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '宣传图片',
  `mission` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '我们的使命' COMMENT '我们的使命',
  `vision` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '我们的愿景' COMMENT '我们的愿景',
  `value` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '我们的价值观' COMMENT '我们的价值观',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '联系电话' COMMENT '联系电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '办公地址' COMMENT '办公地址',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '电子邮箱' COMMENT '电子邮箱',
  PRIMARY KEY (`about_id`) USING BTREE,
  UNIQUE INDEX `about_id`(`about_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '关于我们' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of about
-- ----------------------------
INSERT INTO `about` VALUES ('6a1733e9197a46ad91e348ca32cd72bc', '非物质文化遗产是中华民族的宝贵财富，承载着深厚的历史文化内涵。本系统致力于为非遗文化的保护、传承和推广提供数字化平台，通过现代技术手段让传统文化焕发新的生机。 我们汇集了全国各地的非遗项目、传承人、文化活动等丰富资源，为用户提供全面、权威、及时的非遗文化信息，推动非遗文化走进现代生活，让更多人了解、热爱并参与到非遗保护工作中来。', '/profile/upload/2025/11/07/关于我们图片_20251107132243A002.png', '保护和传承中华民族优秀的非物质文化遗产，通过数字化手段让传统文化在新时代焕发新的光彩，培养新一代非遗传承人和爱好者。', '构建全球领先的非遗文化数字化平台，成为连接传统与现代、东方与西方的文化桥梁，让非遗文化走向世界，生生不息', '秉承专业、创新、共享、传承的核心价值观，以科学的态度保护非遗，以创新的方式传播文化，以共享的理念服务社会。', '010-12345678', '北京市东城区文化大厦18层', 'huacai@ich-system.com');

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `banner_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '轮播图ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '标题',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '描述',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '图片',
  `sort` int NOT NULL COMMENT '排序',
  PRIMARY KEY (`banner_id`) USING BTREE,
  UNIQUE INDEX `banner_id`(`banner_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '轮播图' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banner
-- ----------------------------
INSERT INTO `banner` VALUES ('1870c688149f4884b5d973b7fc24c775', '传统节庆文化体验', '沉浸式体验中华传统节日文化', '/profile/upload/2025/11/07/传统节庆文化体验_20251107162743A003.png', 3);
INSERT INTO `banner` VALUES ('83d838b9357741f681bf830686cfb3f1', '中国传统戏曲艺术', '传承千年戏曲文化, 感受国粹魅力', '/profile/upload/2025/11/07/中国传统戏曲艺术_20251107162702A001.png', 1);
INSERT INTO `banner` VALUES ('920d6f12f7e2487e849e2091b3a75370', '民间工艺大师作品展', '匠心独作, 巧夺天工的民间艺术品', '/profile/upload/2025/11/07/民间工艺大师作品展_20251107162712A002.png', 2);

-- ----------------------------
-- Table structure for contact
-- ----------------------------
DROP TABLE IF EXISTS `contact`;
CREATE TABLE `contact`  (
  `contact_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '留言反馈ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '姓名',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '邮箱',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '留言内容',
  `user_id` int NOT NULL COMMENT '留言人用户ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '留言时间',
  PRIMARY KEY (`contact_id`) USING BTREE,
  UNIQUE INDEX `contact_id`(`contact_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '留言反馈' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of contact
-- ----------------------------
INSERT INTO `contact` VALUES ('cfcec0fd0b0f49c18b96f44aa3aca954', '张三', '145632@qq.com', '喜欢非遗', 104, '2025-11-07 15:59:34');

-- ----------------------------
-- Table structure for event
-- ----------------------------
DROP TABLE IF EXISTS `event`;
CREATE TABLE `event`  (
  `event_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '活动预告ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '活动名称',
  `date` date NOT NULL COMMENT '活动日期',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '活动时间',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '活动地点',
  `organizer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '主办单位',
  `contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '联系方式',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '活动详情',
  PRIMARY KEY (`event_id`) USING BTREE,
  UNIQUE INDEX `event_id`(`event_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '活动预告' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of event
-- ----------------------------
INSERT INTO `event` VALUES ('a1b2c3d4e5f678901234567890123456', '传统戏曲展演', '2025-11-02', '19:30-21:30', '上海大剧院', '上海市戏曲家协会', '021-87654321', '<p>传统戏曲展演将呈现京剧、昆曲、越剧等多个剧种的经典选段，邀请知名戏曲表演艺术家登台献艺，为广大戏曲爱好者带来一场视听盛宴。</p>\r\n<h3>演出剧目</h3>\r\n<ul>\r\n    <li>京剧《贵妃醉酒》选段 - 梅派经典，展现大唐风韵</li>\r\n    <li>昆曲《牡丹亭·游园》 - 昆曲代表作，演绎浪漫爱情故事</li>\r\n    <li>越剧《梁祝·十八相送》 - 越剧经典唱段，诠释千古绝唱</li>\r\n    <li>黄梅戏《天仙配·夫妻双双把家还》 - 轻松欢快，广为流传</li>\r\n</ul>\r\n<p>本次展演不仅是艺术欣赏的机会，也是对传统戏曲文化的传承和弘扬，让更多人了解和喜爱中国传统戏曲艺术。</p>');
INSERT INTO `event` VALUES ('b8c9d0e1f2a3b4c5d6e7f8a9b0c1d2e3', '传统中医药文化展', '2025-11-20', '10:00-16:00', '广州中医药大学博物馆', '广东省中医药学会', '020-44556677', '<p>传统中医药文化展将系统展示中医药的发展历程、经典著作、诊疗器具及中药标本，让参观者深入了解中医药文化的博大精深。</p><h3>展览内容</h3><ul><li>历代中医药典籍展示：包括《黄帝内经》、《伤寒杂病论》等珍贵古籍影印本</li><li>传统中医诊疗器具：针灸铜人、脉枕、药碾等历史文物</li><li>中药材标本展区：展出500余种常用中药材实物标本</li><li>中医养生文化体验：学习八段锦、五禽戏等传统养生功法</li></ul><h3>特色活动</h3><p>活动期间每天安排两场中医专家免费健康咨询，还有中药香囊制作体验活动。</p>');
INSERT INTO `event` VALUES ('c2d3e4f5a6b7c8d9e0f1a2b3c4d5e6f7', '古琴艺术传承音乐会', '2025-12-05', '19:00-21:00', '杭州西湖国宾馆', '中国古琴协会', '0571-33445566', '<p>古琴艺术传承音乐会邀请国内顶尖古琴演奏家，演绎经典古琴曲目，展现这一世界级非物质文化遗产的艺术魅力。</p>\r\n<h3>演出曲目</h3>\r\n<ul>\r\n    <li>《流水》 - 古琴经典曲目，展现流水之韵</li>\r\n    <li>《广陵散》 - 古琴十大名曲之一，气势磅礴</li>\r\n    <li>《梅花三弄》 - 以梅花喻人，清雅高洁</li>\r\n    <li>《阳关三叠》 - 离别之曲，情深意长</li>\r\n    <li>《平沙落雁》 - 描绘秋意萧瑟，意境深远</li>\r\n</ul>\r\n<h3>演奏家介绍</h3>\r\n<p>本次音乐会特邀国家级古琴非遗传承人李祥霆先生弟子、著名古琴演奏家王鹏先生领衔演出。</p>');
INSERT INTO `event` VALUES ('c3d4e5f6489da7b6c5d4e3f2a1b8c9d0', '非遗手工体验日', '2025-10-28', '09:00-17:00', '北京市文化中心', '北京市非物质文化遗产保护中心', '010-12345678', '<p>非遗手工体验日是一场面向公众开放的文化体验活动，旨在让更多人近距离感受非物质文化遗产的魅力。本次活动将邀请多位非遗传承人现场展示并指导制作传统手工艺品。</p>\r\n<h3>活动亮点</h3>\r\n<ul>\r\n    <li>景泰蓝制作体验：由景泰蓝技艺传承人亲自指导，参与者可亲手制作小件景泰蓝工艺品</li>\r\n    <li>剪纸艺术教学：学习中国传统剪纸技艺，创作属于自己的剪纸作品</li>\r\n    <li>传统结艺展示：观赏中国结编织过程，了解其历史文化内涵</li>\r\n    <li>泥人张彩塑：观摩天津泥人张传人现场制作，感受彩塑艺术的精妙</li>\r\n</ul>\r\n<p>通过亲身参与和体验，让大家深入了解非遗项目的工艺流程和文化价值，增强对传统文化的认知和热爱。</p>\r\n<h3>参与方式</h3>\r\n<p>本次活动免费参与，但需提前预约。可通过以下方式进行报名：</p>\r\n<ol>\r\n    <li>官方网站在线预约</li>\r\n    <li>电话预约：010-12345678</li>\r\n    <li>现场报名（名额有限）</li>\r\n</ol>');
INSERT INTO `event` VALUES ('d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '传统节日文化体验营', '2025-12-12', '08:30-17:30', '南京民俗博物馆', '江苏省民俗学会', '025-66778899', '<p>传统节日文化体验营面向青少年群体，通过互动体验的方式，让他们了解中国传统节日的文化内涵和习俗。</p>\r\n<h3>体验内容</h3>\r\n<ul>\r\n    <li>春节习俗体验：写春联、剪窗花、包饺子</li>\r\n    <li>端午文化体验：学包粽子、制作香囊、龙舟模型制作</li>\r\n    <li>中秋传统体验：制作月饼、学习祭月礼仪、赏灯谜</li>\r\n    <li>元宵节活动：手工制作元宵、灯笼制作</li>\r\n</ul>\r\n<h3>教学目标</h3>\r\n<p>通过亲手参与传统节日食品和物品的制作，让孩子们在快乐中学习传统文化，增强文化认同感。</p>');
INSERT INTO `event` VALUES ('e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '非遗文化论坛', '2025-11-15', '09:00-17:00', '深圳市会展中心', '中国非物质文化遗产保护协会', '0755-11223344', '<p>非遗文化论坛汇聚国内外非遗保护领域的专家学者、传承人及相关从业人员，共同探讨非遗保护传承的新理念、新方法和新路径。</p>\r\n<h3>论坛主题</h3>\r\n<p>\"新时代非物质文化遗产保护传承的创新实践\"</p>\r\n<h3>主要议题</h3>\r\n<ul>\r\n    <li>非遗数字化保护与传播</li>\r\n    <li>非遗与文旅融合发展</li>\r\n    <li>非遗传承人培养机制创新</li>\r\n    <li>非遗产业化发展路径</li>\r\n    <li>非遗国际交流合作</li>\r\n</ul>\r\n<p>论坛期间还将举办非遗项目展示、传承人对话等活动，为与会者提供更多交流学习的机会。</p>');
INSERT INTO `event` VALUES ('e8f9a0b1c2d3e4f5a6b7c8d9e0f1a2b3', '传统建筑技艺研讨会', '2025-12-18', '09:00-17:00', '西安建筑科技大学', '中国传统建筑保护协会', '029-88990011', '<p>传统建筑技艺研讨会聚焦中国传统建筑的营造技艺、保护修复及现代应用，邀请古建筑专家、工匠传承人共同探讨。</p>\r\n<h3>研讨主题</h3>\r\n<ul>\r\n    <li>传统木结构建筑营造技艺研究</li>\r\n    <li>古建筑彩画保护与修复技术</li>\r\n    <li>传统民居建筑的地域特色</li>\r\n    <li>现代建筑中的传统元素应用</li>\r\n    <li>传统建筑技艺的数字化传承</li>\r\n</ul>\r\n<h3>实地考察</h3>\r\n<p>会议期间将组织参观西安古城墙、大雁塔等著名古建筑，进行现场教学和交流。</p>');
INSERT INTO `event` VALUES ('f3a4b5c6d7e8f9a0b1c2d3e4f5a6b7c8', '民族服饰文化节', '2025-11-25', '09:30-18:00', '成都国际非遗博览园', '四川省民族文化保护中心', '028-77889900', '<p>民族服饰文化节将集中展示56个民族的特色服饰文化，包括服饰制作工艺展示、民族时装秀、服饰文化讲座等丰富多彩的活动。</p>\r\n<h3>活动亮点</h3>\r\n<ul>\r\n    <li>民族服饰动态展示：专业模特展示各民族传统服饰与现代创新设计</li>\r\n    <li>传统纺织技艺体验：体验苗族蜡染、壮族织锦等传统工艺</li>\r\n    <li>民族银饰制作观摩：观看银匠现场制作精美银饰</li>\r\n    <li>服饰文化学术研讨：邀请民族学、服饰学专家开展专题讲座</li>\r\n</ul>\r\n<p>本次活动旨在促进民族文化交流，推动传统服饰技艺的传承与发展。</p>');

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (18, 'banner', '轮播图', NULL, NULL, 'Banner', 'crud', 'element-plus', 'com.fast.ich', 'ich', 'banner', '轮播图', 'fast', '0', '/', '{}', 'admin', '2025-11-07 16:21:13', '', '2025-11-07 16:21:47', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 131 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (127, 18, 'banner_id', '轮播图ID', 'varchar(255)', 'String', 'bannerId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2025-11-07 16:21:13', '', '2025-11-07 16:21:47');
INSERT INTO `gen_table_column` VALUES (128, 18, 'title', '标题', 'varchar(100)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2025-11-07 16:21:13', '', '2025-11-07 16:21:47');
INSERT INTO `gen_table_column` VALUES (129, 18, 'description', '描述', 'varchar(255)', 'String', 'description', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 3, 'admin', '2025-11-07 16:21:13', '', '2025-11-07 16:21:47');
INSERT INTO `gen_table_column` VALUES (130, 18, 'image', '图片', 'varchar(255)', 'String', 'image', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'imageUpload', '', 4, 'admin', '2025-11-07 16:21:13', '', '2025-11-07 16:21:47');
INSERT INTO `gen_table_column` VALUES (131, 18, 'sort', '排序', 'int', 'Long', 'sort', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 5, 'admin', '2025-11-07 16:21:13', '', '2025-11-07 16:21:47');

-- ----------------------------
-- Table structure for heritage
-- ----------------------------
DROP TABLE IF EXISTS `heritage`;
CREATE TABLE `heritage`  (
  `heritage_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '非遗项目ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '项目名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '项目简介',
  `detail_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '详细介绍',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '图片',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '所在地',
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '类别',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '传承状态',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`heritage_id`) USING BTREE,
  UNIQUE INDEX `heritage_id`(`heritage_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '非遗项目' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of heritage
-- ----------------------------
INSERT INTO `heritage` VALUES ('a1b2c3d4e5f6489da7b6c5d4e3f2a1b8', '京剧脸谱', '京剧脸谱是具有民族特色的一种独特的化妆艺术，通过不同的颜色和图案表现人物的性格和品质，是京剧艺术的重要组成部分。', '<p>京剧脸谱是具有民族特色的一种独特的化妆艺术，通过不同的颜色和图案表现人物的性格和品质，是京剧艺术的重要组成部分。</p>\n<p>京剧脸谱起源于南北朝时期的面具，发展于唐代的歌舞戏，成熟于宋代的滑稽戏，并在明代随着京剧的兴起而逐渐完善。它不仅是舞台表演的重要元素，更是中国传统戏曲文化的象征之一。</p>\n<p>京剧脸谱的色彩丰富，每种颜色都有特定的象征意义。红色代表忠勇正义，如关羽；黑色代表正直刚毅，如张飞；白色多用于阴险奸诈的角色，如曹操；蓝色表现刚强粗犷，如窦尔敦；黄色象征勇猛骠悍，如宇文成都等。</p>', '/profile/upload/2025/11/03/京剧脸谱_20251103153033A003.jpg', '北京', '传统戏剧', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('a8b9c0d1e2f34a5bc6d7e8f9a0b1c2d3', '春节', '春节是中国最重要的传统节日，有贴春联、放鞭炮、吃年夜饭、拜年等习俗，象征着团圆和新的开始。', '<p>春节是中国最重要的传统节日，有贴春联、放鞭炮、吃年夜饭、拜年等习俗，象征着团圆和新的开始。</p><p>春节起源于上古时代的岁首祈年祭祀，是中华民族最隆重的传统佳节。春节由上古时代岁首祈年祭祀演变而来，蕴含着深邃的文化内涵，在传承发展中承载了丰厚的历史文化底蕴。</p><p>春节期间的活动丰富多彩，主要包括扫尘、贴窗花、贴福字、守岁、拜年、舞龙舞狮等。这些习俗不仅增添了节日的喜庆气氛，也体现了中华民族传统文化的精神内涵。</p>', '/profile/upload/2025/11/03/春节_20251103153128A004.png', '全国', '民俗活动', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('b3c4d5e6f7a84958c7d6e5f4a3b2c1d0', '太极拳', '太极拳是中国传统武术的一种，结合了中医经络学与道家阴阳学说，集颐养性情、强身健体、技击对抗于一体。', '<p>太极拳是中国传统武术的一种，结合了中医经络学与道家阴阳学说，集颐养性情、强身健体、技击对抗于一体。</p><p>太极拳起源于明末清初，由河南省温县陈家沟的陈王廷所创。经过数百年的发展演变，逐渐形成了陈式、杨式、武式、吴式、孙式等多种流派，各具特色但基本原理相通。</p><p>太极拳的动作柔和缓慢、连贯均匀，强调意、气、形的统一。练习时要求心静体松、呼吸自然、以意导动，不仅能强身健体，还能修身养性，深受世界各地人们的喜爱。</p>', '/profile/upload/2025/11/03/太极拳_20251103153135A005.png', '河南焦作', '传统体育', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '中秋节', '中秋节是中国传统节日，以月圆象征人团圆，有赏月、吃月饼、提灯笼等习俗，寄托思念故乡和亲人之情。', '<p>中秋节是中国传统节日，以月圆象征人团圆，有赏月、吃月饼、提灯笼等习俗，寄托思念故乡和亲人之情。</p><p>中秋节起源于古代对月亮的崇拜，早在《周礼》一书中就有\"中秋\"一词的记载。唐朝初年，中秋节成为固定节日，盛行于宋朝，至明清时已成为与春节齐名的中国传统节日之一。</p><p>中秋节以月之圆兆人之团圆，寄托着人们思念故乡、思念亲人之情，祈盼丰收、幸福，成为丰富多彩、弥足珍贵的文化遗产。2006年5月20日，中秋节经国务院批准列入第一批国家级非物质文化遗产名录。</p>', '/profile/upload/2025/11/03/中秋节_20251103153218A006.png', '全国', '民俗活动', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('c2d3e4f5a6b74c8da9b8c7d6e5f4a3b2', '景泰蓝工艺', '景泰蓝又称\"铜胎掐丝珐琅\"，是一种在铜质胎型上用扁铜丝掐出各种图案，再填上珐琅釉料烧制而成的工艺品。', '<p>景泰蓝又称\"铜胎掐丝珐琅\"，是一种在铜质胎型上用扁铜丝掐出各种图案，再填上珐琅釉料烧制而成的工艺品。</p><p>景泰蓝工艺约在元代后期传入中国，在明代景泰年间达到较高水平，且以蓝色为主，故得名\"景泰蓝\"。清代康熙、雍正、乾隆三朝是景泰蓝工艺发展的又一个高峰期。</p><p>景泰蓝的制作工艺极其复杂，主要包括制胎、掐丝、点蓝、烧蓝、磨光、镀金等六大工序。每一道工序都需要熟练的技术和丰富的经验，一件精美的景泰蓝作品往往需要数月甚至数年的时间才能完成。</p>', '/profile/upload/2025/11/03/景泰蓝工艺_20251103153228A008.png', '北京', '传统技艺', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('c6d7e8f9a0b14c2de3f4a5b6c7d8e9f0', '古琴艺术', '古琴是世界上最古老的弹拨乐器之一，有三千多年历史，其音色深沉悠远，意境深远，被誉为\"君子之器\"。', '<p>古琴是世界上最古老的弹拨乐器之一，有三千多年历史，其音色深沉悠远，意境深远，被誉为\"君子之器\"。</p><p>古琴在中国古代文化中占有重要地位，位列\"琴棋书画\"四艺之首。孔子、司马相如、蔡邕、嵇康等历代文人都精通古琴，留下了大量关于古琴的诗篇和故事。</p><p>古琴的演奏技法丰富多样，包括散音、按音、泛音等基本音色，以及吟、猱、绰、注等装饰技法。古琴曲目众多，著名的有《高山流水》、《广陵散》、《平沙落雁》、《梅花三弄》等，每一首都有着深刻的文化内涵和艺术价值。</p>', '/profile/upload/2025/11/03/古琴艺术_20251103153235A009.png', '全国', '传统音乐', '濒危', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('c8d426c922e44a3983d1657fce275dd4', '苏绣技艺', '苏绣是中国四大名绣之一，以其精细雅洁而著称，具有图案秀丽、构思巧妙、绣工细致、针法活泼、色彩清雅的独特风格。', '<p>苏绣是苏州地区刺绣产品的总称，为江苏省苏州市民间传统美术。苏绣起源于苏州，是四大名绣之一，是国家级非物质文化遗产之一。</p><p>苏绣的历史悠久，据记载，苏州刺绣在三国时期就有了，至隋唐时期已发展到相当高的水平。宋朝时，苏州刺绣达到了很高的水准，出现了宫廷绣和民间绣两种不同风格的作品。明清时期，苏绣进一步发展，形成了独特的艺术风格。</p><p>苏绣的特点是：构思巧妙，结构严谨，绣工细致，色彩典雅，针法多样，形象逼真。常用的针法有齐针、抡针、套针、施针、乱针、滚针、切针等四十多种，其中乱针绣是近代刺绣艺术家杨守玉女士在20世纪30年代创造的一种新针法，是对传统刺绣工艺的重大突破和发展。</p>', '/profile/upload/2025/11/03/苏绣技艺_20251103153242A010.png', '江苏苏州', '传统技艺', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('d1e2f3a4b5c64d7ea8b9c0d1e2f3a4b5', '蜀锦织造', '蜀锦是成都地区特有的传统丝织工艺，有两千多年历史，以色彩明艳、织纹精细、花型饱满著称，被誉为\"天下母锦\"。', '<p>蜀锦是成都地区特有的传统丝织工艺，有两千多年历史，以色彩明艳、织纹精细、花型饱满著称，被誉为\"天下母锦\"。</p><p>蜀锦起源于战国时期，兴盛于汉唐，历史上曾通过丝绸之路远销中亚、欧洲等地，对中国乃至世界的纺织业产生了深远影响。蜀锦织造技艺复杂，需要经过纹样设计、点意匠、挑花结本、装机、织造等多道工序。</p><p>蜀锦的图案丰富多彩，常见的有龙凤纹、花鸟纹、几何纹等，具有浓郁的地方特色和民族风格。现代蜀锦在传承传统工艺的基础上，也在不断创新和发展，既保留了传统的艺术价值，又适应了现代生活的需要。</p>', '/profile/upload/2025/11/03/蜀锦织造_20251103153248A011.png', '四川成都', '传统技艺', '一般', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('d4c3b2a1e6f748c9b8a7d6e5f4c3b2a1', '端午节', '端午节是中国首个入选世界非遗的节日，主要习俗包括赛龙舟、吃粽子、挂艾草等，纪念古代爱国诗人屈原。', '<p>端午节是中国首个入选世界非遗的节日，主要习俗包括赛龙舟、吃粽子、挂艾草等，纪念古代爱国诗人屈原。</p><p>端午节起源于中国古代，最初是夏季驱离瘟神和祭龙的节日，后来与纪念屈原等历史人物相结合。公元前278年，楚国大夫屈原在五月初五投汨罗江自尽，后人为了纪念他，将这一天定为端午节。</p><p>端午节的传统习俗丰富多彩，除了吃粽子、赛龙舟外，还有挂菖蒲、蒿草、艾叶，薰苍术、白芷，喝雄黄酒等。这些习俗既有驱邪避瘟的意义，也有祈求健康平安的寓意。</p>', '/profile/upload/2025/11/03/端午节_20251103153256A012.png', '全国', '民俗活动', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('d5e6f7a8b9c04d1ef2a3b4c5d6e7f8a9', '南音', '南音是中国现存最古老的乐种之一，起源于唐代，有\"中国音乐史上的活化石\"之称，曲调优美，节奏徐缓。', '<p>南音是中国现存最古老的乐种之一，起源于唐代，有\"中国音乐史上的活化石\"之称，曲调优美，节奏徐缓。</p><p>南音又称\"弦管\"、\"泉州南音\"等，主要流传于闽南地区以及台湾、东南亚各国的闽南华侨聚居地。它保留了古代宫廷音乐的特色，被誉为研究中国古代音乐文化的\"活化石\"。</p><p>南音的演奏形式主要有\"指\"、\"谱\"、\"曲\"三大类，使用的乐器包括琵琶、洞箫、二弦、三弦等。其唱腔柔曼婉转，典雅清丽，具有很强的艺术感染力。2009年，南音被联合国教科文组织列入\"人类非物质文化遗产代表作名录\"。</p>', '/profile/upload/2025/11/03/南音_20251103153301A013.png', '福建泉州', '传统音乐', '濒危', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('e0f1a2b3c4d54e6fa7b8c9d0e1f2a3b4', '昆曲', '昆曲是中国最古老的剧种之一，有\"百戏之祖\"之称，以其婉转悠扬的唱腔和细腻优雅的表演风格闻名于世。', '<p>昆曲是中国最古老的剧种之一，有\"百戏之祖\"之称，以其婉转悠扬的唱腔和细腻优雅的表演风格闻名于世。</p><p>昆曲起源于元末明初的江苏昆山一带，由顾坚等人初创，后经魏良辅等人的改革和创新，在明代嘉靖、隆庆年间达到成熟。汤显祖的\"临川四梦\"（《紫钗记》、《牡丹亭》、《南柯记》、《邯郸记》）将昆曲推向了艺术高峰。</p><p>昆曲的艺术特色在于其唱腔华丽婉转，念白儒雅，表演细腻，舞蹈飘逸。其剧本文字典雅，格律严谨，体现了深厚的文化底蕴。2001年，昆曲被联合国教科文组织列为\"人类口述和非物质遗产代表作\"。</p>', '/profile/upload/2025/11/03/昆曲_20251103153310A014.png', '江苏昆山', '传统戏剧', '濒危', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('e4f5a6b7c8d94e0fa1b2c3d4e5f6a7b8', '少林功夫', '少林功夫起源于河南嵩山少林寺，是佛教文化和武术文化相结合的产物，以刚健有力、朴实无华著称。', '<p>少林功夫起源于河南嵩山少林寺，是佛教文化和武术文化相结合的产物，以刚健有力、朴实无华著称。</p><p>少林功夫的历史可以追溯到北魏时期，相传由印度高僧菩提达摩在少林寺面壁九年创立。经过一千多年的发展，少林功夫形成了包括拳术、器械、气功、禅宗等多个方面的完整体系。</p><p>少林功夫的特点是刚健有力、朴实无华、以攻为守、以静制动。其套路繁多，内容丰富，既有实战性强的拳术，也有注重内功修炼的气功。少林功夫不仅是一种武术技艺，更是一种文化现象，体现了中国传统文化中\"禅武合一\"的精神追求。</p>', '/profile/upload/2025/11/03/少林功夫_20251103153318A015.png', '河南登封', '传统体育', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('e5f6a7b8c9d440e1f2a3b4c5d6e7f8a9', '蒙古长调', '蒙古长调是一种独特的歌唱艺术，旋律悠长舒缓、意境开阔，是蒙古族人民在长期游牧生活中创造的音乐形式。', '<p>蒙古长调是一种独特的歌唱艺术，旋律悠长舒缓、意境开阔，是蒙古族人民在长期游牧生活中创造的音乐形式。</p><p>蒙古长调有着上千年的历史，是蒙古族人民在游牧生活中产生和发展起来的歌唱艺术。它与草原生活紧密相连，反映了蒙古族人民对自然、生活和人生的理解和感悟。</p><p>长调的特点是字少腔长、气息绵长，旋律悠扬跌宕，富有装饰性的颤音和华彩性的拖腔。演唱时通常采用真假声结合的方法，展现出草原辽阔壮美的自然风光和蒙古族人民豪放豁达的性格。</p>', '/profile/upload/2025/11/03/蒙古长调_20251103153327A016.png', '内蒙古', '传统音乐', '一般', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('f3a4b5c6d7e84f9a0b1c2d3e4f5a6b7c8', '咏春拳', '咏春拳是南拳的一个分支，讲究中线理论，以快打慢，以巧胜力，动作简洁实用，是岭南地区的重要武术。', '<p>咏春拳是南拳的一个分支，讲究中线理论，以快打慢，以巧胜力，动作简洁实用，是岭南地区的重要武术。</p><p>咏春拳起源于明末清初，相传由福建福清的严咏春所创，后经梁赞、陈华顺、叶问等人的发展和完善，逐渐形成了完整的体系。20世纪中叶，叶问将咏春拳传至香港，并由其弟子李小龙发扬光大，使其闻名世界。</p><p>咏春拳的核心理论包括中线理论、黐手训练、寸劲发力等。其技术特点是以静制动、以柔克刚、以快打慢，强调实用性而非表演性。咏春拳套路相对简单，主要包括小念头、寻桥、标指三个基础套路，以及木人桩等训练方法。</p>', '/profile/upload/2025/11/03/咏春拳_20251103153332A017.png', '广东佛山', '传统体育', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('f9e8d7c6b5a44321a0b1c2d3e4f5a6b7', '黄梅戏', '黄梅戏起源于湖北黄梅，发展壮大于安徽安庆，唱腔淳朴流畅，表演质朴细致，素有\"中国乡村音乐剧\"之称。', '<p>黄梅戏起源于湖北黄梅，发展壮大于安徽安庆，唱腔淳朴流畅，表演质朴细致，素有\"中国乡村音乐剧\"之称。</p><p>黄梅戏最初是由湖北、安徽、江西三省交界地区的采茶调、黄梅调等民间小调发展而来，约在清朝中期形成。20世纪50年代，黄梅戏因《天仙配》等优秀剧目的传播而享誉全国。</p><p>黄梅戏的唱腔分为花腔和平词两大类，花腔多用于抒发欢快喜悦的情感，平词则适用于叙述和抒情。其表演风格朴实自然，生活气息浓厚，既有戏曲的程式美，又有民间艺术的乡土味。</p>', '/profile/upload/2025/11/03/黄梅戏_20251103153343A018.png', '安徽安庆', '传统戏剧', '良好', '2025-11-03 15:28:24');
INSERT INTO `heritage` VALUES ('f9e8d7c6b5a44321b0a9f8e7d6c5b4a3', '景德镇陶瓷', '景德镇瓷器以\"白如玉、明如镜、薄如纸、声如磬\"的独特风格闻名于世，是中国瓷器的代表，有\"瓷都\"之称。', '<p>景德镇瓷器以\"白如玉、明如镜、薄如纸、声如磬\"的独特风格闻名于世，是中国瓷器的代表，有\"瓷都\"之称。</p><p>景德镇制瓷历史悠久，可以追溯到汉代，但真正的发展始于唐代，兴盛于宋代，元明清三代达到鼎盛。特别是元代设立的\"浮梁瓷局\"和明代的御窑厂制度，使景德镇成为全国的制瓷中心。</p><p>景德镇瓷器种类繁多，主要有青花瓷、粉彩瓷、玲珑瓷、颜色釉瓷等四大名瓷。制作工艺复杂精细，包括拉坯、利坯、画坯、施釉、烧窑等多个环节，每一道工序都需要精湛的技艺。</p>', '/profile/upload/2025/11/03/景德镇陶瓷_20251103153348A019.png', '江西景德镇', '传统技艺', '良好', '2025-11-03 15:28:24');

-- ----------------------------
-- Table structure for master
-- ----------------------------
DROP TABLE IF EXISTS `master`;
CREATE TABLE `master`  (
  `master_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '传承人ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '姓名',
  `skills` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '技艺专长',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '位置',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '照片',
  PRIMARY KEY (`master_id`) USING BTREE,
  UNIQUE INDEX `master_id`(`master_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '传承人' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of master
-- ----------------------------
INSERT INTO `master` VALUES ('a24b3cd5e6f7a8b9c0d1e2f3a4b5c6d7', '赵小丽', '傣族孔雀舞传承人，国家一级演员', '云南省西双版纳州', '/profile/upload/2025/11/06/1_20251106165043A001.png');
INSERT INTO `master` VALUES ('a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3', '林素珍', '畲族小说歌传承人', '福建省宁德市', '/profile/upload/2025/11/06/2_20251106165047A002.png');
INSERT INTO `master` VALUES ('b3cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f', '孙志强', '春节习俗研究专家，民俗文化学者', '陕西省西安市', '/profile/upload/2025/11/06/3_20251106165052A003.png');
INSERT INTO `master` VALUES ('b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '张明华', '苏绣大师，从事刺绣艺术40余年', '江苏省苏州市', '/profile/upload/2025/11/06/4_20251106165056A004.png');
INSERT INTO `master` VALUES ('c8d9e0f1a24b3cd5e6f7a8b9c0d1e2f3', '李秀英', '景泰蓝工艺传承人，国家级工艺美术师', '北京市', '/profile/upload/2025/11/06/5_20251106165101A005.png');
INSERT INTO `master` VALUES ('cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a', '周晓燕', '苏州评弹表演艺术家', '江苏省苏州市', '/profile/upload/2025/11/06/6_20251106165105A006.png');
INSERT INTO `master` VALUES ('d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '吴建民', '太极拳传承人，武术七段', '河南省焦作市', '/profile/upload/2025/11/06/7_20251106165110A007.png');
INSERT INTO `master` VALUES ('d9e0f1a24b3cd5e6f7a8b9c0d1e2f3a4', '王建国', '京剧表演艺术家，梅派传人', '北京市', '/profile/upload/2025/11/06/8_20251106165115A008.png');
INSERT INTO `master` VALUES ('e0f1a24b3cd5e6f7a8b9c0d1e2f3a4b5', '陈美玲', '苗族古歌传承人，民族文化研究专家', '贵州省黔东南州', '/profile/upload/2025/11/06/9_20251106165120A009.png');
INSERT INTO `master` VALUES ('e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '郑美丽', '宜兴紫砂壶制作大师', '江苏省无锡市', '/profile/upload/2025/11/06/10_20251106165124A010.png');
INSERT INTO `master` VALUES ('f1a24b3cd5e6f7a8b9c0d1e2f3a4b5c6', '刘阿华', '古琴演奏家，非物质文化遗产传承人', '四川省成都市', '/profile/upload/2025/11/06/11_20251106165129A011.png');
INSERT INTO `master` VALUES ('f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2', '黄志远', '川剧变脸大师', '四川省成都市', '/profile/upload/2025/11/06/12_20251106165134A012.png');

-- ----------------------------
-- Table structure for master_contribution
-- ----------------------------
DROP TABLE IF EXISTS `master_contribution`;
CREATE TABLE `master_contribution`  (
  `contribution_id` int NOT NULL AUTO_INCREMENT COMMENT '传承贡献ID',
  `master_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '传承人ID',
  `content` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '贡献内容',
  PRIMARY KEY (`contribution_id`) USING BTREE,
  UNIQUE INDEX `contribution_id`(`contribution_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '传承贡献' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of master_contribution
-- ----------------------------
INSERT INTO `master_contribution` VALUES (1, 'b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '国家级非物质文化遗产项目代表性传承人');
INSERT INTO `master_contribution` VALUES (2, 'b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '中国工艺美术大师');
INSERT INTO `master_contribution` VALUES (3, 'b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '苏州刺绣协会副会长');
INSERT INTO `master_contribution` VALUES (4, 'b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '建立了苏绣技艺教学体系');
INSERT INTO `master_contribution` VALUES (5, 'b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '发表了多篇苏绣技艺研究论文');
INSERT INTO `master_contribution` VALUES (6, 'b7c8d9e0f1a24b3cd5e6f7a8b9c0d1e2', '多次参与国际文化交流活动，推广苏绣文化');
INSERT INTO `master_contribution` VALUES (7, 'c8d9e0f1a24b3cd5e6f7a8b9c0d1e2f3', '国家级非物质文化遗产景泰蓝技艺代表性传承人');
INSERT INTO `master_contribution` VALUES (8, 'c8d9e0f1a24b3cd5e6f7a8b9c0d1e2f3', '中国工艺美术大师');
INSERT INTO `master_contribution` VALUES (9, 'c8d9e0f1a24b3cd5e6f7a8b9c0d1e2f3', '北京工艺美术协会理事');
INSERT INTO `master_contribution` VALUES (10, 'c8d9e0f1a24b3cd5e6f7a8b9c0d1e2f3', '创新景泰蓝工艺技法，获得多项专利');
INSERT INTO `master_contribution` VALUES (11, 'c8d9e0f1a24b3cd5e6f7a8b9c0d1e2f3', '培养了近百名景泰蓝技艺传承人');
INSERT INTO `master_contribution` VALUES (12, 'c8d9e0f1a24b3cd5e6f7a8b9c0d1e2f3', '作品被国家博物馆永久收藏');
INSERT INTO `master_contribution` VALUES (13, 'd9e0f1a24b3cd5e6f7a8b9c0d1e2f3a4', '国家级京剧非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (14, 'd9e0f1a24b3cd5e6f7a8b9c0d1e2f3a4', '中国戏剧梅花奖获得者');
INSERT INTO `master_contribution` VALUES (15, 'd9e0f1a24b3cd5e6f7a8b9c0d1e2f3a4', '北京京剧院艺术总监');
INSERT INTO `master_contribution` VALUES (16, 'd9e0f1a24b3cd5e6f7a8b9c0d1e2f3a4', '整理并传承梅派经典剧目20余部');
INSERT INTO `master_contribution` VALUES (17, 'd9e0f1a24b3cd5e6f7a8b9c0d1e2f3a4', '创办京剧艺术传承班，培养青年演员');
INSERT INTO `master_contribution` VALUES (18, 'd9e0f1a24b3cd5e6f7a8b9c0d1e2f3a4', '多次代表中国参加国际艺术节演出');
INSERT INTO `master_contribution` VALUES (19, 'e0f1a24b3cd5e6f7a8b9c0d1e2f3a4b5', '苗族古歌国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (20, 'e0f1a24b3cd5e6f7a8b9c0d1e2f3a4b5', '贵州省民族文化研究专家');
INSERT INTO `master_contribution` VALUES (21, 'e0f1a24b3cd5e6f7a8b9c0d1e2f3a4b5', '整理记录苗族古歌300余首');
INSERT INTO `master_contribution` VALUES (22, 'e0f1a24b3cd5e6f7a8b9c0d1e2f3a4b5', '建立苗族文化传承基地');
INSERT INTO `master_contribution` VALUES (23, 'e0f1a24b3cd5e6f7a8b9c0d1e2f3a4b5', '出版《苗族古歌全集》等专著');
INSERT INTO `master_contribution` VALUES (24, 'e0f1a24b3cd5e6f7a8b9c0d1e2f3a4b5', '推动苗族文化进校园活动');
INSERT INTO `master_contribution` VALUES (25, 'f1a24b3cd5e6f7a8b9c0d1e2f3a4b5c6', '古琴艺术国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (26, 'f1a24b3cd5e6f7a8b9c0d1e2f3a4b5c6', '中国民族管弦乐学会古琴专业委员会副会长');
INSERT INTO `master_contribution` VALUES (27, 'f1a24b3cd5e6f7a8b9c0d1e2f3a4b5c6', '修复并复制唐代古琴\"九霄环佩\"');
INSERT INTO `master_contribution` VALUES (28, 'f1a24b3cd5e6f7a8b9c0d1e2f3a4b5c6', '创办蜀派古琴传承中心');
INSERT INTO `master_contribution` VALUES (29, 'f1a24b3cd5e6f7a8b9c0d1e2f3a4b5c6', '录制出版古琴专辑10余张');
INSERT INTO `master_contribution` VALUES (30, 'f1a24b3cd5e6f7a8b9c0d1e2f3a4b5c6', '在国际音乐院校讲授中国古琴艺术');
INSERT INTO `master_contribution` VALUES (31, 'a24b3cd5e6f7a8b9c0d1e2f3a4b5c6d7', '傣族孔雀舞国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (32, 'a24b3cd5e6f7a8b9c0d1e2f3a4b5c6d7', '国家一级演员');
INSERT INTO `master_contribution` VALUES (33, 'a24b3cd5e6f7a8b9c0d1e2f3a4b5c6d7', '云南省舞蹈家协会副主席');
INSERT INTO `master_contribution` VALUES (34, 'a24b3cd5e6f7a8b9c0d1e2f3a4b5c6d7', '创新孔雀舞表演形式，丰富舞蹈语汇');
INSERT INTO `master_contribution` VALUES (35, 'a24b3cd5e6f7a8b9c0d1e2f3a4b5c6d7', '建立傣族舞蹈传承基地');
INSERT INTO `master_contribution` VALUES (37, 'b3cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f', '春节习俗国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (38, 'b3cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f', '中国民俗学会理事');
INSERT INTO `master_contribution` VALUES (39, 'b3cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f', '陕西省非物质文化遗产保护专家');
INSERT INTO `master_contribution` VALUES (40, 'b3cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f', '出版《中国传统节日文化研究》系列专著');
INSERT INTO `master_contribution` VALUES (41, 'b3cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f', '建立民俗文化数字博物馆');
INSERT INTO `master_contribution` VALUES (42, 'b3cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f', '主持多项国家级民俗文化研究课题');
INSERT INTO `master_contribution` VALUES (43, 'cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a', '苏州评弹国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (44, 'cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a', '国家一级演员');
INSERT INTO `master_contribution` VALUES (45, 'cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a', '江苏省曲艺家协会副主席');
INSERT INTO `master_contribution` VALUES (46, 'cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a', '整理修复传统评弹曲目50余部');
INSERT INTO `master_contribution` VALUES (47, 'cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a', '创办评弹艺术学校');
INSERT INTO `master_contribution` VALUES (48, 'cd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a', '创新评弹表演形式，吸引年轻观众');
INSERT INTO `master_contribution` VALUES (49, 'd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '太极拳国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (50, 'd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '中国武术八段');
INSERT INTO `master_contribution` VALUES (51, 'd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '河南省太极拳协会主席');
INSERT INTO `master_contribution` VALUES (52, 'd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '创立太极拳国际推广体系');
INSERT INTO `master_contribution` VALUES (53, 'd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '在30多个国家教授太极拳');
INSERT INTO `master_contribution` VALUES (54, 'd5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0', '出版太极拳教材和影像资料');
INSERT INTO `master_contribution` VALUES (55, 'e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '宜兴紫砂壶制作技艺国家级传承人');
INSERT INTO `master_contribution` VALUES (56, 'e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '中国陶瓷艺术大师');
INSERT INTO `master_contribution` VALUES (57, 'e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '江苏省工艺美术行业协会副会长');
INSERT INTO `master_contribution` VALUES (58, 'e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '创新紫砂壶造型和烧制工艺');
INSERT INTO `master_contribution` VALUES (59, 'e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '作品被故宫博物院等机构收藏');
INSERT INTO `master_contribution` VALUES (60, 'e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1', '建立紫砂壶技艺传承工作室');
INSERT INTO `master_contribution` VALUES (61, 'f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2', '川剧变脸国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (62, 'f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2', '国家一级演员');
INSERT INTO `master_contribution` VALUES (63, 'f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2', '四川省戏剧家协会理事');
INSERT INTO `master_contribution` VALUES (64, 'f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2', '创新变脸技巧和表演形式');
INSERT INTO `master_contribution` VALUES (65, 'f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2', '培养川剧变脸传承人近百名');
INSERT INTO `master_contribution` VALUES (66, 'f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2', '参与国际文化交流，推广川剧艺术');
INSERT INTO `master_contribution` VALUES (67, 'a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3', '畲族小说歌国家级非物质文化遗产传承人');
INSERT INTO `master_contribution` VALUES (68, 'a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3', '福建省民间文艺家协会副主席');
INSERT INTO `master_contribution` VALUES (69, 'a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3', '整理记录畲族小说歌200余首');
INSERT INTO `master_contribution` VALUES (70, 'a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3', '建立畲族文化生态保护村');
INSERT INTO `master_contribution` VALUES (71, 'a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3', '出版《畲族小说歌集》');
INSERT INTO `master_contribution` VALUES (72, 'a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3', '推动畲族文化进入中小学课堂');

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `news_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '新闻资讯ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '标题',
  `summary` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '摘要',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '内容',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '封面',
  `author` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '发布单位',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '类型',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  `is_focus` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否焦点',
  PRIMARY KEY (`news_id`) USING BTREE,
  UNIQUE INDEX `news_id`(`news_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '新闻资讯' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES ('489da7b6c5d4e3f2a1b8c9d0e1f2a3b4', '新一批国家级非遗项目名录公布', '国务院公布了第七批国家级非物质文化遗产代表性项目名录，共包含185个项目。', '<p>国务院近日公布了第七批国家级非物质文化遗产代表性项目名录，共包含185个项目，涉及民间文学、传统音乐、传统舞蹈、传统戏剧、曲艺、传统体育游艺与杂技、传统美术、传统技艺、传统医药、民俗等十个类别。</p>\r\n<p>这批新入选的项目具有鲜明的特色和重要的文化价值。在传统技艺类别中，包括了一些具有地方特色的手工技艺，如某地的传统纺织技艺、某民族的传统金属加工技艺等；在传统医药类别，纳入了一些具有独特疗效的民族医药知识和实践；在民俗类别，增加了一些具有重要文化意义的传统节庆和礼仪。</p>\r\n<p>名录的公布经过了严格的评审程序。各地共推荐了500多个项目，经过专家评审、实地考察、社会公示等多个环节，最终确定了185个项目入选。这些项目不仅具有突出的历史、文学、艺术、科学价值，而且在一定群体中世代相传，具有鲜明的民族或地域特色。</p>\r\n<p>文化部相关负责人表示，新一批名录的公布进一步完善了我国非遗保护体系，为相关项目的保护传承提供了制度保障。下一步，将制定针对性的保护计划，加强对新入选项目的保护和支持力度。</p>\r\n<p>截至目前，我国国家级非物质文化遗产代表性项目总数已达到近1600项，基本建立了覆盖全国、涵盖各主要非遗类别的保护体系，为传承中华优秀传统文化、维护文化多样性作出了重要贡献。</p>', '/profile/upload/2025/11/04/新一批国家级非遗项目名录公布_20251104113948A002.png', '文化部', '传承保护', '2025-10-08 15:00:00', 0);
INSERT INTO `news` VALUES ('a1b2c3d4e5f6489da7b6c5d4e3f2a1b8', '国家级非遗代表性传承人记录工作取得重要进展', '截至目前，已完成对80%国家级非遗代表性传承人的记录工作，建立了完整的数字化档案库，为非遗保护传承提供了重要支撑。', '<p>近年来，文化和旅游部高度重视非物质文化遗产保护传承工作，持续推进国家级非遗代表性传承人记录工作。截至目前，已完成对80%国家级非遗代表性传承人的记录工作，建立了完整的数字化档案库，为非遗保护传承提供了重要支撑。</p><p>这些记录工作不仅包括传承人的口述历史、技艺流程，还涵盖了相关的文化背景、传承谱系等内容，全面展现了传承人的技艺特点和文化内涵。通过高清影像记录、音频采集、文字整理等多种形式，对传承人的技艺精髓进行了全方位、多角度的记录和保存。</p><p>数字化档案库的建立，为后续的研究、传播和教育工作奠定了坚实基础，也为年轻一代学习和传承非遗技艺提供了宝贵资源。该档案库采用先进的数据存储和管理技术，确保资料的长期保存和安全使用，同时建立了便捷的检索系统，方便研究人员和公众查询使用。</p><p>在记录工作中，特别注重对濒危项目和年迈传承人的优先保护，通过抢救性记录，成功保存了一批珍贵的非遗技艺。许多传承人表示，这种系统的记录方式不仅是对他们个人技艺的肯定，更是对中华优秀传统文化的有力传承。</p><p>下一步，相关部门将继续推进剩余传承人的记录工作，并加强对已记录资料的整理、研究和利用，推动非遗保护传承工作再上新台阶。同时，还将开展数字化成果的推广应用，让更多人了解和认识非物质文化遗产的价值和魅力。</p>', '/profile/upload/2025/11/04/国家级非遗代表性传承人记录工作取得重要进展_20251104113959A003.png', '文化部', '传承保护', '2025-10-22 10:00:00', 0);
INSERT INTO `news` VALUES ('b2c3d4e5f6489da7b6c5d4e3f2a1b8c9', '传统工艺走进现代生活系列活动在沪举办', '通过非遗与现代设计的结合，让传统工艺更好地融入现代生活，展现非遗的时代价值和魅力。', '<p>近日，传统工艺走进现代生活系列活动在上海成功举办。本次活动以\"传统工艺与现代设计融合发展\"为主题，邀请了多位非遗传承人和设计师参与，展示了传统工艺与现代生活的完美融合。</p><p>活动现场，苏绣、景德镇陶瓷、宜兴紫砂、木版年画、剪纸等传统工艺项目与现代家居、时尚服饰、文创产品等相结合，创造出一系列既保留传统韵味又符合现代审美的产品，受到观众热烈欢迎。参观者可以亲身体验传统工艺的制作过程，感受非遗技艺的独特魅力。</p><p>本次系列活动包括展览展示、技艺展演、学术研讨、创意市集等多个环节。在学术研讨环节，专家学者就传统工艺的当代转化、设计创新、市场开拓等议题进行了深入探讨，为传统工艺的创新发展提供了新思路。</p><p>主办方表示，通过这样的活动，不仅能让更多人了解和认识传统工艺的价值，也能为传承人提供更广阔的市场空间，推动传统工艺在新时代焕发新的生机。未来还将继续举办类似活动，搭建传统工艺与现代设计交流合作的平台。</p><p>据统计，本次活动吸引了超过5万人次参观，现场成交额达数百万元，有效促进了传统工艺产品的市场销售，为非遗传承人带来了实实在在的经济收益。</p>', '/profile/upload/2025/11/04/传统工艺走进现代生活系列活动在沪举办_20251104114005A004.png', '上海市文化局', '文化活动', '2025-10-20 14:30:00', 1);
INSERT INTO `news` VALUES ('c3d4e5f6489da7b6c5d4e3f2a1b8c9d0', '非遗数字化保护国际论坛在京召开', '来自20多个国家的专家学者齐聚北京，共同探讨非遗数字化保护的技术路径和国际合作模式。', '<p>非遗数字化保护国际论坛近日在北京举行，来自中国、美国、日本、韩国、意大利、法国、德国、印度等20多个国家的专家学者齐聚一堂，共同探讨非遗数字化保护的技术路径和国际合作模式。</p><p>与会专家认为，随着数字技术的快速发展，数字化已成为非遗保护的重要手段。通过高清影像记录、三维扫描建模、虚拟现实展示、人工智能识别等技术，可以更全面、精准地记录和保存非遗项目。特别是在舞蹈、戏剧、音乐等表演艺术类非遗的保护中，数字化技术发挥着不可替代的作用。</p><p>论坛设立了多个专题分会场，分别就\"数字化采集标准与技术规范\"、\"数字资源库建设与管理\"、\"虚拟现实技术在非遗展示中的应用\"、\"人工智能与非遗智能识别\"等议题进行了深入研讨。各国专家分享了各自在非遗数字化保护方面的成功经验和创新做法。</p><p>论坛还就建立国际合作机制、共享技术标准、共建数字资源库等议题进行了深入讨论，达成多项共识，为推动全球非遗数字化保护合作奠定了基础。会议通过了《非遗数字化保护北京宣言》，呼吁各国加强合作，共同推进非遗数字化保护工作。</p><p>中国代表团在论坛上展示了\"中国非遗数字博物馆\"的建设成果，该平台整合了全国范围内的非遗数字资源，为公众提供了便捷的非遗知识服务，得到了国际专家的高度评价。</p>', '/profile/upload/2025/11/04/非遗数字化保护国际论坛在京召开_20251104114011A005.png', '新华社', '国际交流', '2025-10-18 09:00:00', 0);
INSERT INTO `news` VALUES ('d4e5f6489da7b6c5d4e3f2a1b8c9d0e1', '非遗传承人研修培训班圆满结束', '为期一个月的非遗传承人研修培训班吸引了来自全国各地的100余名传承人参加，有效提升了传承人的专业素养。', '<p>为期一个月的非遗传承人研修培训班于近日圆满结束。本次培训班吸引了来自全国各地的100余名非遗传承人参加，涵盖传统技艺、传统美术、传统医药等多个非遗类别。</p><p>培训班邀请了国内外知名专家学者授课，课程设置包括非遗理论、技艺创新、市场营销、品牌建设、知识产权保护等多个模块。通过理论讲授、实践操作、案例分析、实地考察等多种教学形式，全面提升传承人的综合素质。</p><p>在技艺创新模块，传承人学习了如何将传统技艺与现代设计相结合，开发出更符合当代市场需求的产品。在市场营销模块，专家讲解了电商平台运营、社交媒体推广、品牌故事打造等实用技能，帮助传承人拓宽销售渠道。</p><p>培训期间还组织了多次交流活动，让不同门类的传承人有机会相互学习、借鉴经验。许多传承人表示，通过培训不仅提升了专业技能，还开阔了眼界，对非遗的当代价值和未来发展有了更深刻的认识。</p><p>结业典礼上，学员们展示了培训期间创作的作品，这些作品既保持了传统技艺的精髓，又融入了现代审美元素，获得了评委和观众的一致好评。主办方表示，将继续举办此类培训活动，为非遗传承人提供更多的学习交流机会。</p>', '/profile/upload/2025/11/04/非遗传承人研修培训班圆满结束_20251104114017A006.png', '教育培训中心', '文化活动', '2025-10-15 16:45:00', 0);
INSERT INTO `news` VALUES ('e5f6489da7b6c5d4e3f2a1b8c9d0e1f2', '非遗进校园活动在多所学校开展', '通过非遗传承人现场教学、学生体验等方式，让青少年更好地了解和传承中华优秀传统文化。', '<p>近期，非遗进校园活动在全国多所中小学和高校陆续开展，通过非遗传承人现场教学、学生亲身体验等方式，让青少年更好地了解和传承中华优秀传统文化。</p><p>活动内容包括非遗知识讲座、技艺展示、实践体验等多个环节。在中小学校园，传承人用生动有趣的方式向学生们介绍非遗项目的历史渊源、文化内涵和技艺特点，并指导学生亲手制作简单的非遗作品，如剪纸、面塑、中国结等。</p><p>在高校，活动更加注重深度和专业性，邀请了不同领域的非遗传承人开展系列工作坊，如传统染织、陶瓷制作、木工技艺等。学生们在传承人的指导下，完整地体验从材料准备到成品制作的全过程，深刻感受传统工艺的魅力。</p><p>许多学校还将非遗教育纳入校本课程，开发了系列非遗教材和教学资源。通过长期、系统的非遗教育，培养学生对传统文化的认同感和自豪感，为非遗传承储备后备人才。</p><p>教育专家指出，非遗进校园活动不仅丰富了学校的教育内容，也为非遗传承开辟了新途径。通过年轻一代的参与和传播，传统文化得以在新的时代背景下焕发新的生命力。未来，这类活动将在更多学校推广，让非遗保护传承的理念深入人心。</p>', '/profile/upload/2025/11/04/非遗进校园活动在多所学校开展_20251104114024A007.png', '教育部', '文化活动', '2025-10-12 13:20:00', 0);
INSERT INTO `news` VALUES ('f6489da7b6c5d4e3f2a1b8c9d0e1f2a3', '非遗技艺展在国家博物馆隆重开幕', '展览集中展示了全国各地具有代表性的非遗技艺作品，吸引了大量观众前来参观。', '<p>非遗技艺展近日在国家博物馆隆重开幕。本次展览集中展示了来自全国各地的代表性非遗技艺作品，包括传统美术、传统技艺、传统医药等多个门类，吸引了大量观众前来参观。</p><p>展览分为多个展区，分别展示不同地域和民族的非遗特色。在传统技艺展区，观众可以欣赏到精美的景德镇瓷器、苏绣、湘绣、蜀锦等工艺精品；在传统美术展区，展出了木版年画、剪纸、皮影、唐卡等艺术作品；在传统医药展区，展示了中药制作技艺、针灸、推拿等传统医药文化。</p><p>展览特别设置了互动体验区，观众可以在传承人的指导下，亲身体验非遗技艺的制作过程。这种沉浸式的观展方式深受观众喜爱，尤其是年轻观众表现出了浓厚的兴趣。</p><p>展览期间还举办了多场非遗技艺展演活动，传承人现场展示绝活，让观众近距离感受非遗技艺的精湛和魅力。同时，还举办了学术讲座和研讨会，邀请专家学者就非遗保护传承的相关议题进行深入探讨。</p><p>据博物馆负责人介绍，开展首日参观人数就突破万人，预计整个展期将吸引超过50万人次参观。这次展览不仅展示了我国丰富的非遗资源，也提高了公众对非遗保护重要性的认识，为非遗传承营造了良好的社会氛围。</p>', '/profile/upload/2025/11/04/非遗技艺展在国家博物馆隆重开幕_20251104114031A008.png', '国家博物馆', '传承保护', '2025-10-10 11:00:00', 0);

-- ----------------------------
-- Table structure for project
-- ----------------------------
DROP TABLE IF EXISTS `project`;
CREATE TABLE `project`  (
  `project_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '项目申报ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '项目名称',
  `category_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '项目申报类别ID',
  `introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '项目简介',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '详细描述',
  `inheritance` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '传承谱系',
  `inheritors` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '传承人信息',
  `contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '联系方式',
  `user_id` int NOT NULL COMMENT '申报人用户ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申报时间',
  PRIMARY KEY (`project_id`) USING BTREE,
  UNIQUE INDEX `project_id`(`project_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '项目申报' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of project
-- ----------------------------
INSERT INTO `project` VALUES ('375aabd532b24e379480f45c82136243', '江南传统刺绣技艺保护与传承', '165fe2eb47834097a61153b97b082fa9', '本项目致力于保护和传承江南地区传统刺绣技艺，包括苏绣、湘绣等代表性绣种。', '详细记录江南刺绣的历史发展、工艺特点、针法技艺，建立完整的技艺档案和传承体系。项目包括技艺记录、传承人培养、创新设计等多个方面。', '第一代：张绣娘（1880-1950）→第二代：李慧芳（1910-1980）→第三代：王美玲（1945-）→第四代：陈晓婷（1978-至今）', '陈晓婷，女，1978年生，国家级非物质文化遗产传承人，从事刺绣技艺30年，代表作《江南春色》获国家级奖项。', '13812345678', 104, '2025-11-06 13:05:56');

-- ----------------------------
-- Table structure for project_category
-- ----------------------------
DROP TABLE IF EXISTS `project_category`;
CREATE TABLE `project_category`  (
  `pc_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '类别ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '类别名称',
  PRIMARY KEY (`pc_id`) USING BTREE,
  UNIQUE INDEX `pc_id`(`pc_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '项目申报类别' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of project_category
-- ----------------------------
INSERT INTO `project_category` VALUES ('0bbb0642812e4f4f817426f7f05f69d9', '传统体育、游艺与杂技');
INSERT INTO `project_category` VALUES ('165fe2eb47834097a61153b97b082fa9', '传统美术、书法、音乐、舞蹈');
INSERT INTO `project_category` VALUES ('a85bf8e45cab413e9c0357059c151266', '传统技艺、医药、历法');
INSERT INTO `project_category` VALUES ('c61eb6ea3fd6475e9a3c237c60937c3e', '传统民俗活动');
INSERT INTO `project_category` VALUES ('e028bc43e16a4377b6c7a257cd07175d', '传统口头文学');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-08-30 08:59:54', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (2, '验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-08-30 08:59:54', 'admin', '2025-09-11 13:30:28', '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (3, '是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2025-08-30 08:59:54', 'admin', '2025-09-11 13:31:46', '是否开启注册用户功能（true开启，false关闭）');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '花菜编程', 0, 'huacai', '15888888888', 'huacai@qq.com', '0', '0', 'admin', '2025-08-30 08:59:53', 'admin', '2025-08-30 10:36:00');

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (9, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (100, 1, '传承保护', '传承保护', 'news_category', NULL, 'primary', 'N', '0', 'admin', '2025-11-04 11:23:11', 'admin', '2025-11-04 11:23:20', NULL);
INSERT INTO `sys_dict_data` VALUES (101, 2, '文化活动', '文化活动', 'news_category', NULL, 'primary', 'N', '0', 'admin', '2025-11-04 11:23:33', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (102, 3, '国际交流', '国际交流', 'news_category', NULL, 'primary', 'N', '0', 'admin', '2025-11-04 11:23:39', 'admin', '2025-11-04 11:23:43', NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '系统是否', 'sys_yes_no', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (100, '新闻类型', 'news_category', '0', 'admin', '2025-11-04 11:22:58', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 1 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2015 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 99, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', '系统管理', 'admin', '2025-08-30 08:59:54', 'admin', '2025-11-03 15:00:35', '系统管理目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 1, 'C', '0', '0', 'system:user:list', '用户管理', 'admin', '2025-08-30 08:59:54', 'admin', '2025-09-01 11:20:55', '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 1, 'C', '0', '0', 'system:role:list', '角色管理', 'admin', '2025-08-30 08:59:54', 'admin', '2025-09-01 11:26:22', '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 1, 'C', '0', '0', 'system:menu:list', '菜单管理', 'admin', '2025-08-30 08:59:54', 'admin', '2025-09-01 11:26:28', '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 1, 'C', '0', '0', 'system:dict:list', '字典管理', 'admin', '2025-08-30 08:59:54', 'admin', '2025-09-01 11:26:38', '字典管理菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 1, 8, 'gen', 'tool/gen/index', '', '', 1, 1, 'C', '0', '0', 'tool:gen:list', '代码生成', 'admin', '2025-08-30 08:59:54', 'admin', '2025-09-01 11:26:49', '代码生成菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-08-30 08:59:54', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '非遗项目管理', 0, 1, 'heritage', 'ich/heritage/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:heritage:list', '非遗项目管理', 'admin', '2025-11-03 14:59:57', 'admin', '2025-11-03 15:06:19', '非遗项目菜单');
INSERT INTO `sys_menu` VALUES (2007, '新闻资讯管理', 0, 2, 'news', 'ich/news/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:news:list', '新闻资讯管理', 'admin', '2025-11-04 11:26:05', 'admin', '2025-11-04 11:30:28', '新闻资讯菜单');
INSERT INTO `sys_menu` VALUES (2008, '活动预告管理', 0, 3, 'event', 'ich/event/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:event:list', '活动预告管理', 'admin', '2025-11-05 14:09:29', 'admin', '2025-11-05 14:13:11', '活动预告菜单');
INSERT INTO `sys_menu` VALUES (2009, '项目申报类别', 0, 4, 'category', 'ich/category/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:category:list', '项目申报类别管理', 'admin', '2025-11-05 17:37:37', 'admin', '2025-11-05 17:40:44', '项目申报类别菜单');
INSERT INTO `sys_menu` VALUES (2010, '项目申报管理', 0, 5, 'project', 'ich/project/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:project:list', '项目申报管理', 'admin', '2025-11-06 10:25:05', 'admin', '2025-11-06 10:30:39', '项目申报菜单');
INSERT INTO `sys_menu` VALUES (2011, '传承人管理', 0, 6, 'master', 'ich/master/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:master:list', '传承人管理', 'admin', '2025-11-06 16:40:47', 'admin', '2025-11-06 16:44:12', '传承人菜单');
INSERT INTO `sys_menu` VALUES (2012, '关于我们管理', 0, 7, 'about', 'ich/about/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:about:list', '关于我们管理', 'admin', '2025-11-07 11:41:24', 'admin', '2025-11-07 11:44:04', '关于我们菜单');
INSERT INTO `sys_menu` VALUES (2013, '留言反馈管理', 0, 8, 'contact', 'ich/contact/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:contact:list', '留言反馈管理', 'admin', '2025-11-07 15:40:20', 'admin', '2025-11-07 15:43:21', '留言反馈菜单');
INSERT INTO `sys_menu` VALUES (2014, '轮播图管理', 0, 9, 'banner', 'ich/banner/index', NULL, '', 1, 1, 'C', '0', '0', 'ich:banner:list', '轮播图管理', 'admin', '2025-11-07 16:22:19', 'admin', '2025-11-07 16:24:40', '轮播图菜单');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-08-30 08:59:54', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '2', 'admin', '2025-08-30 08:59:54', 'admin', '2025-08-30 10:34:10', '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 105 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 100, 'admin', '系统管理员', '00', 'huacai@163.com', '15888888888', '1', '', 'admin123', '0', '0', '127.0.0.1', '2025-11-09 10:29:11', 'admin', '2025-08-30 08:59:53', '', '2025-11-09 10:29:10', '管理员');
INSERT INTO `sys_user` VALUES (104, NULL, '张三', '张三', '00', '', '', '0', '', '123456', '0', '0', '127.0.0.1', '2025-11-09 10:29:20', '', '2025-11-03 12:13:51', '', '2025-11-09 10:29:19', NULL);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);

SET FOREIGN_KEY_CHECKS = 1;
