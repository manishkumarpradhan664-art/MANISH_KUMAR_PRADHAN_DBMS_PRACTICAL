# Unit 1 - Introduction to DBMS

## Practical 1: Design and Implementation of a College Database Using ER Model

### Objective
Design a college management database containing Department, Student, Faculty, Course, and Enrollment entities. Identify keys and relationships, map the ER model into relational tables, and explain the three-schema architecture.

### Entities, attributes, and keys

| Entity | Primary key | Important attributes | Foreign keys / constraints |
|---|---|---|---|
| Department | `Department_ID` | Department_Name, Office_Location | Department_Name is UNIQUE |
| Student | `Student_ID` | Student_Name, Email, Phone | Department_ID → Department; Email is UNIQUE |
| Faculty | `Faculty_ID` | Faculty_Name, Email, Designation | Department_ID → Department; Email is UNIQUE |
| Course | `Course_ID` | Course_Name, Credits | Department_ID → Department; Faculty_ID → Faculty |
| Enrollment | `Enrollment_ID` | Enrollment_Date, Grade | Student_ID → Student; Course_ID → Course; student/course pair is UNIQUE |

### Relationships and cardinality

- One Department can have many Students; each Student belongs to one Department (1:M).
- One Department can employ many Faculty members (1:M).
- One Department can offer many Courses (1:M).
- One Faculty member may teach multiple Courses; each Course has at most one assigned Faculty member (1:M in this design).
- A Student can enroll in many Courses, and a Course can have many Students. `Enrollment` resolves this M:N relationship into two 1:M relationships.

### ER diagram

See `diagrams/college_erd.png` or `diagrams/college_erd.svg`. The editable Mermaid version is `diagrams/college_erd.mmd`.

### Relational schema

```text
DEPARTMENT(Department_ID PK, Department_Name UNIQUE, Office_Location)
STUDENT(Student_ID PK, Student_Name, Email UNIQUE, Phone, Department_ID FK)
FACULTY(Faculty_ID PK, Faculty_Name, Email UNIQUE, Designation, Department_ID FK)
COURSE(Course_ID PK, Course_Name, Credits, Department_ID FK, Faculty_ID FK)
ENROLLMENT(Enrollment_ID PK, Student_ID FK, Course_ID FK, Enrollment_Date, Grade,
           UNIQUE(Student_ID, Course_ID))
```

### Three-schema architecture

1. **External level (user views):** Different users see only the data needed for their work. For example, a student view could show that student's enrolled courses and grades, while an accounts/administration view could show department and faculty details.
2. **Conceptual level (logical schema):** The complete logical design is represented by the five related entities and their constraints: Department, Student, Faculty, Course, and Enrollment. It describes relationships without depending on physical storage.
3. **Internal level (physical schema):** MySQL stores table rows in data pages and uses primary-key, unique, and foreign-key indexes/structures to access and protect the records. Storage choices and indexes belong to this level.

The separation supports **data independence**: changes to physical storage need not change user views, and carefully managed logical changes can be hidden from some external views.

### Execution

Run `sql/college_database.sql`. The script creates the database, tables, constraints, sample rows, and verification queries.
