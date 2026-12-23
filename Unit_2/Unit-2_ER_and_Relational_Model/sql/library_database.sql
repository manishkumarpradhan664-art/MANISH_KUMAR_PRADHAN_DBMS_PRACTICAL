-- UNIT 2: Library Management System - ER to relational mapping and relational algebra
-- Student: Aditya Mohan | ERP: RU-25-10087
-- Target: MySQL 8.0.16+

CREATE DATABASE IF NOT EXISTS library_management_aditya;
USE library_management_aditya;

DROP TABLE IF EXISTS Issue;
DROP TABLE IF EXISTS Book;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    Student_ID   INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Department   VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Book (
    Book_ID   INT PRIMARY KEY,
    Book_Name VARCHAR(150) NOT NULL,
    Author    VARCHAR(100) NOT NULL,
    Price     DECIMAL(8,2) NOT NULL,
    CONSTRAINT chk_book_price CHECK (Price >= 0)
) ENGINE=InnoDB;

CREATE TABLE Issue (
    Issue_ID   INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Book_ID    INT NOT NULL,
    Issue_Date DATE NOT NULL,
    -- A student cannot create two identical issue records for the same book on one date.
    CONSTRAINT uq_issue_student_book_date UNIQUE (Student_ID, Book_ID, Issue_Date),
    CONSTRAINT fk_issue_student FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_issue_book FOREIGN KEY (Book_ID)
        REFERENCES Book(Book_ID) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO Student VALUES
(1, 'Aarav Sharma', 'CSE'),
(2, 'Diya Verma', 'IT'),
(3, 'Kabir Singh', 'Mechanical'),
(4, 'Meera Patel', 'CSE'),
(5, 'Rohan Gupta', 'ECE');

INSERT INTO Book VALUES
(101, 'Database System Concepts', 'Silberschatz', 650.00),
(102, 'Let Us C', 'Yashavant Kanetkar', 450.00),
(103, 'Computer Networks', 'Andrew Tanenbaum', 720.00),
(104, 'Clean Code', 'Robert C. Martin', 890.00),
(105, 'Operating System Concepts', 'Silberschatz', 520.00);

INSERT INTO Issue VALUES
(1001, 1, 101, '2026-09-01'),
(1002, 2, 102, '2026-09-02'),
(1003, 1, 103, '2026-09-04'),
(1004, 4, 104, '2026-09-05'),
(1005, 5, 101, '2026-09-07');

-- Verify the three relations.
SELECT * FROM Student;
SELECT * FROM Book;
SELECT * FROM Issue;

-- Relational algebra equivalent: all students (projection of every Student attribute).
SELECT Student_ID, Student_Name, Department FROM Student;

-- Students who have issued at least one book (JOIN + projection; DISTINCT removes repeats).
SELECT DISTINCT s.Student_ID, s.Student_Name, s.Department
FROM Student AS s
JOIN Issue AS i ON i.Student_ID = s.Student_ID;

-- Books costing more than Rs. 500 (selection).
SELECT * FROM Book WHERE Price > 500.00;

-- Find students who issued a particular book; change the title as needed.
SELECT DISTINCT s.Student_ID, s.Student_Name
FROM Student AS s
JOIN Issue AS i ON i.Student_ID = s.Student_ID
JOIN Book AS b ON b.Book_ID = i.Book_ID
WHERE b.Book_Name = 'Database System Concepts';
