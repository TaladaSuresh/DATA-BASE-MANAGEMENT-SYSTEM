CREATE TABLE FACULTY(
FacNo INT,
FacName VARCHAR(50),
Gender VARCHAR(10),
DOB DATE,
DOJ DATE,
Salary DECIMAL(10,2),
DeptNo INT
);

INSERT INTO FACULTY VALUES
(1,'Ravi','Male','1980-05-12','2010-06-10',60000,101),
(2,'Anitha','Female','1985-08-20','2012-07-15',55000,102),
(3,'Kumar','Male','1975-03-15','2008-04-12',75000,101),
(4,'Priya','Female','1990-11-25','2015-08-20',45000,103),
(5,'Suresh','Male','1970-01-10','2005-06-01',80000,101),
(6,'Divya','Female','1988-07-18','2014-09-10',50000,102),
(7,'Arun','Male','1982-09-05','2011-05-15',65000,101),
(8,'Meena','Female','1978-12-30','2009-07-20',70000,101),
(9,'Rahul','Male','1992-04-14','2018-06-10',40000,103),
(10,'Geetha','Female','1983-06-22','2013-08-15',58000,102);

-- 1. Ascending order of name
SELECT *
FROM FACULTY
ORDER BY FacName ASC;

-- 2. Descending order of salary
SELECT *
FROM FACULTY
ORDER BY Salary DESC;

-- 3. Number of faculty in each department
SELECT DeptNo, COUNT(*) AS TotalFaculty
FROM FACULTY
GROUP BY DeptNo;

-- 4. Departments having more than three faculty
SELECT DeptNo, COUNT(*) AS TotalFaculty
FROM FACULTY
GROUP BY DeptNo
HAVING COUNT(*) > 3;

-- 5. Oldest faculty member
SELECT *
FROM FACULTY
WHERE DOB = (SELECT MIN(DOB) FROM FACULTY);
