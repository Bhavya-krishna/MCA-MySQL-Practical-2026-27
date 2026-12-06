/*
--------------------------------------------------
Course       : MySQL Practical
Session      : Day 01 - MySQL Basics
Topic        : CityCare Hospital Database Design
Purpose      : Creates a hospital database with Department, Doctor,
               Patient, and Appointment tables.
Author       : Ajay M Mathew
Date         : 06-12-2026
--------------------------------------------------
Tables Created:
1. department
2. doctor
3. patient
4. appointment

Constraints Demonstrated:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. FOREIGN KEY
6. CHECK
7. DEFAULT

The final section contains intentional test INSERT statements.
Read the comments before executing those statements.
--------------------------------------------------
*/

CREATE DATABASE citycare_db;

USE citycare_db;

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,
    CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_datetime DATETIME NOT NULL,
    appointment_status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id),
    CHECK (appointment_status IN ('Scheduled', 'Completed', 'Cancelled'))
);

-- Verify database tables and their structures.
SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

-- Insert valid department records.
INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);

-- Insert valid doctor records.
-- Both department IDs must already exist in the department table.
INSERT INTO doctor
(registration_number, full_name, specialization, email, department_id)
VALUES
('MED1001', 'Dr. Arun Kumar', 'Cardiologist', 'arun@citycare.com', 1),
('MED1002', 'Dr. Priya Nair', 'Pediatrician', 'priya@citycare.com', 2);

-- Insert valid patient records.
INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Menon', '1995-06-15', '9876543210', 'A+'),
('Anjali Sharma', '2000-09-20', '9876543211', 'O+');

-- Insert valid appointments.
-- appointment_status is omitted, so its DEFAULT value ('Scheduled') is used.
INSERT INTO appointment
(patient_id, doctor_id, appointment_datetime)
VALUES
(1, 1, '2026-12-10 10:00:00'),
(2, 2, '2026-12-11 11:30:00');

-- Display the inserted records.
SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;




-- TEST 1: EXPECTED FOREIGN KEY ERROR
-- Expected: Error 1452 (Cannot add or update a child row:
-- a foreign key constraint fails).
-- Reason: department_id 99 does not exist in department.
-- The doctor record cannot reference a non-existent department.
INSERT INTO doctor
(registration_number, full_name, specialization, email, department_id)
VALUES
('MED1003', 'Dr. Test Kumar', 'Neurologist', 'test@citycare.com', 99);


-- TEST 2: EXPECTED CHECK CONSTRAINT ERROR
-- Expected: Error 3819 (Check constraint is violated).
-- Reason: 'C+' is not included in the permitted blood_group values.
-- Valid values: A+, A-, B+, B-, AB+, AB-, O+, O-.
-- Note: CHECK constraints are enforced in MySQL 8.0.16 and later.
INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '1998-05-10', '9876543212', 'C+');


-- TEST 3: VALID INSERT, NO ERROR EXPECTED
-- Reason: All values satisfy the table constraints.
-- This statement should successfully insert Patient One.
INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Patient One', '1990-01-10', '9999999999', 'B+');


-- TEST 4: EXPECTED UNIQUE CONSTRAINT ERROR
-- Expected: Error 1062 (Duplicate entry for key 'phone_number').
-- Reason: The phone number '9999999999' was already inserted
-- for Patient One in TEST 3. The phone_number column is UNIQUE.
INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Patient Two', '1992-03-15', '9999999999', 'AB+');


-- TEST 5: EXPECTED NOT NULL CONSTRAINT ERROR
-- Expected in strict SQL mode: Error 1364
-- (Field 'full_name' doesn't have a default value).
-- Reason: full_name is defined as NOT NULL, but it is omitted
-- from this INSERT statement. No default value is defined.
-- In non-strict SQL mode, MySQL may apply an implicit default
-- instead of raising this error, so strict mode is recommended
-- when demonstrating NOT NULL constraints.
INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES
('MED1004', 'Dermatologist', 'missingname@citycare.com', 1);
