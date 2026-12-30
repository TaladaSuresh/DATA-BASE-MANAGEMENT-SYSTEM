CREATE TABLE BOOK(
BookID INT,
Title VARCHAR(50),
Author VARCHAR(50),
Category VARCHAR(30),
Price DECIMAL(10,2)
);

CREATE TABLE MEMBER(
MemberID INT,
MemberName VARCHAR(50),
Phone VARCHAR(15)
);

CREATE TABLE ISSUE(
IssueID INT,
BookID INT,
MemberID INT,
IssueDate DATE
);

INSERT INTO BOOK VALUES
(101,'C Programming','Dennis Ritchie','Programming',500),
(102,'Python Basics','Guido Rossum','Programming',450),
(103,'DBMS','Korth','Database',600),
(104,'Computer Networks','Tanenbaum','Networking',700),
(105,'Cyber Security','William Stallings','Security',550);

INSERT INTO MEMBER VALUES
(1,'Suresh','9876543210'),
(2,'Rahul','9876543211'),
(3,'Priya','9876543212'),
(4,'Anitha','9876543213');

INSERT INTO ISSUE VALUES
(1,101,1,'2026-12-20'),
(2,102,2,'2026-12-21'),
(3,103,3,'2026-12-22'),
(4,104,1,'2026-12-23');

-- 1. Display book and member details using INNER JOIN
SELECT *
FROM BOOK B
INNER JOIN ISSUE I ON B.BookID=I.BookID
INNER JOIN MEMBER M ON I.MemberID=M.MemberID;

-- 2. Display all books including books never issued
SELECT B.*
FROM BOOK B
LEFT JOIN ISSUE I ON B.BookID=I.BookID;

-- 3. Display members who have borrowed books
SELECT DISTINCT M.*
FROM MEMBER M
INNER JOIN ISSUE I ON M.MemberID=I.MemberID;

-- 4. Display book title, member name and issue date
SELECT B.Title,M.MemberName,I.IssueDate
FROM BOOK B
INNER JOIN ISSUE I ON B.BookID=I.BookID
INNER JOIN MEMBER M ON I.MemberID=M.MemberID;
