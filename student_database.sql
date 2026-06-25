CREATE DATABASE StudentDB;

USE StudentDB;
CREATE TABLE Department
(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
INSERT INTO Department VALUES
(1,'Computer Science'),
(2,'Information Technology'),
(3,'Mechanical'),
(4,'Civil');
CREATE TABLE Students
(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    address VARCHAR(200),
    phone VARCHAR(15),
    email VARCHAR(100),
    dept_id INT,

    FOREIGN KEY(dept_id)
    REFERENCES Department(dept_id)
);
INSERT INTO Students VALUES
(101,'Rahul Sharma','Indore','9876543210','rahul@gmail.com',1),

(102,'Priya Singh','Bhopal','9876543211','priya@gmail.com',2),

(103,'Amit Verma','Ujjain','9876543212','amit@gmail.com',1);
CREATE TABLE Attendance
(
    attendance_id INT PRIMARY KEY,
    student_id INT,
    total_classes INT,
    attended_classes INT,

    FOREIGN KEY(student_id)
    REFERENCES Students(student_id)
);
INSERT INTO Attendance VALUES
(1,101,100,90),
(2,102,100,85),
(3,103,100,95);
CREATE TABLE Performance
(
    performance_id INT PRIMARY KEY,
    student_id INT,
    subject_name VARCHAR(50),
    marks INT,

    FOREIGN KEY(student_id)
    REFERENCES Students(student_id)
);
INSERT INTO Performance VALUES
(1,101,'DBMS',88),
(2,101,'C++',91),
(3,102,'DBMS',76),
(4,103,'C++',95);
INSERT INTO Students
VALUES
(104,'Neha Patel',
'Indore',
'9876543213',
'neha@gmail.com',
2);
SELECT * FROM Students;
UPDATE Students
SET address='Dewas'
WHERE student_id=101;
DELETE FROM Students
WHERE student_id=104;
DELIMITER //

CREATE PROCEDURE AddStudent(
IN sid INT,
IN sname VARCHAR(100),
IN saddress VARCHAR(200),
IN sphone VARCHAR(15),
IN semail VARCHAR(100),
IN dept INT
)
BEGIN

INSERT INTO Students
VALUES
(sid,sname,saddress,sphone,semail,dept);

END //

DELIMITER ;
CALL AddStudent(
105,
'Karan',
'Indore',
'9999999999',
'karan@gmail.com',
1
);
SELECT
s.student_id,
s.student_name,
d.dept_name
FROM Students s
JOIN Department d
ON s.dept_id=d.dept_id;
SELECT
student_id,
(attended_classes*100.0/total_classes)
AS Attendance_Percentage
FROM Attendance;
SELECT
student_id,
AVG(marks) AS AverageMarks
FROM Performance
GROUP BY student_id
ORDER BY AverageMarks DESC;