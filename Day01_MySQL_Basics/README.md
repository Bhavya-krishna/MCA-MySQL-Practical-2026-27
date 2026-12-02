# Day 01: MySQL Basics

**Topic:** Database Creation and Basic MySQL Commands

## 1. Objective

To become familiar with MySQL Workbench and practise basic SQL commands for checking the MySQL server version, displaying available databases, creating a database, and selecting a database for further operations.

## 2. Environment

| Component | Details |
|---|---|
| DBMS | MySQL |
| Version | 8.0.46 |
| IDE | MySQL Workbench |
| Operating System | Windows 11 |

## 3. SQL Concepts Practised

The following SQL statements were executed:

| No. | SQL Statement | Purpose |
|---|---|---|
| 1 | `SELECT VERSION();` | Displays the installed MySQL server version |
| 2 | `SHOW DATABASES;` | Lists available databases |
| 3 | `CREATE DATABASE college_db;` | Creates a new database |
| 4 | `CREATE DATABASE IF NOT EXISTS college_db;` | Creates a database only if it does not already exist |
| 5 | `USE college_db;` | Selects the database |
| 6 | `SELECT DATABASE();` | Displays the currently selected database |

## 4. Database Created

**Database Name:** `college_db`

The database was successfully created and selected for subsequent SQL operations.

## 5. Error Encountered and Correction

**Error Code:** 1007

**Error Message:**

`Can't create database 'college_db'; database exists`

**Reason:**

The database had already been created. Executing the same `CREATE DATABASE` statement again caused MySQL to report that the database already existed.

**Correction:**

Used the `IF NOT EXISTS` clause:

```sql
CREATE DATABASE IF NOT EXISTS college_db;
```

This prevents the error when the database already exists.

## 6. Execution and Verification

The SQL statements were executed using MySQL Workbench.

Verification was performed using:

```sql
SHOW DATABASES;

USE college_db;

SELECT DATABASE();
```

The database appeared in the database list and was selected successfully.

## 7. Files Included

| File | Description |
|---|---|
| `Day1.sql` | Contains SQL statements, database creation operations, and comments documenting the error and its correction |

## 8. Learning Outcome

After completing this practical, I gained experience in:

- Checking the MySQL server version.
- Listing available databases.
- Creating databases.
- Using conditional database creation with `IF NOT EXISTS`.
- Selecting a database using `USE`.
- Verifying the currently selected database.
- Identifying and correcting MySQL Error 1007.

---

**Status:** Database creation practical completed.

**Next:** Continue with table creation and integrity constraints.