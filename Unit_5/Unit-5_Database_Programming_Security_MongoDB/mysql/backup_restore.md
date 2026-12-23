# MySQL backup and recovery demonstration

Run these commands in macOS Terminal (or a terminal on your operating system), not in the SQL query editor. Ensure the MySQL command-line utilities are installed and the MySQL server is running.

## 1. Create a sample backup

From the project root:

```bash
mysqldump -u root -p hospital_management_aditya > hospital_management_backup.sql
```

Enter the MySQL password when prompted. This creates `hospital_management_backup.sql` in the current directory. Keep this backup file private if the database contains real information; this assignment uses fictional sample data.

## 2. Create a separate test database for recovery

```bash
mysql -u root -p -e "CREATE DATABASE hospital_management_restore_test;"
```

## 3. Restore the backup into the test database

```bash
mysql -u root -p hospital_management_restore_test < hospital_management_backup.sql
```

The dump created by the command above contains table and data statements without a `CREATE DATABASE` statement, so the target database must exist first.

## 4. Verify the recovered tables and records

```bash
mysql -u root -p -e "USE hospital_management_restore_test; SHOW TABLES; SELECT COUNT(*) AS patient_count FROM Patient; SELECT COUNT(*) AS appointment_count FROM Appointment;"
```

For a successful recovery, the tables should be listed and the counts should match the source database at the time of backup. Capture screenshots of the backup command and the verification output for the Unit 5 practical record.

> Do not overwrite a production database during practice. Restore to a separate test database first and confirm the recovered data.
