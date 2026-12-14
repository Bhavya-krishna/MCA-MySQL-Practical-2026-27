# Day 01 – MySQL INSERT Operations

## Practical Overview

This practical demonstrates how to create a student management database, define tables with primary and foreign key constraints, insert sample records, and retrieve the stored data using `SELECT` statements.

**Database:** `StudentManagement`  
**SQL File:** `Day-01-Insert.sql`  
**DBMS:** MySQL

## Objectives

- Create a database named `StudentManagement`.
- Create four tables: `Students`, `TrainingPrograms`, `Registrations`, and `ScholarshipStudents`.
- Define primary keys for uniquely identifying records.
- Establish foreign key relationships between registrations, students, and training programmes.
- Insert sample records with varied departments, cities, CGPAs, programme fees, and registration statuses.
- Verify the inserted records using `SELECT` queries.

## Database and Table Structure

### 1. Students

Stores student details.

| Column | Description |
|---|---|
| `StudentID` | Unique student identifier (Primary Key) |
| `StudentName` | Student's name |
| `Gender` | Student's gender |
| `Department` | Academic department |
| `Semester` | Current semester |
| `CGPA` | Cumulative Grade Point Average |
| `City` | Student's city |

**Records inserted:** 10 students.

### 2. TrainingPrograms

Stores the available training programmes.

| Column | Description |
|---|---|
| `ProgramID` | Unique programme identifier (Primary Key) |
| `ProgramName` | Name of the programme |
| `Trainer` | Name of the trainer |
| `Fee` | Programme fee |
| `Duration` | Programme duration |

**Records inserted:** 5 training programmes.

### 3. Registrations

Stores students' registrations for training programmes.

| Column | Description |
|---|---|
| `RegistrationID` | Unique registration identifier (Primary Key) |
| `StudentID` | References `Students.StudentID` (Foreign Key) |
| `ProgramID` | References `TrainingPrograms.ProgramID` (Foreign Key) |
| `RegistrationDate` | Date of registration |
| `Status` | Registration status |
| `Score` | Score obtained; `NULL` where no score is recorded |

**Records inserted:** 12 registrations.

The `Registrations` table connects `Students` and `TrainingPrograms`. Its foreign keys ensure that each registration refers to an existing student and an existing programme.

### 4. ScholarshipStudents

Stores details of students included in the scholarship list.

| Column | Description |
|---|---|
| `StudentID` | Student identifier (Primary Key in this table) |
| `StudentName` | Student's name |
| `Department` | Academic department |
| `CGPA` | Student's CGPA |

**Records inserted:** 4 scholarship student records.

> Note: In this SQL script, `ScholarshipStudents.StudentID` is defined as a primary key. No foreign key constraint is declared for this table.

## Relationships

```text
Students
  |
  | StudentID (Primary Key)
  |
  +--------------------------+
                             |
                    Registrations
                             |
  +--------------------------+
  |
  | ProgramID (Primary Key)
  |
TrainingPrograms

ScholarshipStudents
  (Separate scholarship records table)
```

- One student can have multiple registrations.
- One training programme can have multiple registrations.
- Each registration refers to one existing student and one existing training programme.
- `ScholarshipStudents` stores a separate set of scholarship records.

## Data Inserted

| Table | Number of records |
|---|---:|
| `Students` | 10 |
| `TrainingPrograms` | 5 |
| `Registrations` | 12 |
| `ScholarshipStudents` | 4 |
| **Total** | **31** |

### Registration Status Distribution

The registration records contain three different statuses:

| Status | Number of registrations |
|---|---:|
| `Registered` | 3 |
| `Completed` | 7 |
| `Cancelled` | 2 |
| **Total** | **12** |

The data also includes different departments, cities, CGPAs, programme fees, and registration dates. Completed registrations have sample scores, while registrations without a recorded score use `NULL`.

## Verification Queries

The following queries retrieve all records from the four tables:

```sql
SELECT * FROM Students;

SELECT * FROM TrainingPrograms;

SELECT * FROM Registrations;

SELECT * FROM ScholarshipStudents;
```

To check the number of registrations under each status:

```sql
SELECT Status, COUNT(*) AS TotalRegistrations
FROM Registrations
GROUP BY Status;
```

## Execution Screenshots

The following screenshots show the result grids after executing the SQL statements in MySQL Workbench.

<table>
  <tr>
    <td width="50%" align="center">
      <strong>1. Students Table</strong><br>
      <img src="screenshots/01-students.png" width="100%" alt="Students table result grid">
    </td>
    <td width="50%" align="center">
      <strong>2. TrainingPrograms Table</strong><br>
      <img src="screenshots/02-training-programs.png" width="100%" alt="Training programs table result grid">
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <strong>3. Registrations Table</strong><br>
      <img src="screenshots/03-registrations.png" width="100%" alt="Registrations table result grid">
    </td>
    <td width="50%" align="center">
      <strong>4. ScholarshipStudents Table</strong><br>
      <img src="screenshots/04-scholarship-students.png" width="100%" alt="Scholarship students table result grid">
    </td>
  </tr>
</table>

## How to Execute

1. Open MySQL Workbench.
2. Open `Day-01-Insert.sql`.
3. Execute the script.
4. Run the verification queries.
5. Check the result grids against the screenshots above.

## Conclusion

In this practical, a student management database was created with four tables. Sample records were inserted into each table, and primary key and foreign key constraints were used to maintain data integrity. The inserted records were verified using `SELECT` queries.

This practical provides a foundation for further SQL exercises involving filtering, sorting, aggregate functions, joins, grouping, and subqueries.
