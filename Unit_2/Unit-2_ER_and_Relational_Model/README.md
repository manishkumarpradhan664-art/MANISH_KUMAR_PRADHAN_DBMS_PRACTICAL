# Unit 2 - Entity Relationship Model and Relational Model

## Practical 2: Library Management System

### Objective
Map the Student, Book, and Issue entities to relational tables, apply integrity constraints, and express common questions using relational algebra.

### Keys and integrity constraints

| Relation | Primary key | Candidate key(s) | Foreign key(s) |
|---|---|---|---|
| STUDENT | Student_ID | Student_ID | None |
| BOOK | Book_ID | Book_ID | None |
| ISSUE | Issue_ID | Issue_ID; the additional unique combination (Student_ID, Book_ID, Issue_Date) is an alternate candidate key in this design | Student_ID → STUDENT; Book_ID → BOOK |

A primary key is the selected candidate key that uniquely identifies each row. A foreign key ensures that every issue refers to an existing student and book. The additional UNIQUE constraint prevents duplicate issue records for the same student, book, and date.

### ER diagram and relational schema

See `diagrams/library_erd.png` or `diagrams/library_erd.svg`; the Mermaid source is `diagrams/library_erd.mmd`.

```text
STUDENT(Student_ID PK, Student_Name, Department)
BOOK(Book_ID PK, Book_Name, Author, Price)
ISSUE(Issue_ID PK, Student_ID FK, Book_ID FK, Issue_Date,
      UNIQUE(Student_ID, Book_ID, Issue_Date))
```

`STUDENT` and `BOOK` have an M:N relationship: a student may issue many books and a book may be issued many times. `ISSUE` is the associative relation that stores each issue event and its date.

### Relational algebra expressions

Let `S = STUDENT`, `B = BOOK`, and `I = ISSUE`.

1. **Display all students:**

   \[\pi_{Student\_ID, Student\_Name, Department}(S)\]

2. **Find students who have issued books:**

   \[\pi_{Student\_ID, Student\_Name, Department}(S \bowtie_{S.Student\_ID=I.Student\_ID} I)\]

3. **Display books costing more than ₹500:**

   \[\sigma_{Price>500}(B)\]

4. **Find students who issued a particular book** (for example, `Database System Concepts`):

   \[\pi_{Student\_ID, Student\_Name}(S \bowtie I \bowtie \sigma_{Book\_Name='Database\ System\ Concepts'}(B))\]

The SQL equivalents are included at the end of `sql/library_database.sql`.

### Selection, projection, and join

- **Selection (σ):** filters rows based on a condition. Example: `σ Price > 500 (BOOK)` returns only books whose price is above ₹500. SQL equivalent: `WHERE Price > 500`.
- **Projection (π):** chooses particular columns. Example: `π Student_ID, Student_Name (STUDENT)` returns only those two attributes. SQL equivalent: `SELECT Student_ID, Student_Name`.
- **Join (⋈):** combines related rows from two relations using a matching attribute. Example: joining STUDENT with ISSUE on Student_ID displays the student details alongside issue records. SQL equivalent: `JOIN ... ON ...`.

### Execution

Run `sql/library_database.sql` in MySQL 8.0+. It creates and populates the relations and then executes the SQL equivalents of the four algebra queries.
