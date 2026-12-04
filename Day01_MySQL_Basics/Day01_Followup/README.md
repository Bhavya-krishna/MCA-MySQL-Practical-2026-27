# College Database – Day 01 Follow-up Session

## Overview
This practical focuses on managing and querying the `college_db` database using MySQL. It builds upon the previous college database practical by introducing data manipulation, table structure modification, filtering, aggregation, and joins.

## Technologies Used
- MySQL 8.0
- MySQL Workbench
- SQL

## Database Tables

The practical uses three tables:

| Table | Description |
|---|---|
| `department` | Stores department details |
| `student` | Stores student information |
| `course` | Stores course information |

## Practical Exercises

### Part A: Populating the Database
- Insert additional department records.
- Insert additional student records.
- Insert course records.

### Part B: Modifying Data (UPDATE & DELETE)
- Update a student's department.
- Increase all course fees by 10%.
- Delete a student record.
- Test foreign key restrictions while deleting a department.

### Part C: Altering Table Structure (ALTER TABLE)
- Add a `phone_number` column to the student table.
- Modify `student_name` from `VARCHAR(60)` to `VARCHAR(100)`.
- Drop the `building` column from the department table.

### Part D: Querying Data
- Filter records using `WHERE`, `AND`.
- Perform pattern matching using `LIKE`.
- Sort records using `ORDER BY`.
- Calculate student count using `COUNT()`.
- Calculate average student age using `AVG()`.
- Group records using `GROUP BY`.
- Retrieve related information using `INNER JOIN`.

## SQL Concepts Covered

| Category | Commands / Concepts |
|---|---|
| DML | INSERT, UPDATE, DELETE |
| DDL | ALTER TABLE, ADD COLUMN, MODIFY COLUMN, DROP COLUMN |
| DQL | SELECT, WHERE, LIKE, ORDER BY |
| Aggregate Functions | COUNT(), AVG() |
| Grouping | GROUP BY |
| Joins | INNER JOIN |
| Constraints | PRIMARY KEY, FOREIGN KEY, UNIQUE |
| Safe Update | SQL_SAFE_UPDATES |

## Execution Instructions

1. Open MySQL Workbench.
2. Connect to the local MySQL server.
3. Select the `college_db` database.
4. Open `Day01_Followup_session.sql`.
5. Execute the SQL statements in the appropriate order.
6. Verify the results using SELECT queries.

## Important Notes

- Execute INSERT statements only once to avoid duplicate records.
- Verify department IDs before inserting students because of foreign key constraints.
- Check the student ID before executing DELETE statements.
- Deleting a department referenced by students may fail due to foreign key constraints.
- MySQL Safe Update Mode may restrict UPDATE and DELETE operations without a key-based WHERE condition.
- The `course` table must contain a `status` column before executing the course INSERT statement.

## Learning Outcomes

After completing this practical, students should be able to:

1. Insert, update, and delete records safely.
2. Modify existing database table structures.
3. Retrieve filtered and sorted records.
4. Perform aggregate calculations.
5. Group records using GROUP BY.
6. Retrieve related information using INNER JOIN.
7. Understand the importance of primary and foreign key constraints.

## File Information

| Property | Details |
|---|---|
| Practical | Day 01 – Follow-up Session |
| SQL File | `Day01_Followup_session.sql` |
| Database | `college_db` |
| DBMS | MySQL |
| Interface | MySQL Workbench |
