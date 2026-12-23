-- UNIT 5 PART A: Hospital Management System using MySQL
-- Student: Aditya Mohan | ERP: RU-25-10087
-- Target: MySQL 8.0.16+

CREATE DATABASE IF NOT EXISTS hospital_management_aditya;
USE hospital_management_aditya;

DROP TRIGGER IF EXISTS trg_appointment_audit_after_insert;
DROP PROCEDURE IF EXISTS InsertPatient;
DROP PROCEDURE IF EXISTS GetAppointmentDetails;
DROP TABLE IF EXISTS Appointment_Audit;
DROP TABLE IF EXISTS Appointment;
DROP TABLE IF EXISTS Doctor;
DROP TABLE IF EXISTS Patient;

CREATE TABLE Patient (
    Patient_ID   INT PRIMARY KEY,
    Patient_Name VARCHAR(100) NOT NULL,
    Age          TINYINT UNSIGNED NOT NULL,
    Gender       VARCHAR(20) NOT NULL,
    CONSTRAINT chk_patient_age CHECK (Age <= 120)
) ENGINE=InnoDB;

CREATE TABLE Doctor (
    Doctor_ID     INT PRIMARY KEY,
    Doctor_Name   VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Appointment (
    Appointment_ID   INT PRIMARY KEY,
    Patient_ID       INT NOT NULL,
    Doctor_ID        INT NOT NULL,
    Appointment_Date DATETIME NOT NULL,
    CONSTRAINT fk_appointment_patient FOREIGN KEY (Patient_ID)
        REFERENCES Patient(Patient_ID) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_appointment_doctor FOREIGN KEY (Doctor_ID)
        REFERENCES Doctor(Doctor_ID) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE Appointment_Audit (
    Audit_ID        BIGINT AUTO_INCREMENT PRIMARY KEY,
    Appointment_ID INT NOT NULL,
    Patient_ID      INT NOT NULL,
    Doctor_ID       INT NOT NULL,
    Action_Name     VARCHAR(20) NOT NULL,
    Action_Time     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO Patient VALUES
(1, 'Aarav Sharma', 21, 'Male'),
(2, 'Diya Verma', 22, 'Female'),
(3, 'Kabir Singh', 35, 'Male'),
(4, 'Meera Patel', 29, 'Female'),
(5, 'Rohan Gupta', 41, 'Male');

INSERT INTO Doctor VALUES
(101, 'Dr. Neha Rao', 'Cardiology'),
(102, 'Dr. Arjun Das', 'Neurology'),
(103, 'Dr. Sana Khan', 'Dermatology'),
(104, 'Dr. Vivek Jain', 'Orthopedics'),
(105, 'Dr. Pooja Mehta', 'Pediatrics');

DELIMITER //
CREATE PROCEDURE InsertPatient(
    IN p_Patient_ID INT,
    IN p_Patient_Name VARCHAR(100),
    IN p_Age TINYINT UNSIGNED,
    IN p_Gender VARCHAR(20)
)
BEGIN
    INSERT INTO Patient (Patient_ID, Patient_Name, Age, Gender)
    VALUES (p_Patient_ID, p_Patient_Name, p_Age, p_Gender);
END //

CREATE PROCEDURE GetAppointmentDetails()
BEGIN
    SELECT a.Appointment_ID, p.Patient_Name, d.Doctor_Name,
           d.Specialization, a.Appointment_Date
    FROM Appointment AS a
    JOIN Patient AS p ON p.Patient_ID = a.Patient_ID
    JOIN Doctor AS d ON d.Doctor_ID = a.Doctor_ID
    ORDER BY a.Appointment_Date;
END //

CREATE TRIGGER trg_appointment_audit_after_insert
AFTER INSERT ON Appointment
FOR EACH ROW
BEGIN
    INSERT INTO Appointment_Audit
        (Appointment_ID, Patient_ID, Doctor_ID, Action_Name)
    VALUES
        (NEW.Appointment_ID, NEW.Patient_ID, NEW.Doctor_ID, 'INSERT');
END //
DELIMITER ;

-- Stored procedure call demonstration. Creates a sixth sample patient.
CALL InsertPatient(6, 'Ananya Das', 26, 'Female');
SELECT * FROM Patient ORDER BY Patient_ID;

-- New appointment automatically creates a corresponding audit record.
INSERT INTO Appointment VALUES
(1001, 1, 101, '2026-12-22 10:00:00'),
(1002, 2, 103, '2026-12-22 11:00:00'),
(1003, 3, 102, '2026-12-23 09:30:00'),
(1004, 4, 104, '2026-12-23 12:00:00'),
(1005, 5, 105, '2026-12-24 14:00:00');

CALL GetAppointmentDetails();
SELECT * FROM Appointment_Audit ORDER BY Audit_ID;

-- DCL: run with a MySQL administrator account. Change this example password.
CREATE USER IF NOT EXISTS 'hospital_clerk'@'localhost'
    IDENTIFIED BY 'ChangeMe_Hospital_123!';
GRANT SELECT, INSERT ON hospital_management_aditya.Patient
    TO 'hospital_clerk'@'localhost';
GRANT SELECT ON hospital_management_aditya.Doctor
    TO 'hospital_clerk'@'localhost';
GRANT SELECT, INSERT ON hospital_management_aditya.Appointment
    TO 'hospital_clerk'@'localhost';
SHOW GRANTS FOR 'hospital_clerk'@'localhost';
REVOKE INSERT ON hospital_management_aditya.Appointment
    FROM 'hospital_clerk'@'localhost';
SHOW GRANTS FOR 'hospital_clerk'@'localhost';

-- BACKUP AND RECOVERY (run these commands in your system terminal, not SQL editor):
-- Backup:
-- mysqldump -u root -p hospital_management_aditya > hospital_management_backup.sql
-- Restore into the same database (create the database first if it does not exist):
-- mysql -u root -p hospital_management_aditya < hospital_management_backup.sql
-- A backup is a separate dump file; test restoration on a non-production database.
