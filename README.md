# DBMS Practical Assignment

**Student Name:** Aditya Mohan  
**ERP:** RU-25-10087  
**Submission:** One practical from each of the five DBMS units

This repository contains five unit-wise practicals. MySQL scripts target **MySQL 8.0.16+**; the MongoDB script targets **mongosh with MongoDB 6.0+**. Each unit has its own instructions, scripts, and (where required) ER diagram files.

## Repository structure

```text
DBMS_Practical_Aditya_Mohan_RU-25-10087/
├── README.md
├── .gitignore
├── Unit-1_Introduction_to_DBMS/
│   ├── sql/college_database.sql
│   ├── diagrams/college_erd.mmd
│   ├── diagrams/college_erd.dot
│   ├── diagrams/college_erd.svg
│   ├── diagrams/college_erd.png
│   └── screenshots/README.md
├── Unit-2_ER_and_Relational_Model/
│   ├── sql/library_database.sql
│   ├── diagrams/library_erd.mmd
│   ├── diagrams/library_erd.dot
│   ├── diagrams/library_erd.svg
│   ├── diagrams/library_erd.png
│   └── screenshots/README.md
├── Unit-3_SQL_Programming/
│   ├── sql/student_result_management.sql
│   └── screenshots/README.md
├── Unit-4_Normalization_and_Transactions/
│   ├── sql/online_shopping_3nf.sql
│   ├── diagrams/normalization_flow.mmd
│   └── screenshots/README.md
└── Unit-5_Database_Programming_Security_MongoDB/
    ├── mysql/hospital_management.sql
    ├── mongodb/hospital_db.js
    └── screenshots/README.md
```

## Software required

- MySQL Server 8.0.16 or later and MySQL Workbench / command-line client.
- MongoDB Server 6.0 or later and `mongosh` (only for Unit 5 Part B).
- A browser or Markdown editor that supports Mermaid to view `.mmd` diagrams. PNG and SVG versions are also included for the first two ER diagrams.

## How to run the MySQL practicals

Open MySQL Workbench, connect to your local MySQL server, open the relevant `.sql` file, and execute it. Alternatively, from a terminal run:

```bash
mysql -u root -p < Unit-1_Introduction_to_DBMS/sql/college_database.sql
mysql -u root -p < Unit-2_ER_and_Relational_Model/sql/library_database.sql
mysql -u root -p < Unit-3_SQL_Programming/sql/student_result_management.sql
mysql -u root -p < Unit-4_Normalization_and_Transactions/sql/online_shopping_3nf.sql
mysql -u root -p < Unit-5_Database_Programming_Security_MongoDB/mysql/hospital_management.sql
```

Run one script at a time. The scripts create their own databases and use distinct names, so the practicals do not share tables.

**Important:** The Unit 3 and Unit 5 scripts include user-management statements (`CREATE USER`, `GRANT`, and `REVOKE`). Run those statements using an account with suitable administrative privileges. Change the example passwords before using the accounts on a real system.

## How to run the MongoDB practical (Unit 5 Part B)

Make sure MongoDB is running, then execute:

```bash
mongosh < Unit-5_Database_Programming_Security_MongoDB/mongodb/hospital_db.js
```

The script selects/creates `HospitalDB`, creates three collections, inserts five documents into each, and demonstrates find, update, delete, and aggregation.

## Screenshots to add before submission

For each unit, open that unit's `screenshots/README.md`. Capture the actual execution in MySQL Workbench / terminal / mongosh and save the images using the suggested filenames. Do not use code-editor screenshots alone: include the executed command and its result grid or terminal output. The screenshot folders contain instructions, not fabricated execution evidence.

## GitHub submission

1. Create a new **public** GitHub repository named `DBMS-Practical-Aditya-Mohan-RU-25-10087` (or another name accepted by your instructor).
2. Open Terminal in this project folder and run:

```bash
git init
git add .
git commit -m "Add DBMS practical assignment unit-wise"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/DBMS-Practical-Aditya-Mohan-RU-25-10087.git
git push -u origin main
```

3. Replace `YOUR-USERNAME` with your GitHub username.
4. Submit the repository URL to your instructor after adding the screenshots.

## Notes

- The scripts are prepared as teaching/demo exercises. Review the comments before running them on a database that contains important data.
- The SQL files include sample records and demonstration updates/deletes. In Unit 3, the delete demo removes only a separately inserted demonstration row.
- In Unit 4, the stock update is part of a sample purchase transaction. Read the comments around the `COMMIT`, `ROLLBACK`, and `SAVEPOINT` demonstrations.
- Database backup examples are provided in Unit 5. A backup file is created only when you run the `mysqldump` command on your own system.
