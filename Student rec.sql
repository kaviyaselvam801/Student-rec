create database Sum
use Sum
CREATE TABLE Stud(
reg_no INT PRIMARY KEY,
name VARCHAR(20) NOT NULL,
department VARCHAR(40) NOT NULL,
year INT NOT NULL);
INSERT INTO Stud(reg_no,name,department,year)VALUES
(66,'Ka','IT',2),
(11,'Vi','CSE',3),
(22,'Ya','AI&DS',4),
(33,'Ss','CY',1);
UPDATE Stud
SET name='sdf',
department='BSc',
year=3 WHERE reg_no=33;
INSERT INTO Stud(reg_no,name,department,year)
VALUES (145,'cwsas','MSC CS',2);
SELECT * FROM Stud;

ALTER TABLE Stud
ADD phone_num VARCHAR(13);

UPDATE Stud SET phone_num = '9988776655' WHERE reg_no = 11;
UPDATE Stud SET phone_num = '9966774456' WHERE reg_no = 22;
UPDATE Stud SET phone_num = '9966893246' WHERE reg_no = 33;
UPDATE Stud SET phone_num = '6543774456' WHERE reg_no = 66;
UPDATE Stud SET phone_num = '96654ff456' WHERE reg_no = 145;

SELECT COUNT(*) AS tot_Student FROM Stud;
SELECT MAX(year) AS max_yr FROM Stud;
SELECT MIN(year) AS min_yr FROM Stud;	
SELECT AVG(year) AS avg_yr FROM Stud;
SELECT department,COUNT(*) AS dep_co FROM Stud GROUP BY department;
SELECT * FROM Stud
ORDER BY year ASC;
SELECT * FROM stud
ORDER BY name;
SELECT * FROM Stud
ORDER BY department DESC;
SELECT UPPER(department) AS dep_upr FROM Stud;
SELECT UPPER(name) AS name_up FROM Stud;
SELECT LOWER(name) AS name_up FROM Stud;
SELECT LEFT(name,2) AS srt FROM stud;
SELECT name,LENGTH(name) AS name_In FROM Stud;
SELECT CONCAT(name,'-',department) AS combine FROM Stud;

SELECT name,year,year + 1 AS nx_yr FROM Stud;
SELECT reg_no,MOD(reg_no,2) AS odr FROM Stud;
ALTER TABLE Stud
ADD Datr_Details DATE;

SELECT * FROM Stud;

UPDATE Stud SET Datr_Details='2018-05-27' WHERE reg_no=145;
SELECT CURDATE();
SELECT CURTIME();
SELECT reg_no,name,year(Datr_Details) AS yr FROM Stud;