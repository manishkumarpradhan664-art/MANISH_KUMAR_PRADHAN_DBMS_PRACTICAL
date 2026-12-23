-- UNIT 1: College Database using an ER model
-- Student: Aditya Mohan | ERP: RU-25-10087
-- Target: MySQL 8.0.16+

CREATE DATABASE IF NOT EXISTS college_management_aditya;
USE college_management_aditya;

-- Drop child tables before parent tables so the script can be rerun.
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Faculty;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
    Department_ID   INT PRIMARY KEY,
    Department_Name VARCHAR(80) NOT NULL UNIQUE,
    Office_Location VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE Student (
    Student_ID   INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email        VARCHAR(120) NOT NULL UNIQUE,
    Phone        VARCHAR(15),
    Department_ID INT NOT NULL,
    CONSTRAINT fk_student_department
        FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Faculty (
    Faculty_ID   INT PRIMARY KEY,
    Faculty_Name VARCHAR(100) NOT NULL,
    Email        VARCHAR(120) NOT NULL UNIQUE,
    Designation  VARCHAR(60),
    Department_ID INT NOT NULL,
    CONSTRAINT fk_faculty_department
        FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Course (
    Course_ID   INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Credits     TINYINT UNSIGNED NOT NULL,
    Department_ID INT NOT NULL,
    Faculty_ID  INT,
    CONSTRAINT chk_course_credits CHECK (Credits BETWEEN 1 AND 10),
    CONSTRAINT fk_course_department
        FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_course_faculty
        FOREIGN KEY (Faculty_ID) REFERENCES Faculty(Faculty_ID)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Enrollment resolves the many-to-many relationship between Student and Course.
CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID    INT NOT NULL,
    Course_ID     INT NOT NULL,
    Enrollment_Date DATE NOT NULL,
    Grade         CHAR(2),
    CONSTRAINT uq_student_course UNIQUE (Student_ID, Course_ID),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Sample data for demonstrating the relationships.
INSERT INTO Department VALUES
(10, 'Computer Science', 'Block A'),
(20, 'Mechanical Engineering', 'Block B'),
(30, 'Electronics', 'Block C');

INSERT INTO Student VALUES
(1001, 'Aarav Sharma', 'aarav@example.com', '9876500001', 10),
(1002, 'Diya Verma', 'diya@example.com', '9876500002', 10),
(1003, 'Kabir Singh', 'kabir@example.com', '9876500003', 20),
(1004, 'Meera Patel', 'meera@example.com', '9876500004', 30);

INSERT INTO Faculty VALUES
(501, 'Dr. Neha Rao', 'neha.rao@example.edu', 'Associate Professor', 10),
(502, 'Prof. Arjun Das', 'arjun.das@example.edu', 'Assistant Professor', 20),
(503, 'Dr. Sana Khan', 'sana.khan@example.edu', 'Professor', 30);

INSERT INTO Course VALUES
(701, 'Database Management Systems', 4, 10, 501),
(702, 'Data Structures', 4, 10, 501),
(703, 'Thermodynamics', 3, 20, 502),
(704, 'Digital Electronics', 3, 30, 503);

INSERT INTO Enrollment VALUES
(9001, 1001, 701, '2026-08-01', 'A'),
(9002, 1001, 702, '2026-08-01', 'A'),
(9003, 1002, 701, '2026-08-02', 'B+'),
(9004, 1003, 703, '2026-08-02', 'A'),
(9005, 1004, 704, '2026-08-03', 'B');

-- Verification queries (capture result grids for the practical record).
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Faculty;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- Example join: students enrolled in each course.
SELECT s.Student_Name, c.Course_Name, e.Enrollment_Date, e.Grade
FROM Enrollment AS e
JOIN Student AS s ON s.Student_ID = e.Student_ID
JOIN Course AS c ON c.Course_ID = e.Course_ID
ORDER BY s.Student_ID, c.Course_ID;
