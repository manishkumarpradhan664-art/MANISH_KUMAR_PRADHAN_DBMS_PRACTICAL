# Unit 5 - Database Programming, Security and Modern Database Applications

## Practical 5: Hospital Management System Using MySQL and MongoDB

### Part A - MySQL

The MySQL implementation creates:

- `Patient(Patient_ID PK, Patient_Name, Age, Gender)`
- `Doctor(Doctor_ID PK, Doctor_Name, Specialization)`
- `Appointment(Appointment_ID PK, Patient_ID FK, Doctor_ID FK, Appointment_Date)`
- `Appointment_Audit(Audit_ID PK, Appointment_ID, Patient_ID, Doctor_ID, Action_Name, Action_Time)`

The script includes two stored procedures:

- `InsertPatient(...)` inserts patient details.
- `GetAppointmentDetails()` returns appointment, patient, and doctor information.

The `AFTER INSERT` trigger `trg_appointment_audit_after_insert` writes a row to `Appointment_Audit` whenever an appointment is inserted.

The DCL section creates a sample clerk account, grants limited access, and revokes the appointment INSERT privilege. Run it only with an account that has permission to manage users and privileges. Change the example password before any real use.

**Backup and recovery:** Run the following from a system terminal:

```bash
mysqldump -u root -p hospital_management_aditya > hospital_management_backup.sql
mysql -u root -p hospital_management_aditya < hospital_management_backup.sql
```

The first command exports the database to a SQL dump. The second imports the dump into the target database. A backup should be stored safely and restoration should be tested on a separate database before relying on it.

### Part B - MongoDB

The `mongodb/hospital_db.js` script creates database `HospitalDB` and collections `patients`, `doctors`, and `appointments`. It inserts at least five documents in each collection and demonstrates:

- `find()` for reading patient documents.
- `updateOne()` to update a patient's city.
- `deleteOne()` on a temporary demonstration patient.
- `aggregate()` with `$lookup`, `$unwind`, `$project`, and `$sort` to combine appointment, patient, and doctor details.

### Advantages of NoSQL databases over relational databases

- Flexible document structures can store records whose attributes vary.
- Nested documents and arrays can represent related data naturally in some applications.
- Horizontal scaling and distributed deployment are supported by many NoSQL systems.
- Document-oriented queries can be convenient when an application reads whole objects together.
- Schema flexibility can make iterative development easier.

NoSQL is not automatically better for every workload. Relational databases remain strong for structured data, joins, declarative constraints, and transactions requiring relational consistency. The suitable choice depends on the application's data and access patterns.

### Execution

1. Run `mysql/hospital_management.sql` in MySQL 8.0+.
2. Start MongoDB and run `mongosh < mongodb/hospital_db.js`.
3. Capture stored procedure output, audit rows, privilege output, MongoDB documents, update/delete results, and aggregation results.
