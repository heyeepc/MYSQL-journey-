-- 1. 创建数据库 (正确)
CREATE DATABASE Network_DB;
USE Network_DB;

-- 2. 创建表 (修正：最后一个字段后不能有逗号，且增加了默认值要求)
CREATE TABLE Devices (
    id INT PRIMARY KEY,
    device_name CHAR(50) NOT NULL, -- 题目要求修改为50，我们可以直接在这里设好
    ip_address CHAR(15),
    status CHAR(10) DEFAULT 'Offline' -- 加上默认值约束
); 

-- 3. 增加列 (正确)
ALTER TABLE Devices ADD mac_address CHAR(17);

-- 4. 修改列长度 (修正：使用 MODIFY 关键字)
ALTER TABLE Devices MODIFY device_name CHAR(50);

-- 5. 删除列 (正确)
ALTER TABLE Devices DROP COLUMN status;

-- 6. 复制结构 (正确)
CREATE TABLE Devices_Bak_Structure LIKE Devices;

-- 7. 复制结构和数据 (修正：语法应为 AS SELECT * FROM ...)
CREATE TABLE Devices_Full_Copy AS SELECT * FROM Devices;

-- 8. 删除表 (正确)
DROP TABLE Devices;

-- 9. 重命名表 (修正：因为第8步删了Devices，所以要改副本的名字)
ALTER TABLE Devices_Full_Copy RENAME TO Core_Devices;

-- 10. 查看结构 (正确)
DESCRIBE Core_Devices;
