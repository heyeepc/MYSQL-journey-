/*
SQLyog Ultimate v13.1.1 (64 bit)
MySQL - 8.0.21 : Database - stu
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`stu` /*!40100 DEFAULT CHARACTER SET utf8 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `stu`;

/*Table structure for table `course` */

DROP TABLE IF EXISTS `course`;

CREATE TABLE `course` (
  `cno` char(2) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '课程号',
  `cname` varchar(20) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL COMMENT '课程名',
  `start` int DEFAULT NULL COMMENT '开课学期',
  `credit` float DEFAULT NULL COMMENT '学分',
  PRIMARY KEY (`cno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

/*Data for the table `course` */

insert  into `course`(`cno`,`cname`,`start`,`credit`) values 
('01','高等数学',1,4),
('02','大学英语',1,3),
('03','体育',1,1),
('04','数据库',2,2),
('05','化学',1,2),
('06','电子学',NULL,NULL),
('07','java程序设计',2,4),
('08','计算机基础',1,1);

/*Table structure for table `logtable` */

DROP TABLE IF EXISTS `logtable`;

CREATE TABLE `logtable` (
  `DATELOG` date NOT NULL,
  `USERNAME` char(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `logtable` */

insert  into `logtable`(`DATELOG`,`USERNAME`) values 
('2021-07-19','root@localhost'),
('2021-08-03','root@localhost'),
('2021-08-03','root@localhost'),
('2021-08-03','root@localhost'),
('2021-08-03','root@localhost'),
('2021-08-08','root@localhost'),
('2021-08-08','root@localhost'),
('2021-08-08','root@localhost'),
('2021-08-08','root@localhost');

/*Table structure for table `score` */

DROP TABLE IF EXISTS `score`;

CREATE TABLE `score` (
  `scid` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `sid` char(4) NOT NULL COMMENT '学号',
  `cno` char(2) NOT NULL COMMENT '课程号',
  `result` float DEFAULT NULL COMMENT '分数',
  KEY `uuu_1` (`result`),
  KEY `yyy_1` (`cno`),
  KEY `score_id` (`scid`),
  KEY `fk_id1` (`sid`),
  CONSTRAINT `fk_id1` FOREIGN KEY (`sid`) REFERENCES `student` (`sid`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8;

/*Data for the table `score` */

insert  into `score`(`scid`,`sid`,`cno`,`result`) values 
(1,'0101','01',78),
(2,'0101','02',88),
(3,'0101','03',82),
(4,'0101','04',76),
(5,'0102','01',68),
(6,'0102','03',89),
(7,'0102','02',88),
(8,'0102','04',90),
(9,'0103','01',90),
(10,'0103','03',56),
(11,'0103','02',92),
(12,'0103','04',65),
(13,'0104','01',98),
(14,'0104','03',77),
(15,'0104','02',85),
(16,'0104','04',78),
(17,'0201','01',90),
(18,'0201','03',88),
(19,'0201','02',92),
(20,'0201','05',65),
(21,'0202','01',66),
(22,'0202','03',77),
(23,'0202','02',85),
(24,'0202','05',78),
(25,'0203','01',52),
(26,'0203','03',78),
(27,'0203','02',82),
(28,'0203','05',90),
(29,'0204','01',86),
(30,'0204','03',72),
(31,'0204','02',58),
(32,'0204','05',76),
(33,'0301','01',65),
(34,'0301','03',78),
(35,'0301','02',82),
(36,'0301','06',90),
(37,'0302','01',86),
(38,'0302','03',72),
(39,'0302','02',68),
(40,'0302','06',76),
(49,'0304','01',78),
(50,'0304','02',88),
(51,'0304','03',92),
(52,'0304','06',85),
(54,'0306','02',80),
(55,'0306','03',60),
(56,'0305','04',99),
(57,'0306','04',79.0208),
(59,'0306','01',60),
(60,'0306','02',80),
(61,'0306','03',60),
(64,'0102','06',90),
(65,'0102','07',87),
(68,'0103','05',80),
(69,'0304','01',78),
(70,'0304','02',88),
(71,'0304','03',92),
(72,'0304','06',85);

/*Table structure for table `stud` */

DROP TABLE IF EXISTS `stud`;

CREATE TABLE `stud` (
  `Id` char(4) NOT NULL COMMENT '学号',
  `NAME` varchar(10) DEFAULT NULL COMMENT '姓名',
  `typeid` char(2) DEFAULT NULL COMMENT '学生类型',
  PRIMARY KEY (`Id`),
  KEY `fk_id` (`typeid`),
  CONSTRAINT `fk_id` FOREIGN KEY (`typeid`) REFERENCES `type` (`typeId`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `stud` */

insert  into `stud`(`Id`,`NAME`,`typeid`) values 
('0001','李晓',NULL),
('0002','李明','03'),
('0003','王武','02');

/*Table structure for table `student` */

DROP TABLE IF EXISTS `student`;

CREATE TABLE `student` (
  `sid` char(4) NOT NULL COMMENT '学号',
  `sname` varchar(20) NOT NULL COMMENT '姓名',
  `sex` enum('男','女') DEFAULT NULL COMMENT '性别',
  `birth` date DEFAULT NULL COMMENT '出生日期',
  `grade` year DEFAULT NULL COMMENT '年级',
  `department` enum('信息工程系','化学工程系','机械电子系') NOT NULL DEFAULT '信息工程系' COMMENT '院系',
  `addr` varchar(50) DEFAULT NULL COMMENT '家庭住址',
  `location` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `student` */

insert  into `student`(`sid`,`sname`,`sex`,`birth`,`grade`,`department`,`addr`,`location`) values 
('0101','刘明','男','2000-09-09',2019,'信息工程系','上海市','河南郑州'),
('0102','李小璐','女','2000-01-01',2019,'信息工程系','河南省洛阳市','河南郑州'),
('0103','张龙飞','男','2001-05-13',2020,'信息工程系','河北省涿州市','河南郑州'),
('0104','刘明明','男','2001-06-17',2020,'信息工程系','河北省正定市','河南郑州'),
('0201','李璐璐','女','2000-08-01',2019,'化学工程系','河南省信阳市','河南郑州'),
('0202','李小钱','男','2000-01-14',2019,'化学工程系','河南省安阳市','河南郑州'),
('0203','刘飞飞','男','2000-06-21',2019,'化学工程系','河北省涿州市','河南郑州'),
('0204','乔宇','女','2000-09-11',2020,'化学工程系','安徽省潜山市','河南郑州'),
('0301','关晓羽','男','2000-11-21',2019,'机械电子系','山西省运城市','河南郑州'),
('0302','张明娜','女','2000-02-01',2020,'机械电子系','山西省忻州县','河南郑州'),
('0303','关雨','男','2000-09-12',2019,'机械电子系','北京市',NULL),
('0304','张小丽','女','2000-11-12',2019,'机械电子系','河南省郑州市','河南郑州'),
('0305','张潇潇',NULL,NULL,NULL,'机械电子系','河南省郑州市','河南郑州'),
('0306','李春晓','女',NULL,NULL,'信息工程系',NULL,'河南郑州');

/*Table structure for table `type` */

DROP TABLE IF EXISTS `type`;

CREATE TABLE `type` (
  `typeId` char(2) NOT NULL,
  `comm` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`typeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `type` */

insert  into `type`(`typeId`,`comm`) values 
('02','残疾'),
('03','正常');

/* Trigger structure for table `course` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tr2` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tr2` AFTER UPDATE ON `course` FOR EACH ROW BEGIN
    UPDATE score
    SET cno=new.cno
    WHERE cno=old.cno;
    END */$$


DELIMITER ;

/* Trigger structure for table `score` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `tr1` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'localhost' */ /*!50003 TRIGGER `tr1` AFTER INSERT ON `score` FOR EACH ROW BEGIN
    DECLARE a DATE;
    DECLARE user1 VARCHAR(20);
    SELECT NOW() INTO a;
    SELECT CURRENT_USER() INTO user1;
     INSERT  INTO logtable     VALUES(a,user1);
    END */$$


DELIMITER ;

/* Procedure structure for procedure `p1` */

/*!50003 DROP PROCEDURE IF EXISTS  `p1` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p1`()
BEGIN
SELECT * FROM STUDENT;
END */$$
DELIMITER ;

/* Procedure structure for procedure `p2` */

/*!50003 DROP PROCEDURE IF EXISTS  `p2` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p2`(id CHAR(4))
BEGIN
SELECT sname,cno,result 
FROM student  a JOIN score b     ON a.sid=b.sid
WHERE a.sid=id;
END */$$
DELIMITER ;

/* Procedure structure for procedure `p3` */

/*!50003 DROP PROCEDURE IF EXISTS  `p3` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p3`(id CHAR(4))
BEGIN
      DECLARE name1 VARCHAR(20);
      DECLARE  sex1 CHAR(2);
      SELECT  sname,sex  INTO name1,sex1
      FROM student
      WHERE  sid=id;
      IF sex1='男' THEN
        SELECT CONCAT(name1,'是男生');
        ELSE 
        SELECT CONCAT(name1,'是女生');
        END IF;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `p4` */

/*!50003 DROP PROCEDURE IF EXISTS  `p4` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p4`(IN id CHAR(4),OUT name1 CHAR(10))
BEGIN
SELECT sname INTO name1 FROM student
WHERE SID=id;
END */$$
DELIMITER ;

/* Procedure structure for procedure `p5` */

/*!50003 DROP PROCEDURE IF EXISTS  `p5` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p5`(dname  CHAR(10),OUT num int)
BEGIN
SELECT count(*) into num  FROM student
WHERE department=dname;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `p6` */

/*!50003 DROP PROCEDURE IF EXISTS  `p6` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p6`(stuid  CHAR(4),cno1  CHAR(2),grade INT(10))
BEGIN
UPDATE score SET  result= grade
WHERE sid=stuid AND  cno=cno1;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `p7` */

/*!50003 DROP PROCEDURE IF EXISTS  `p7` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p7`(id char(4), cno1  CHAR(2))
BEGIN
        DELETE FROM score WHERE sid=id AND cno= cno1;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `p8` */

/*!50003 DROP PROCEDURE IF EXISTS  `p8` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `p8`(id CHAR(4))
BEGIN
DECLARE sid1 CHAR(4);
DECLARE cno1 CHAR(2);
DECLARE result1  FLOAT; 
DECLARE FOUND BOOLEAN DEFAULT TRUE;-- 初始化游标循环变量
DECLARE sc_cursor CURSOR FOR
SELECT sid,cno,result FROM score where sid=id;
DECLARE CONTINUE HANDLER FOR NOT FOUND
 SET FOUND=FALSE;-- 若无;数返回，程序继续，并将变量FOUND 设为fa1se
OPEN sc_cursor;
FETCH sc_cursor INTO sid1,cno1,result1; 
WHILE FOUND DO
  SELECT sid1,cno1,result1;
  FETCH sc_cursor INTO sid1,cno1,result1;
END WHILE;
CLOSE sc_cursor;
END */$$
DELIMITER ;

/* Procedure structure for procedure `proc1` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc1` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc1`()
BEGIN
 INSERT  INTO course
       VALUES('07','java程序设计',2,4);

	END */$$
DELIMITER ;

/* Procedure structure for procedure `proc2` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc2` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc2`(sid CHAR(4),cno CHAR(2),grade1 float)
BEGIN
INSERT  INTO score(sid,cno,result)
VALUES(sid,cno,grade1);
	END */$$
DELIMITER ;

/* Procedure structure for procedure `proc3` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc3` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc3`(IN cno1 CHAR(2), OUT avg1 FLOAT)
BEGIN 
    SELECT  AVG(result) INTO avg1 FROM score
    WHERE cno=cno1;
END */$$
DELIMITER ;

/* Procedure structure for procedure `proc4` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc4` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc4`(INOUT a INT)
BEGIN
         SET a=a*2;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `PROC5` */

/*!50003 DROP PROCEDURE IF EXISTS  `PROC5` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `PROC5`(dname CHAR(10))
BEGIN
DECLARE sid1 CHAR(4);
DECLARE sname1 VARCHAR(20);
DECLARE sex1  CHAR(2); 
DECLARE FOUND BOOLEAN DEFAULT TRUE;-- 初始化游标循环变量
DECLARE s_cursor CURSOR FOR
SELECT sid,sname,sex FROM student where department=dname;
DECLARE CONTINUE HANDLER FOR NOT FOUND
 SET FOUND=FALSE;-- 若无;数返回，程序继续，并将变量FOUND 设为fa1se
OPEN s_cursor;
FETCH s_cursor INTO sid1,sname1,sex1; 
WHILE FOUND DO
  SELECT sid1,sname1,sex1;
  FETCH s_cursor INTO sid1,sname1,sex1;
END WHILE;
CLOSE s_cursor;
END */$$
DELIMITER ;

/*Table structure for table `v1` */

DROP TABLE IF EXISTS `v1`;

/*!50001 DROP VIEW IF EXISTS `v1` */;
/*!50001 DROP TABLE IF EXISTS `v1` */;

/*!50001 CREATE TABLE  `v1`(
 `sid` char(4) ,
 `sname` varchar(20) ,
 `sex` enum('男','女') ,
 `department` enum('信息工程系','化学工程系','机械电子系') 
)*/;

/*Table structure for table `v2` */

DROP TABLE IF EXISTS `v2`;

/*!50001 DROP VIEW IF EXISTS `v2` */;
/*!50001 DROP TABLE IF EXISTS `v2` */;

/*!50001 CREATE TABLE  `v2`(
 `sid` char(4) ,
 `sname` varchar(20) ,
 `cno` char(2) ,
 `cname` varchar(20) ,
 `result` float 
)*/;

/*Table structure for table `v3` */

DROP TABLE IF EXISTS `v3`;

/*!50001 DROP VIEW IF EXISTS `v3` */;
/*!50001 DROP TABLE IF EXISTS `v3` */;

/*!50001 CREATE TABLE  `v3`(
 `sid` char(4) ,
 `cno` char(2) ,
 `result` float 
)*/;

/*Table structure for table `v4` */

DROP TABLE IF EXISTS `v4`;

/*!50001 DROP VIEW IF EXISTS `v4` */;
/*!50001 DROP TABLE IF EXISTS `v4` */;

/*!50001 CREATE TABLE  `v4`(
 `sid` char(4) ,
 `cno` char(2) ,
 `result` float 
)*/;

/*Table structure for table `v5` */

DROP TABLE IF EXISTS `v5`;

/*!50001 DROP VIEW IF EXISTS `v5` */;
/*!50001 DROP TABLE IF EXISTS `v5` */;

/*!50001 CREATE TABLE  `v5`(
 `sid` char(4) ,
 `cno` char(2) ,
 `result` float 
)*/;

/*View structure for view v1 */

/*!50001 DROP TABLE IF EXISTS `v1` */;
/*!50001 DROP VIEW IF EXISTS `v1` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v1` (`sid`,`sname`,`sex`,`department`) AS select `student`.`sid` AS `sid`,`student`.`sname` AS `sname`,`student`.`sex` AS `sex`,`student`.`department` AS `department` from `student` */;

/*View structure for view v2 */

/*!50001 DROP TABLE IF EXISTS `v2` */;
/*!50001 DROP VIEW IF EXISTS `v2` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v2` AS select `a`.`sid` AS `sid`,`a`.`sname` AS `sname`,`c`.`cno` AS `cno`,`c`.`cname` AS `cname`,`b`.`result` AS `result` from ((`student` `a` join `score` `b`) join `course` `c`) where ((`a`.`sid` = `b`.`sid`) and (`b`.`cno` = `c`.`cno`)) */;

/*View structure for view v3 */

/*!50001 DROP TABLE IF EXISTS `v3` */;
/*!50001 DROP VIEW IF EXISTS `v3` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v3` AS select `score`.`sid` AS `sid`,`score`.`cno` AS `cno`,`score`.`result` AS `result` from `score` where (`score`.`result` >= 70) */;

/*View structure for view v4 */

/*!50001 DROP TABLE IF EXISTS `v4` */;
/*!50001 DROP VIEW IF EXISTS `v4` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v4` AS select `v3`.`sid` AS `sid`,`v3`.`cno` AS `cno`,`v3`.`result` AS `result` from `v3` where (`v3`.`result` <= 90) WITH CASCADED CHECK OPTION */;

/*View structure for view v5 */

/*!50001 DROP TABLE IF EXISTS `v5` */;
/*!50001 DROP VIEW IF EXISTS `v5` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v5` AS select `v3`.`sid` AS `sid`,`v3`.`cno` AS `cno`,`v3`.`result` AS `result` from `v3` where (`v3`.`result` <= 90) WITH LOCAL CHECK OPTION */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
