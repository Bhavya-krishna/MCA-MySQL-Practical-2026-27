# CityCare Hospital Database

**Course:** MySQL Practical  
**Session:** Day 01 - MySQL Basics  
**Topic:** CityCare Hospital Database Design  
**Author:** Bhavya Krishna N S  
**Date:** 06 December 2026

## 1. Project Overview

CityCare Hospital Database is a beginner-level MySQL practical exercise that demonstrates how to create a relational database for a hospital. It includes the design of four related tables, insertion of sample records, retrieval of data, and testing of common SQL constraints.

The database models the relationship between hospital departments, doctors, patients, and appointments.

## 2. Technologies Used

- MySQL Community Server 8.x
- MySQL Workbench (or MySQL Command-Line Client)
- SQL

> **Compatibility:** The `CHECK` constraints in this exercise are enforced by MySQL 8.0.16 and later. Use a recent MySQL 8.x release for the expected constraint-test results.

## 3. Database Structure

Database name: `citycare_db`

The database contains the following four tables:

| Table | Purpose |
|---|---|
| `department` | Stores hospital department names and floor numbers. |
| `doctor` | Stores doctor details and the department to which each doctor belongs. |
| `patient` | Stores patient details, date of birth, phone number, and blood group. |
| `appointment` | Stores appointment details and links each appointment to a patient and a doctor. |


### Table structure screenshots

The following screenshots show the columns, data types, keys, defaults, and other properties of each table in MySQL Workbench.

**Department table**

![Department table structure](screenshots/department_structure.png)

**Doctor table**

![Doctor table structure](screenshots/doctor_structure.png)

**Patient table**

![Patient table structure](screenshots/patient_structure.png)

**Appointment table**

![Appointment table structure](screenshots/appointment_structure.png)

### Table relationships

- One department can have multiple doctors.
- One patient can have multiple appointments.
- One doctor can have multiple appointments.
- Each appointment is associated with one patient and one doctor.

```text
department
    |
    | 1-to-many
    |
  doctor
    |
    | 1-to-many
    |
appointment
    |
    | many-to-1
    |
  patient
```

The diagram is a simplified view of the relationships. The actual foreign keys are:
- `doctor.department_id` -> `department.department_id`
- `appointment.patient_id` -> `patient.patient_id`
- `appointment.doctor_id` -> `doctor.doctor_id`

## 4. Constraints Demonstrated

| Constraint | Applied to | Purpose |
|---|---|---|
| `PRIMARY KEY` | All four tables | Uniquely identifies each record. |
| `AUTO_INCREMENT` | ID columns | Automatically generates the next ID. |
| `NOT NULL` | Required columns | Prevents required fields from being left empty. |
| `UNIQUE` | Department name, doctor registration number, doctor email, patient phone number | Prevents duplicate values. |
| `FOREIGN KEY` | Doctor and appointment tables | Maintains valid relationships between tables. |
| `CHECK` | Patient blood group and appointment status | Restricts values to the permitted set. |
| `DEFAULT` | `appointment_status` | Uses `Scheduled` when no status is supplied. |

### Allowed values

**Blood group:** `A+`, `A-`, `B+`, `B-`, `AB+`, `AB-`, `O+`, `O-`

**Appointment status:** `Scheduled`, `Completed`, `Cancelled`

## 5. Sample Data

The script inserts:

- 2 departments: Cardiology and Pediatrics
- 2 doctors: Dr. Arun Kumar and Dr. Priya Nair
- 2 initial patients: Rahul Menon and Anjali Sharma
- 2 appointments linked to the inserted patients and doctors

The appointment status is not explicitly supplied in the sample appointment INSERT. MySQL therefore uses the column's default value, `Scheduled`.

The constraint-testing section later inserts one additional valid patient, Patient One.


### Sample data screenshots

These screenshots show the records inserted into the four tables after the successful setup and sample-data statements were executed.

**Department records**

![Department records](screenshots/department_records.png)

**Doctor records**

![Doctor records](screenshots/doctor_records.png)

**Patient records**

![Patient records](screenshots/patient_records.png)

**Appointment records**

![Appointment records](screenshots/appointment_records.png)

## 6. Intentional Constraint Tests and Expected Results

The final section of the SQL file contains five test INSERT statements. These are included deliberately to demonstrate how MySQL responds when a constraint is violated.

| Test | Constraint tested | Expected result | Explanation |
|---|---|---|---|
| 1 | Foreign key | Error 1452 | Doctor is assigned to `department_id = 99`, which does not exist. |
| 2 | Check | Error 3819 | `C+` is not an allowed blood group. |
| 3 | No violation | Successful insertion | Patient One contains valid values and a unique phone number. |
| 4 | Unique | Error 1062 | Patient Two reuses Patient One's phone number, `9999999999`. |
| 5 | Not null | Error 1364 in strict mode | The required `full_name` column is omitted and has no default value. |

**Important notes:**

- Test 3 is expected to succeed. It creates the record that makes Test 4 fail.
- Test 5's expected error assumes MySQL strict SQL mode. In non-strict mode, MySQL may insert an implicit default value instead.
- Error messages can vary slightly in wording between MySQL versions, but the error codes above are the expected codes for the described violations.
- A failed INSERT does not normally undo earlier successful INSERT statements when using the usual autocommit behavior. Run the tests one at a time to observe each result clearly.

## 7. How to Execute

### Option A: MySQL Workbench

1. Open MySQL Workbench.
2. Connect to your local MySQL server.
3. Select **File -> Open SQL Script**.
4. Open `Session1_Scenario_26pmc119.sql`.
5. Execute the database creation, table creation, and valid sample-data statements.
6. Review the output and table data.
7. Execute the intentional test INSERT statements individually to observe the expected errors.


> **Execution tip:** If you run the entire script at once, an expected error may appear in the output. This is intentional. For a clearer practical demonstration, execute the setup and valid INSERT statements first, then run each test INSERT separately.

## 8. Useful Verification Queries

Run these queries after the successful setup and sample-data insertion:

```sql
USE citycare_db;

SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;
```

To inspect appointments together with patient and doctor names:

```sql
SELECT
    a.appointment_id,
    p.full_name AS patient_name,
    d.full_name AS doctor_name,
    a.appointment_datetime,
    a.appointment_status
FROM appointment AS a
JOIN patient AS p
    ON a.patient_id = p.patient_id
JOIN doctor AS d
    ON a.doctor_id = d.doctor_id;
```

## 9. Learning Outcomes

After completing this practical, a student should be able to:

1. Create and select a MySQL database.
2. Create relational tables with suitable data types.
3. Define primary keys and auto-increment columns.
4. Apply `NOT NULL` and `UNIQUE` constraints.
5. Establish relationships using foreign keys.
6. Restrict column values using `CHECK` constraints.
7. Apply default values to columns.
8. Insert and retrieve records.
9. Identify and understand common MySQL constraint errors.

## 10. Files

- `Session1_Scenario_26pmc119.sql` - Complete SQL script, including schema creation, sample data, verification queries, and commented intentional error tests.
- `README.md` - Project overview, database structure, screenshots, constraints, expected test results, and execution instructions.
- `screenshots/` - MySQL Workbench screenshots showing the structure and sample records of all four tables.

---

**End of README**
