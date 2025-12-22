/*
SQLyog Ultimate v12.3.1 (64 bit)
MySQL - 5.5.50 : Database - student
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`student` /*!40100 DEFAULT CHARACTER SET utf8 */;

USE `student`;

/*Table structure for table `class` */

DROP TABLE IF EXISTS `class`;

CREATE TABLE `class` (
  `班级号` char(6) NOT NULL,
  `班级名` char(20) DEFAULT NULL,
  `辅导员` char(10) DEFAULT NULL,
  `专业` char(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `class` */

insert  into `class`(`班级号`,`班级名`,`辅导员`,`专业`) values 
('201801','计算机应用1801班','王涛','计算机应用\r'),
('201802','计算机应用1802班','熊学酩','计算机应用\r'),
('201803','计算机应用1803班','汪学冰','计算机应用\r'),
('201701','计算机网络1701班','向明','计算机网络\r'),
('200201','电子应用021班','张鹏','电子应用\r');

/*Table structure for table `course` */

DROP TABLE IF EXISTS `course`;

CREATE TABLE `course` (
  `课程号` char(3) NOT NULL,
  `课程名` char(10) NOT NULL,
  `学时` int(11) DEFAULT NULL,
  `学分` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `course` */

insert  into `course`(`课程号`,`课程名`,`学时`,`学分`) values 
('1','马克思主义',32,2),
('10','计算机原理',64,4),
('11','计算机网络',64,4),
('12','数据库原理',64,4),
('13','汇编语言',64,4),
('14','操作系统',64,4),
('15','网络编程',64,4),
('16','计算方法',64,4),
('17','编译原理',64,4),
('18','数据结构',64,4),
('19','接口技术',64,4),
('2','邓小平理论',32,2),
('20','网页设计',52,3),
('3','大学英语',64,4),
('4','大学语文',64,4),
('5','电路分析',64,4),
('6','模拟电路',64,4),
('7','数字逻辑',64,4),
('8','普通物理',52,3),
('9','',64,4),
('7','MySQL',3,3);

/*Table structure for table `score` */

DROP TABLE IF EXISTS `score`;

CREATE TABLE `score` (
  `学号` char(10) NOT NULL,
  `课程号` char(3) NOT NULL,
  `成绩` int(11) DEFAULT NULL,
  KEY `fksid` (`学号`),
  CONSTRAINT `fksid` FOREIGN KEY (`学号`) REFERENCES `student` (`学号`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `score` */

insert  into `score`(`学号`,`课程号`,`成绩`) values 
('20200101','12',68),
('20200102','12',70),
('20200103','12',54),
('20200202','14',83),
('20200203','14',75),
('20200204','14',92),
('20200301','14',62),
('20200101','13',90),
('20200102','13',73),
('20200103','13',65),
('20200202','13',66),
('20200203','13',86),
('20200204','13',52),
('20200301','13',93),
('20200101','1',90),
('20200102','1',73),
('20200103','1',65),
('20200202','12',66),
('20200203','12',86),
('20200204','12',52),
('20200301','12',93),
('20200101','4',76),
('20200102','4',73),
('20200103','4',80),
('20200202','2',70),
('20200203','2',82),
('20200204','2',60),
('20200301','2',84);

/*Table structure for table `student` */

DROP TABLE IF EXISTS `student`;

CREATE TABLE `student` (
  `学号` char(10) NOT NULL,
  `姓名` char(10) DEFAULT NULL,
  `性别` char(2) NOT NULL,
  `出生日期` datetime DEFAULT NULL,
  `班级号` char(6) DEFAULT NULL,
  `电话号码` char(10) DEFAULT NULL,
  `入学日期` datetime DEFAULT NULL,
  `籍贯` varchar(50) DEFAULT NULL,
  `备注` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`学号`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

/*Data for the table `student` */

insert  into `student`(`学号`,`姓名`,`性别`,`出生日期`,`班级号`,`电话号码`,`入学日期`,`籍贯`,`备注`) values 
('20180103','杨康','男','2003-04-10 00:00:20','201801','67859433','2018-08-25 00:00:00','武汉市武昌区11号','表现好\r'),
('20190101','王建平','男','2002-03-04 00:00:20','201901','45678351','2019-09-01 00:00:00','北京市西城区100号','好\r'),
('20190102','李家星','男','2002-04-06 00:00:20','201901','76542378','2019-09-01 00:00:00','北京市海淀区黄庄5号','一般\r'),
('20190104','张明敏','女','2004-06-04 00:00:20','201901','65758786','2019-09-05 00:00:00','武汉市江汉区12号','\r'),
('20200101','陈白露','女','2000-02-10 00:00:20','202001','6872902','2020-09-02 00:00:00','北京市海淀区黄庄','成绩优秀，表现良好\r'),
('20200102','刘云飞','男','2000-10-01 00:00:20','202001','4567890','2020-09-02 00:00:00','北京市西城区56号','成绩良好，表现一般\r'),
('20200103','张小强','男','1999-08-02 00:00:20','202001','87864561','2020-09-02 00:00:00','武汉市洪山区88号','表现好\r'),
('20200104','张一夫','男','1999-08-09 00:00:20','202001','87879831','2020-09-02 00:00:00','武汉市江岸区103号','体育特长\r'),
('20200105','杨康铭','男','1999-06-20 10:31:58','202001','657575432','2020-09-01 00:00:00','河南省郑州市','优秀'),
('20200201','黄微','女','2001-01-03 00:00:20','202002','87348004','2020-09-01 00:00:00','武汉市武昌区199号','体育特长\r'),
('20200202','杨勇','男','2001-08-27 00:00:20','202002','87348009','2020-09-01 00:00:00','武汉市洪山区88号','成绩优秀，有音乐特长\r'),
('20200203','朱惠娟','女','2000-12-20 00:00:20','202002','87567865','2020-09-01 00:00:00','武汉市江夏区66号','有音乐特长\r'),
('20200204','高峰','男','2001-11-08 00:00:20','202002','87347008','2020-09-01 00:00:00','武汉市江夏区45号','有体育特长\r'),
('20200301','李菲','女','2001-05-28 00:00:20','202003','87345888','2020-09-01 00:00:00','武汉市侨口区335号','有体育特长\r'),
('20200302','向东明','男','2001-03-02 00:00:20','202003','87543488','2020-09-01 00:00:00','武汉市侨口区33号','好\r'),
('20200303','刘国栋','男','2001-07-01 00:00:20','202003','87675431','2020-09-01 00:00:00','武汉市江汉区66号','一般\r');

/* Function  structure for function  `func1` */

/*!50003 DROP FUNCTION IF EXISTS `func1` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `func1`(a char(8)) RETURNS char(10) CHARSET utf8
    READS SQL DATA
begin
declare res int;
select 成绩 into res from score where 学号=a and 课程号='4';
if res>= 60 then  return '及格';
else return '不及格';
end if;
end */$$
DELIMITER ;

/* Function  structure for function  `func2` */

/*!50003 DROP FUNCTION IF EXISTS `func2` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `func2`(a CHAR(8),b char(10)) RETURNS char(10) CHARSET utf8
    READS SQL DATA
BEGIN
DECLARE res INT;
SELECT 成绩 INTO res FROM score WHERE 学号=a AND 课程号=
(SELECT 课程号 FROM course WHERE 课程名=b);
IF res>= 60 THEN  RETURN '及格';
ELSE RETURN '不及格';
END IF;
END */$$
DELIMITER ;

/* Function  structure for function  `func3` */

/*!50003 DROP FUNCTION IF EXISTS `func3` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `func3`(a CHAR(8),b char(10)) RETURNS char(10) CHARSET utf8
    READS SQL DATA
BEGIN
DECLARE res INT;
SELECT 成绩 INTO res FROM score WHERE 学号=a AND 课程号=
(SELECT 课程号 FROM course WHERE 课程名=b);
IF res>= 90 THEN  RETURN '优秀';
elseif res >= 80 THEN  RETURN '良好';
ELSEIF res >= 60 THEN  RETURN '及格';
ELSE RETURN '不及格';
END IF;
END */$$
DELIMITER ;

/* Function  structure for function  `func4` */

/*!50003 DROP FUNCTION IF EXISTS `func4` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `func4`(a int) RETURNS int(11)
    NO SQL
BEGIN
DECLARE num INT default 0;
loop1:loop
  set num=num+a;
  set a = a + 1;
  if a > 100 then leave loop1;
  end if;
  end loop;
return num;
END */$$
DELIMITER ;

/* Function  structure for function  `func5` */

/*!50003 DROP FUNCTION IF EXISTS `func5` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `func5`(a INT) RETURNS int(11)
    NO SQL
BEGIN
DECLARE num INT DEFAULT 0;
repeat1:repeat
  SET num=num+a;
  SET a = a + 1;
  until a > 100 
  END repeat;
RETURN num;
END */$$
DELIMITER ;

/* Function  structure for function  `func6` */

/*!50003 DROP FUNCTION IF EXISTS `func6` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `func6`(a INT) RETURNS int(11)
    NO SQL
BEGIN
DECLARE num INT DEFAULT 0;
while1:while a < 101 do
  SET num=num+a;
  SET a = a + 1;
  END while;
RETURN num;
END */$$
DELIMITER ;

/* Function  structure for function  `func7` */

/*!50003 DROP FUNCTION IF EXISTS `func7` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` FUNCTION `func7`() RETURNS int(11)
    NO SQL
BEGIN
DECLARE i INT DEFAULT 0;
DECLARE num INT DEFAULT 0;
loop1:LOOP
  SET i=i+1;
  IF i> 10 THEN LEAVE loop1;
  END IF;
  if (i mod 2) then set num=num+i;
  else iterate loop1;
  end if;
  END LOOP;
RETURN num;
END */$$
DELIMITER ;

/* Procedure structure for procedure `getTotal` */

/*!50003 DROP PROCEDURE IF EXISTS  `getTotal` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `getTotal`()
BEGIN  
    DECLARE total INT; 
    ##创建接收游标数据的变量  
    DECLARE sid INT;  
    DECLARE sname VARCHAR(10);  
    #创建总数变量  
    DECLARE sage INT;  
    #创建结束标志变量  
    DECLARE done INT DEFAULT false;  
    #创建游标  
    DECLARE cur CURSOR FOR SELECT id,name,age from cursor_table where age>30;  
    #指定游标循环结束时的返回值  
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = true;  
    #设置初始值  
    SET sage = 0;  
    SET total=0;
    #打开游标  
    OPEN cur;  
    #开始循环游标里的数据  
    read_loop:loop  
    #根据游标当前指向的一条数据  
    FETCH cur INTO sid,sname,sage;  
    #判断游标的循环是否结束  
    IF done THEN  
        LEAVE read_loop;    #跳出游标循环  
    END IF;  
    #获取一条数据时，将count值进行累加操作，这里可以做任意你想做的操作，  
    SET total = total + 1;  
    #结束游标循环  
    END LOOP;  
    #关闭游标  
    CLOSE cur;  
 
    #输出结果  
    SELECT total;  
END */$$
DELIMITER ;

/* Procedure structure for procedure `getTotal1` */

/*!50003 DROP PROCEDURE IF EXISTS  `getTotal1` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `getTotal1`()
BEGIN  
    DECLARE total INT; 
    ##创建接收游标数据的变量  
    DECLARE sid INT;  
    DECLARE sname VARCHAR(10);  
    #创建总数变量  
    DECLARE sage INT;  
    #创建结束标志变量  
    DECLARE done INT DEFAULT false;  
    #创建游标  
    DECLARE cur CURSOR FOR SELECT id,name,age from cursor_table where age>30;  
    #指定游标循环结束时的返回值  
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = true;   
    SET total = 0;  
    OPEN cur;  
    FETCH cur INTO sid, sname, sage;  
    WHILE(NOT done) 
    DO  
        SET total = total + 1;  
        FETCH cur INTO sid, sname, sage;  
    END WHILE;  
 
    CLOSE cur;  
    SELECT total;  
END */$$
DELIMITER ;

/* Procedure structure for procedure `getTotal3` */

/*!50003 DROP PROCEDURE IF EXISTS  `getTotal3` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `getTotal3`()
BEGIN  
    DECLARE total INT; 
    ##创建接收游标数据的变量  
    DECLARE sid char(10);  
    DECLARE cid char(3);  
    #创建总数变量  
    DECLARE grade INT;  
    #创建结束标志变量  
    DECLARE done INT DEFAULT FALSE;  
    #创建游标  
    DECLARE cur CURSOR FOR SELECT * FROM score WHERE 成绩>60;  
    #指定游标循环结束时的返回值  
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;  
    #设置初始值  
    SET grade = 0;  
    SET total=0;
    #打开游标  
    OPEN cur;  
    #开始循环游标里的数据  
    read_loop:LOOP  
    #根据游标当前指向的一条数据  
    FETCH cur INTO sid,cid,grade;  
    #判断游标的循环是否结束  
    IF done THEN  
        LEAVE read_loop;    #跳出游标循环  
    END IF;  
    #获取一条数据时，将count值进行累加操作，这里可以做任意你想做的操作， 
    if grade > 60 then
    SET total = total + 1;  
    end if;
    #结束游标循环  
    END LOOP;  
    #关闭游标  
    CLOSE cur;  
 
    #输出结果  
    SELECT total;  
END */$$
DELIMITER ;

/* Procedure structure for procedure `proce1` */

/*!50003 DROP PROCEDURE IF EXISTS  `proce1` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proce1`(in a CHAR(4))
begin
case a
  when 1 then
  insert into course values(7,'MySQL',3,3);
  WHEN 2 THEN
  INSERT INTO course VALUES(8,'Java',4,3);
  WHEN 3 THEN
  delete from course where 课程号 in('7','8');
  end case;
 end */$$
DELIMITER ;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
