# Unit 3 - SQL Programming

## Practical 3: Student Result Management System Using SQL

### Objective
Create and manage student, subject, and result data using DDL, DML, constraints, aggregate functions, grouping, views, indexes, joins, nested queries, DCL, and TCL.

### Tables and constraints

- `Student(Student_ID PK, Student_Name NOT NULL, Department NOT NULL, Semester NOT NULL)`
- `Subject(Subject_ID PK, Subject_Name NOT NULL UNIQUE, Credits NOT NULL)`
- `Result(Result_ID PK, Student_ID FK, Subject_ID FK, Marks NOT NULL, Grade NOT NULL, UNIQUE(Student_ID, Subject_ID))`

`Result.Student_ID` references Student and `Result.Subject_ID` references Subject. `Subject_Name` is UNIQUE to demonstrate the UNIQUE constraint. `idx_result_student_id` is an explicit index on `Result.Student_ID` (a primary key is already indexed automatically, so this is the useful FK-side index).

### SQL concepts demonstrated

| Requirement | Where to find it in the SQL file |
|---|---|
| DDL | CREATE DATABASE, CREATE TABLE, CREATE VIEW |
| DML | INSERT, SELECT, UPDATE, DELETE |
| 10 students | Student INSERT block |
| Primary / foreign / unique / not-null constraints | Three CREATE TABLE blocks |
| Aggregate functions | COUNT, SUM, AVG, MAX, MIN query block |
| GROUP BY / HAVING / ORDER BY | Department average query |
| VIEW | `Student_Result_View` |
| INDEX | `idx_result_student_id` and `SHOW INDEX` |
| JOIN | Student-Result-Subject query |
| Nested query | Students above the overall average |
| DCL | CREATE USER, GRANT, SHOW GRANTS, REVOKE |
| TCL | START TRANSACTION, SAVEPOINT, ROLLBACK TO SAVEPOINT, ROLLBACK |

### DCL and TCL explanation

- **DCL (Data Control Language)** controls access to database objects. `GRANT` gives a privilege, while `REVOKE` removes it. The example creates a read-only account and then revokes the SELECT privilege to demonstrate both commands.
- **TCL (Transaction Control Language)** manages transaction boundaries. `START TRANSACTION` begins a transaction, `SAVEPOINT` marks a point inside it, `ROLLBACK TO SAVEPOINT` undoes later changes, and `ROLLBACK` cancels the remaining transaction changes. The demonstration is rolled back to preserve the sample results.

### Execution

Run `sql/student_result_management.sql` in MySQL 8.0+. The DCL section requires administrative privileges; an instructor-managed database account may not be allowed to create users or grant privileges. In that case, execute the DCL block separately using an admin account and capture the permission message if access is denied.
