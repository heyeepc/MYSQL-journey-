/*
 Navicat MySQL Data Transfer

 Source Server         : mylink
 Source Server Type    : MySQL
 Source Server Version : 80021
 Source Host           : localhost:3306
 Source Schema         : bookstore

 Target Server Type    : MySQL
 Target Server Version : 80021
 File Encoding         : 65001

 Date: 30/04/2023 19:07:37
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for book
-- ----------------------------
DROP TABLE IF EXISTS `book`;
CREATE TABLE `book`  (
  `图书编号` char(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `图书类别` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '计算机',
  `书名` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `作者` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `出版社` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `出版时间` date NOT NULL,
  `单价` float(5, 2) NULL DEFAULT NULL,
  `数量` int(0) NULL DEFAULT NULL,
  `折扣` float(3, 1) NULL DEFAULT NULL,
  PRIMARY KEY (`图书编号`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book
-- ----------------------------
INSERT INTO `book` VALUES ('7-115-12683-6', '计算机', '计算机基础', '李华', '高等教育出版社', '2022-06-01', 45.50, NULL, NULL);
INSERT INTO `book` VALUES ('7-301-06342-3', '数据库', '网络数据库', '张小刚', '北京大学出版社', '2020-08-01', 49.50, 31, 1.0);
INSERT INTO `book` VALUES ('7-302-05701-7', '计算机', 'PHP高级语言', '刘辉', '清华大学出版社', '2021-02-01', 36.50, 5, 0.8);
INSERT INTO `book` VALUES ('7-5006-6625-1', '计算机', 'JS编程', '谢为民', '高等教育出版社', '2021-08-01', 33.00, 60, 0.8);
INSERT INTO `book` VALUES ('7-5016-6725-L', '数据库', 'ORACLE技术', '陆大强', '清华大学出版社', '2020-08-01', 58.00, 3, NULL);
INSERT INTO `book` VALUES ('7-5026-6635-O', '数据库', 'MySQL数据库', '林力辉', '北京大学出版社', '2020-12-01', 35.00, 500, 1.0);
INSERT INTO `book` VALUES ('7-5036-6645-P', '网页设计', 'DW网站制作', '林小红', '高等教育出版社', '2021-10-01', 27.00, NULL, NULL);
INSERT INTO `book` VALUES ('7-5046-6825-T', '网页设计', 'ASP网站制作', '林华忠', '清华大学出版社', '2020-10-01', 30.50, 50, 0.8);
INSERT INTO `book` VALUES ('7-5056-6625-X', '网页设计', '网页程序设计', '王大卫', '人民邮电出版社', '2022-08-01', 65.00, 45, NULL);

-- ----------------------------
-- Table structure for members
-- ----------------------------
DROP TABLE IF EXISTS `members`;
CREATE TABLE `members`  (
  `会员号` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `姓名` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `性别` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `密码` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `联系电话` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `注册时间` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`会员号`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of members
-- ----------------------------
INSERT INTO `members` VALUES ('01963', '张三', '男', '222222', '0756-51985523', '2022-01-23 08:15:45');
INSERT INTO `members` VALUES ('10012', '赵宏宇', '男', '080100', '13601234123', '2018-03-04 18:23:45');
INSERT INTO `members` VALUES ('10022', '王林', '男', '080100', '12501234123', '2020-01-12 08:12:30');
INSERT INTO `members` VALUES ('10132', '张莉', '女', '123456', '13822555432', '2021-09-23 00:00:00');
INSERT INTO `members` VALUES ('10138', '李华', '女', '123456', '13822551234', '2021-08-23 00:00:00');
INSERT INTO `members` VALUES ('12023', '李小冰', '女', '080100', '13651111081', '2019-01-18 08:57:18');
INSERT INTO `members` VALUES ('13013', '张凯', '男', '080100', '13611320001', '2020-01-15 11:11:52');

-- ----------------------------
-- Table structure for sell
-- ----------------------------
DROP TABLE IF EXISTS `sell`;
CREATE TABLE `sell`  (
  `订单号` int(0) NOT NULL AUTO_INCREMENT,
  `会员号` char(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `图书编号` char(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `订购册数` int(0) NOT NULL,
  `订购单价` float(5, 2) NOT NULL,
  `订购时间` datetime(0) NOT NULL,
  `是否发货` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `是否收货` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `是否结清` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `处理结果` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`订单号`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sell
-- ----------------------------
INSERT INTO `sell` VALUES (1, '01963', '7-115-12683-6', 4, 36.00, '2021-08-26 12:25:03', '已发货', '已收货', '已结清', 1);
INSERT INTO `sell` VALUES (2, '01963', '7-302-05701-7', 3, 28.80, '2021-08-05 12:25:12', '已发货', NULL, NULL, 0);
INSERT INTO `sell` VALUES (3, '01963', '7-301-06342-3', 6, 49.50, '2022-03-26 12:25:23', '已发货', '已收货', NULL, 0);
INSERT INTO `sell` VALUES (4, '12023', '7-5006-6625-1', 7, 26.40, '2022-02-17 00:00:00', '已发货', '已收货', '已结清', 1);
INSERT INTO `sell` VALUES (5, '13013', '7-115-12683-6', 7, 36.00, '2022-02-01 00:00:00', NULL, NULL, NULL, 0);
INSERT INTO `sell` VALUES (6, '13013', '7-5056-6625-X', 4, 65.00, '2021-08-20 00:00:00', NULL, NULL, NULL, 0);
INSERT INTO `sell` VALUES (7, '10138', '7-5016-6725-L', 6, 58.00, '2022-03-19 12:25:32', '已发货', '已收货', NULL, 0);
INSERT INTO `sell` VALUES (8, '10138', '7-5006-6625-1', 5, 26.40, '2022-02-02 00:00:00', NULL, NULL, NULL, 0);
INSERT INTO `sell` VALUES (9, '10132', '7-5016-6725-L', 6, 58.00, '2021-08-12 18:23:35', '已发货', '已收货', NULL, 0);

-- ----------------------------
-- Procedure structure for del_member
-- ----------------------------
DROP PROCEDURE IF EXISTS `del_member`;
delimiter ;;
CREATE PROCEDURE `del_member`(IN sfz CHAR(6))
BEGIN
	DELETE FROM Members WHERE 会员号=sfz;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for ww
-- ----------------------------
DROP PROCEDURE IF EXISTS `ww`;
delimiter ;;
CREATE PROCEDURE `ww`(OUT `b` int)
BEGIN
SET @a=5;
Label: LOOP
        SET @a=@a-1;
				select @a;
        IF @a<1 THEN
            LEAVE Label;
        END IF;
END LOOP Label;


END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
