# MySQL Practical: Table Creation and Constraints

**Topic:** Creating tables, applying constraints, inserting records, and verifying data.

## 1. Objective

To practise creating relational database tables in MySQL, applying column-level and table-level constraints, inserting sample records, and verifying the results using MySQL Workbench.

## 2. Environment

| Component | Details |
|---|---|
| DBMS | MySQL |
| Version | 8.0.46 |
| IDE | MySQL Workbench |
| Operating System | Windows 11 |
| Database | `college_db` |

## 3. Prerequisite

The `college_db` database must already exist. It was created in the preceding database-creation practical.

```sql
USE college_db;
```

## 4. Files and Execution Order

Run the scripts in this order:

| Order | File | Purpose |
|---:|---|---|
| 1 | `01_database_creation.sql` | Creates the database. |
| 2 | `02_department_table.sql` | Creates and verifies the `department` table. |
| 3 | `03_student_table.sql` | Creates the `student` table and its constraints. |
| 4 | `04_course_table.sql` | Creates and verifies the `course` table. |
| 5 | `05_constraint_testing.sql` | Inserts sample department and student records and displays them. |

**Important:** The `student` table has a foreign key referencing `department`. Create `department` before creating or inserting records into `student`.

## 5. Tables Created

### 5.1 Department

| Column | Data type | Constraint / purpose |
|---|---|---|
| `department_id` | INT | Primary key; auto-increment |
| `department_name` | VARCHAR(50) | NOT NULL and UNIQUE |
| `building` | VARCHAR(50) | Defaults to `Main Block` |

**Department table structure (MySQL Workbench)**

![Department table structure](screenshots/department_structure.png)

### 5.2 Student

| Column | Data type | Constraint / purpose |
|---|---|---|
| `student_id` | INT | Primary key; auto-increment |
| `student_name` | VARCHAR(60) | NOT NULL |
| `email` | VARCHAR(100) | UNIQUE and NOT NULL |
| `age` | INT | CHECK (`age >= 18`) |
| `admission_date` | DATE | NOT NULL |
| `status` | VARCHAR(20) | Defaults to `Active` |
| `department_id` | INT | NOT NULL; foreign key referencing `department(department_id)` |

**Student table structure (MySQL Workbench)**

![Student table structure](screenshots/student_structure.png)

### 5.3 Course

| Column | Data type | Constraint / purpose |
|---|---|---|
| `course_id` | INT | Primary key; auto-increment |
| `course_name` | VARCHAR(100) | NOT NULL |
| `course_code` | VARCHAR(20) | UNIQUE |
| `duration` | INT | Optional |
| `fees` | DECIMAL(10,2) | Optional; stores values with two decimal places |

**Course table structure (MySQL Workbench)**

![Course table structure](screenshots/course_structure.png)

## 6. SQL Concepts Practised

- `CREATE TABLE` and `CREATE TABLE IF NOT EXISTS`
- `PRIMARY KEY`
- `AUTO_INCREMENT`
- `NOT NULL`
- `UNIQUE`
- `DEFAULT`
- `CHECK`
- `FOREIGN KEY` and `REFERENCES`
- `INSERT INTO`
- `SELECT`
- `SHOW TABLES`
- `DESCRIBE`

## 7. Sample Data

The constraint-testing script inserts these records:

**Departments**

| department_name | building |
|---|---|
| Computer Applications | Block A |
| Commerce | Block B |

**Student**

| student_name | email | age | admission_date | department_id |
|---|---|---:|---|---:|
| Arun Kumar | arun@gmail.com | 21 | 2026-06-01 | 1 |

The student insert assumes department ID `1` belongs to the intended department. Auto-increment IDs can differ depending on earlier inserts, so verify the department IDs before running the student insert.

### MySQL Workbench record screenshots

**Department records**

![Department records](screenshots/department_records.png)

**Student records**

![Student records](screenshots/student_records.png)

**Course records**

![Course records](screenshots/course_records.png)

## 8. Verification Queries

```sql
SHOW TABLES;

DESCRIBE department;
DESCRIBE student;
DESCRIBE course;

SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;
```

## 9. Errors Encountered and Possible Errors

Only Error 1007 is documented as an error encountered in the preceding database-creation practical. The other errors below are possible cases to understand and test, not claims that they occurred.

| Error code | Error / reason | Resolution |
|---|---|---|
| **1007** | Database already exists. | Use `CREATE DATABASE IF NOT EXISTS college_db;`. |
| **1050** | Table already exists. | Use `CREATE TABLE IF NOT EXISTS`, or inspect the existing table before changing it. |
| **1062** | Duplicate value in a primary key or unique column, such as a repeated email or department name. | Use a new unique value. The sample INSERT script is intended to run once on fresh tables. |
| **1048** | A required column receives `NULL`. | Supply a value for every `NOT NULL` column. |
| **1452** | Foreign key constraint fails because the referenced department ID does not exist. | Insert the department first and verify its ID before inserting the student. |
| **3819** | A CHECK constraint is violated, such as inserting an age below 18. | Enter an age of 18 or above. |

### Additional notes

- `CREATE TABLE IF NOT EXISTS` prevents an error when a table already exists, but it does not modify the existing table's columns or constraints.
- The `CHECK` constraint is enforced by MySQL 8.0.46.
- The sample insert script can produce duplicate-entry errors if executed again without cleaning up or changing existing records.
- If a foreign key error occurs, check the parent table (`department`) before retrying the student insert.

## 10. Learning Outcomes

After completing this practical, I gained experience in:

- Creating multiple related tables in MySQL.
- Understanding and applying primary and foreign keys.
- Using `AUTO_INCREMENT` for automatically generated IDs.
- Applying `NOT NULL`, `UNIQUE`, `DEFAULT`, and `CHECK` constraints.
- Establishing relationships between tables.
- Inserting sample records into tables.
- Verifying table structures and stored records.
- Identifying common SQL errors and understanding their corrections.

---

## 11. Screenshots

The `screenshots/` folder contains the MySQL Workbench images referenced above. Keep this folder alongside `README.md` so the images display correctly on GitHub.

**Status:** Table creation and basic constraint practical scripts prepared. Update the execution status after verifying successful execution in MySQL Workbench.

**Next:** Practise constraint violations, `ALTER TABLE`, and relationships between tables.
