# MySQL Practical – Session 1

**Topic:** Indexes, `ALTER TABLE`, `TRUNCATE TABLE`, and `DROP TABLE`  
**Database systems:** MySQL  
**SQL file:** `Session1_MySQL_26PMC119.sql`

---

## 1. Introduction

This practical session explores how to modify and manage existing MySQL database objects. The SQL script demonstrates creating and removing indexes, altering table structures, applying constraints and default values, truncating tables, and safely dropping tables. It also includes an integrated exercise using a library database.

The practical uses two databases:

- **`college_db1`** – department, student, and course tables.
- **`library_db1`** – book and member tables for the integrated challenge.

## 2. Learning objectives

By completing this practical, we practise how to:

1. Create single-column, unique, and composite indexes.
2. Inspect index metadata using `SHOW INDEX`.
3. Add, modify, rename, and drop table columns with `ALTER TABLE`.
4. Add a `CHECK` constraint and a column with a default value.
5. Rename a table and inspect the database tables.
6. Create a copy of a table and remove its records using `TRUNCATE`.
7. Drop a table and use `DROP TABLE IF EXISTS`.
8. Apply indexing and table changes to a library database.
9. Verify the final table structure and row count.

## 3. Database and table setup

The script first creates and selects `college_db1`:

```sql
CREATE DATABASE IF NOT EXISTS college_db1;
USE college_db1;
```

It creates three tables:

| Table | Purpose | Important columns |
|---|---|---|
| `department` | Stores department details | `department_id`, `department_name` |
| `student` | Stores student details and department reference | `student_id`, `student_name`, `email`, `age`, `department_id` |
| `course` | Stores course details | `course_id`, `course_name`, `course_code`, `duration`, `fee` |

The `student` table contains a foreign key referencing `department(department_id)`. The table definitions also demonstrate primary keys, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, and `DEFAULT`.

### Initial table structures

<p align="center">
  <img src="screenshots/01_230108.png" alt="Figure 1. Initial structure of the department table." width="85%">
</p>
<p align="center"><em>Figure 1. Initial structure of the department table.</em></p>

<p align="center">
  <img src="screenshots/02_230126.png" alt="Figure 2. Initial structure of the student table." width="85%">
</p>
<p align="center"><em>Figure 2. Initial structure of the student table.</em></p>

<p align="center">
  <img src="screenshots/03_230136.png" alt="Figure 3. Initial structure of the course table." width="85%">
</p>
<p align="center"><em>Figure 3. Initial structure of the course table.</em></p>

The script uses `DESCRIBE` to inspect the three table structures before making changes:

```sql
DESCRIBE department;
DESCRIBE student;
DESCRIBE course;
```

---

## 4. Part A – CREATE INDEX

Indexes help MySQL locate rows more efficiently when queries filter or search using indexed columns. The script creates three indexes and then removes one of them.

### 4.1 Create an index on student name

```sql
CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;
```

`idx_student_name` is a regular, non-unique index on `student_name`. `SHOW INDEX` displays metadata such as `Key_name`, `Column_name`, and `Non_unique`.

<p align="center">
  <img src="screenshots/04_230149.png" alt="Figure 4. Index information for the student table." width="85%">
</p>
<p align="center"><em>Figure 4. Index information for the student table.</em></p>

### 4.2 Create a unique index on course code

```sql
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;
```

The unique index prevents duplicate values in `course_code`. The SQL file creates the index after defining `course_code` as `UNIQUE` in the table definition.

<p align="center">
  <img src="screenshots/05_230159.png" alt="Figure 5. Index information for the course table." width="85%">
</p>
<p align="center"><em>Figure 5. Index information for the course table.</em></p>

### 4.3 Create a composite index

```sql
CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;
```

A composite index contains more than one column. This index can help queries that filter by `department_id` and `status`, especially when the leftmost column of the index is used.

Example query:

```sql
SELECT *
FROM student
WHERE department_id = 1 AND status = 'Active';
```

<p align="center">
  <img src="screenshots/06_230248.png" alt="Figure 6. Student indexes after creating the composite index." width="85%">
</p>
<p align="center"><em>Figure 6. Student indexes after creating the composite index.</em></p>

### 4.4 Drop an index

```sql
DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;
```

This removes `idx_student_name` while leaving the other indexes intact. `SHOW INDEX` is run again to verify the change.

<p align="center">
  <img src="screenshots/07_230319.png" alt="Figure 7. Student table structure/index state after the index operation." width="85%">
</p>
<p align="center"><em>Figure 7. Student table structure/index state after the index operation.</em></p>

---

## 5. Part B – ALTER TABLE

`ALTER TABLE` changes the structure of an existing table without requiring the table to be dropped and recreated.

### 5.1 Add a column

```sql
ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;
```

Adds a `phone` column to the `student` table.

<p align="center">
  <img src="screenshots/08_230357.png" alt="Figure 8. Student table after adding the phone column." width="85%">
</p>
<p align="center"><em>Figure 8. Student table after adding the phone column.</em></p>

### 5.2 Modify a column and its position

```sql
ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

DESCRIBE student;
```

Changes the data type length from `VARCHAR(15)` to `VARCHAR(20)` and places the column immediately after `email`.

<p align="center">
  <img src="screenshots/09_230420.png" alt="Figure 9. Student table after modifying phone and its column position." width="85%">
</p>
<p align="center"><em>Figure 9. Student table after modifying phone and its column position.</em></p>

### 5.3 Rename a column

```sql
ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;
```

Renames `phone` to `mobile_number`.

<p align="center">
  <img src="screenshots/10_230514.png" alt="Figure 10. Student table after renaming phone to mobile_number." width="85%">
</p>
<p align="center"><em>Figure 10. Student table after renaming phone to mobile_number.</em></p>

### 5.4 Add a CHECK constraint

```sql
ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);
```

Adds a constraint named `chk_age_max`, which requires the `age` value to be no greater than 60. The SQL file adds the constraint; it does not include the separate test insert for an age of 65.

### 5.5 Add a column with a DEFAULT value

```sql
ALTER TABLE department
ADD COLUMN building VARCHAR(50) DEFAULT 'Main Block';
```

Adds a `building` column. If an insert omits this column, MySQL uses `'Main Block'` as its default value.

### 5.6 Drop a column

```sql
ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;
```

Removes the `mobile_number` column from the student table.

<p align="center">
  <img src="screenshots/11_230834.png" alt="Figure 11. Student table after dropping mobile_number." width="85%">
</p>
<p align="center"><em>Figure 11. Student table after dropping mobile_number.</em></p>

### 5.7 Rename a table

```sql
ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;
```

Renames the table `course` to `course_master`. The script leaves it under the new name; it does not include the optional statement to rename it back to `course`.

<p align="center">
  <img src="screenshots/12_230920.png" alt="Figure 12. Tables in college_db1 after renaming course to course_master." width="85%">
</p>
<p align="center"><em>Figure 12. Tables in college_db1 after renaming course to course_master.</em></p>

---

## 6. Part C – TRUNCATE TABLE

`TRUNCATE TABLE` removes all rows from a table while preserving its table structure.

### 6.1 Insert department records

The script inserts three department records. One insert omits the `building` column so that the default value can be applied.

```sql
INSERT INTO department (department_id, department_name, building)
VALUES (1, 'Computer Science', 'Main Block');

INSERT INTO department (department_id, department_name)
VALUES (2, 'Mechanical Engineering');

INSERT INTO department (department_name, building)
VALUES ('Civil Engineering', 'Science Block');
```

<p align="center">
  <img src="screenshots/13_231515.png" alt="Figure 13. Department records, including the default building value." width="85%">
</p>
<p align="center"><em>Figure 13. Department records, including the default building value.</em></p>

### 6.2 Create a copy and truncate it

```sql
CREATE TABLE department_copy AS
SELECT * FROM department;

SELECT * FROM department_copy;

TRUNCATE TABLE department_copy;

SELECT * FROM department_copy;
```

The `CREATE TABLE ... AS SELECT` statement creates a table from the query result. The copied records are then removed using `TRUNCATE TABLE`.

<p align="center">
  <img src="screenshots/14_231544.png" alt="Figure 14. department_copy after TRUNCATE, showing an empty result." width="85%">
</p>
<p align="center"><em>Figure 14. department_copy after TRUNCATE, showing an empty result.</em></p>

**TRUNCATE vs DELETE:**

- `TRUNCATE TABLE` removes all rows and does not support a `WHERE` clause; `DELETE` can remove selected rows using `WHERE`.
- `TRUNCATE` is generally faster for clearing an entire table and resets the table's `AUTO_INCREMENT` counter. `DELETE` is a row-by-row DML operation and normally does not reset that counter.

Rollback behaviour depends on the MySQL storage engine and transaction context. In MySQL, `TRUNCATE TABLE` is DDL and causes an implicit commit, so it cannot be rolled back like a transactional `DELETE` on InnoDB.

---

## 7. Part D – DROP TABLE

`DROP TABLE` removes a table definition and its data from the database.

### 7.1 Create and drop a test table

```sql
CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test
VALUES (1, 'Testing');

SELECT * FROM temp_test;

DROP TABLE temp_test;

SHOW TABLES;
```

The script creates `temp_test`, inserts a sample row, displays it, and drops the table.

<p align="center">
  <img src="screenshots/15_231655.png" alt="Figure 15. Sample row inserted into temp_test." width="85%">
</p>
<p align="center"><em>Figure 15. Sample row inserted into temp_test.</em></p>

<p align="center">
  <img src="screenshots/16_231710.png" alt="Figure 16. Table list after dropping temp_test." width="85%">
</p>
<p align="center"><em>Figure 16. Table list after dropping temp_test.</em></p>

### 7.2 Drop a table only if it exists

```sql
DROP TABLE IF EXISTS department_copy;
```

`IF EXISTS` prevents the statement from failing merely because the table is already absent. This is useful in lab scripts that may be executed more than once.

<p align="center">
  <img src="screenshots/17_231917.png" alt="Figure 17. Table list after department_copy is dropped." width="85%">
</p>
<p align="center"><em>Figure 17. Table list after department_copy is dropped.</em></p>

**Foreign key note:** A parent table such as `department` cannot be truncated or dropped while it is referenced by a foreign key from `student`. A safe approach is to first inspect dependencies, then remove or change dependent child records or alter the foreign-key relationship as appropriate, and only then perform the parent-table operation. Do not disable foreign-key checks casually in a production database.

---

## 8. Part E – Integrated Challenge (Library Database)

The final section switches to `library_db1` and performs schema and index operations on the library tables.

```sql
USE library_db1;
SHOW TABLES;

DESCRIBE book;
DESCRIBE member;
```

The database contains the `book` and `member` tables used in this section.

<p align="center">
  <img src="screenshots/18_232005.png" alt="Figure 18. Initial structure of the book table." width="85%">
</p>
<p align="center"><em>Figure 18. Initial structure of the book table.</em></p>

<p align="center">
  <img src="screenshots/19_232126.png" alt="Figure 19. Structure of the member table." width="85%">
</p>
<p align="center"><em>Figure 19. Structure of the member table.</em></p>

### 8.1 Create an index on book title

```sql
CREATE INDEX idx_book_title
ON book(title);
```

Creates a non-unique index on the `title` column to support title-based lookups.

### 8.2 Add and rename the publisher column

```sql
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

DESCRIBE book;
```

Adds a publisher field and then renames it to `publisher_name`.

<p align="center">
  <img src="screenshots/20_232139.png" alt="Figure 20. Final book table structure, including publisher_name." width="85%">
</p>
<p align="center"><em>Figure 20. Final book table structure, including publisher_name.</em></p>

### 8.3 Verify the book index

```sql
SHOW INDEX FROM book;
```

Confirms that `idx_book_title` exists on the `title` column.

<p align="center">
  <img src="screenshots/21_232243.png" alt="Figure 21. Index metadata for the book table, including idx_book_title." width="85%">
</p>
<p align="center"><em>Figure 21. Index metadata for the book table, including idx_book_title.</em></p>

### 8.4 Reset the book table for a fresh test run

```sql
TRUNCATE TABLE book;

SELECT COUNT(*) AS total_books
FROM book;

SHOW TABLE STATUS LIKE 'book';
```

`TRUNCATE TABLE` clears all records without dropping the table structure. It also resets the `AUTO_INCREMENT` counter. This is preferable to `DELETE` for this full-table reset because it is generally faster and resets the counter automatically.

<p align="center">
  <img src="screenshots/22_232259.png" alt="Figure 22. Book table status after the reset operation." width="85%">
</p>
<p align="center"><em>Figure 22. Book table status after the reset operation.</em></p>

<p align="center">
  <img src="screenshots/23_232338.png" alt="Figure 23. Row-count verification showing total_books = 0." width="85%">
</p>
<p align="center"><em>Figure 23. Row-count verification showing total_books = 0.</em></p>

---

## 9. Important observations and practical notes

- The SQL file selects **`library_db1`**. Ensure this is the actual database name in your MySQL server; the exercise statement may refer to `library_db` without the suffix.
- The script renames `course` to `course_master` and does not rename it back. If later exercises expect `course`, run `ALTER TABLE course_master RENAME TO course;` when appropriate.
- The script adds the `chk_age_max` constraint but does not attempt the invalid age-65 insert.
- The script does not include a duplicate `course_code` test, a `TRUNCATE department` foreign-key error test, or the written response to the production-database question. These are discussion/test items from the worksheet rather than demonstrated statements in this SQL file.
- `CREATE TABLE ... AS SELECT` copies the query's columns and rows, but does not automatically reproduce all original indexes and constraints.
- Run the script in order. It changes database objects and clears all rows from `library_db1.book` at the end.

## 10. How to run the SQL file

1. Open MySQL Workbench or another MySQL client.
2. Connect to your MySQL server.
3. Open `Session1_MySQL_26PMC119.sql`.
4. Execute the script from top to bottom, ensuring the required databases and library tables exist.
5. Review the output of `DESCRIBE`, `SHOW INDEX`, `SHOW TABLES`, and `SELECT COUNT(*)` to verify the operations.

> **Caution:** The final `TRUNCATE TABLE book;` permanently removes all rows from `library_db1.book`. Use a test database or take a backup before running the script if the table contains data you need.

---

## 11. Files in this repository

```text
.
├── Session1_MySQL_26PMC119.sql
├── README.md
└── screenshots/
    ├── 01_...png
    ├── 02_...png
    └── ...
```

The screenshots are arranged in execution order and embedded in the relevant sections above.

---

**End of MySQL Practical – Session 1**
