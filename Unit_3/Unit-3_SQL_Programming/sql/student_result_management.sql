-- UNIT 3: Student Result Management System using SQL
-- Student: Aditya Mohan | ERP: RU-25-10087
-- Target: MySQL 8.0.16+

CREATE DATABASE IF NOT EXISTS student_result_aditya;
USE student_result_aditya;

DROP VIEW IF EXISTS Student_Result_View;
DROP TABLE IF EXISTS Result;
DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    Student_ID   INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Department   VARCHAR(80) NOT NULL,
    Semester     TINYINT UNSIGNED NOT NULL,
    CONSTRAINT chk_student_semester CHECK (Semester BETWEEN 1 AND 8)
) ENGINE=InnoDB;

CREATE TABLE Subject (
    Subject_ID   INT PRIMARY KEY,
    Subject_Name VARCHAR(100) NOT NULL UNIQUE,
    Credits      TINYINT UNSIGNED NOT NULL,
    CONSTRAINT chk_subject_credits CHECK (Credits BETWEEN 1 AND 10)
) ENGINE=InnoDB;

CREATE TABLE Result (
    Result_ID  INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Subject_ID INT NOT NULL,
    Marks      DECIMAL(5,2) NOT NULL,
    Grade      VARCHAR(2) NOT NULL,
    CONSTRAINT chk_result_marks CHECK (Marks BETWEEN 0 AND 100),
    CONSTRAINT fk_result_student FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_result_subject FOREIGN KEY (Subject_ID)
        REFERENCES Subject(Subject_ID) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT uq_student_subject UNIQUE (Student_ID, Subject_ID),
    INDEX idx_result_student_id (Student_ID)
) ENGINE=InnoDB;

-- DML: at least 10 students.
INSERT INTO Student VALUES
(1001, 'Aarav Sharma', 'CSE', 3),
(1002, 'Diya Verma', 'CSE', 3),
(1003, 'Kabir Singh', 'IT', 3),
(1004, 'Meera Patel', 'ECE', 3),
(1005, 'Rohan Gupta', 'CSE', 3),
(1006, 'Ananya Das', 'IT', 3),
(1007, 'Ishaan Roy', 'ECE', 3),
(1008, 'Sana Khan', 'CSE', 3),
(1009, 'Vivaan Jain', 'IT', 3),
(1010, 'Aditi Rao', 'ECE', 3);

INSERT INTO Subject VALUES
(201, 'Database Management Systems', 4),
(202, 'Data Structures', 4),
(203, 'Computer Networks', 3),
(204, 'Operating Systems', 4),
(205, 'Mathematics', 4);

-- Ten sample result rows, one for each student.
INSERT INTO Result VALUES
(3001, 1001, 201, 91, 'A+'),
(3002, 1002, 201, 84, 'A'),
(3003, 1003, 202, 78, 'B+'),
(3004, 1004, 203, 88, 'A'),
(3005, 1005, 204, 73, 'B'),
(3006, 1006, 202, 95, 'A+'),
(3007, 1007, 205, 69, 'C+'),
(3008, 1008, 203, 86, 'A'),
(3009, 1009, 204, 80, 'A'),
(3010, 1010, 205, 92, 'A+');

-- Basic SELECT queries.
SELECT * FROM Student;
SELECT * FROM Subject;
SELECT * FROM Result;
SELECT Student_ID, Student_Name, Department
FROM Student
WHERE Department = 'CSE'
ORDER BY Student_Name;

-- UPDATE demonstration: update one student's semester.
UPDATE Student SET Semester = 4 WHERE Student_ID = 1001;
SELECT * FROM Student WHERE Student_ID = 1001;

-- DELETE demonstration: delete only a temporary demonstration row.
INSERT INTO Student VALUES (1099, 'Temporary Demo Student', 'CSE', 1);
DELETE FROM Student WHERE Student_ID = 1099;
SELECT * FROM Student WHERE Student_ID = 1099; -- expected: zero rows

-- Aggregate functions.
SELECT COUNT(*) AS Total_Students FROM Student;
SELECT SUM(Marks) AS Sum_Of_Marks,
       AVG(Marks) AS Average_Marks,
       MAX(Marks) AS Maximum_Marks,
       MIN(Marks) AS Minimum_Marks
FROM Result;

-- GROUP BY and HAVING.
SELECT s.Department, ROUND(AVG(r.Marks), 2) AS Department_Average
FROM Student AS s
JOIN Result AS r ON r.Student_ID = s.Student_ID
GROUP BY s.Department
HAVING AVG(r.Marks) >= 75
ORDER BY Department_Average DESC;

-- VIEW: student, subject, marks and grade.
CREATE VIEW Student_Result_View AS
SELECT s.Student_ID, s.Student_Name, s.Department, s.Semester,
       sub.Subject_Name, r.Marks, r.Grade
FROM Student AS s
JOIN Result AS r ON r.Student_ID = s.Student_ID
JOIN Subject AS sub ON sub.Subject_ID = r.Subject_ID;

SELECT * FROM Student_Result_View ORDER BY Student_ID;

-- Explicit index requested by the practical. (Student_ID is also a foreign key.)
SHOW INDEX FROM Result;

-- JOIN demonstration.
SELECT s.Student_Name, sub.Subject_Name, r.Marks, r.Grade
FROM Student AS s
JOIN Result AS r ON r.Student_ID = s.Student_ID
JOIN Subject AS sub ON sub.Subject_ID = r.Subject_ID
ORDER BY s.Student_Name;

-- Nested query: students whose result marks are greater than the overall average.
SELECT Student_ID, Student_Name
FROM Student
WHERE Student_ID IN (
    SELECT Student_ID FROM Result
    WHERE Marks > (SELECT AVG(Marks) FROM Result)
);

-- TCL demonstration. The update is rolled back, so sample data is preserved.
START TRANSACTION;
UPDATE Result SET Marks = Marks + 1 WHERE Result_ID = 3001;
SAVEPOINT after_marks_update;
UPDATE Result SET Grade = 'A+' WHERE Result_ID = 3002;
ROLLBACK TO SAVEPOINT after_marks_update;
ROLLBACK;
SELECT * FROM Result WHERE Result_ID IN (3001, 3002);

-- DCL demonstration (requires an account with CREATE USER / GRANT privileges).
-- Change the sample password before use on a real system.
CREATE USER IF NOT EXISTS 'result_viewer'@'localhost' IDENTIFIED BY 'ChangeMe_Result_123!';
GRANT SELECT ON student_result_aditya.* TO 'result_viewer'@'localhost';
SHOW GRANTS FOR 'result_viewer'@'localhost';
REVOKE SELECT ON student_result_aditya.* FROM 'result_viewer'@'localhost';
SHOW GRANTS FOR 'result_viewer'@'localhost';

-- DDL commands demonstrated above: CREATE DATABASE, CREATE TABLE, CREATE VIEW.
-- DML commands demonstrated above: INSERT, SELECT, UPDATE, DELETE.
-- DCL commands demonstrated above: CREATE USER, GRANT, REVOKE.
-- TCL commands demonstrated above: START TRANSACTION, SAVEPOINT, ROLLBACK.
