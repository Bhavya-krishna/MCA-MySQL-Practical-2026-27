Library Database Creation --- MySQL Practical
Overview
This practical creates a MySQL database named library_db with two
tables: - book --- stores book details. - member --- stores library
member details.

The script demonstrates primary keys, auto-incrementing IDs, NOT NULL,
UNIQUE, CHECK, and DEFAULT constraints.
Files
- Session1_MySQL_Commented.sql --- SQL commands with comments
  explaining each command and constraint.
- README_Library_Database.md --- this guide.
Requirements
- MySQL Server (MySQL 8.0.16 or later recommended for enforced CHECK
  constraints).
- MySQL Workbench or another MySQL client.
How to Run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open Session1_MySQL_Commented.sql.
3. Execute the script from top to bottom.
4. Review the Action Output panel for errors or successful execution.
The script creates the database if needed, selects it, creates both
tables, and verifies the table names and structures.
Database Structure
book table
  Column               Type              Constraint / purpose
  book_id            INT             Primary key; auto-increment
title              VARCHAR(100)    Required (NOT NULL)
isbn               VARCHAR(20)     Unique (UNIQUE)
price              DECIMAL(10,2)   Must be greater than zero (CHECK)
publication_year   INT             Must be 1900 or later (CHECK)
member table
  Column                  Type                    Constraint / purpose
  member_id             INT                   Primary key;
auto-increment

  member_name           VARCHAR(100)          Required (NOT NULL)

  email                 VARCHAR(100)          Unique (UNIQUE)

  membership_type       VARCHAR(30)           Defaults to Regular
(DEFAULT)
age                   INT                   Must be at least 18
(CHECK)
Commands Explained
- CREATE DATABASE IF NOT EXISTS creates the database only if it is
  not already present.
- USE selects the database for subsequent commands.
- CREATE TABLE creates a table and defines its columns and
  constraints.
- SHOW TABLES lists tables in the selected database.
- DESCRIBE displays a table's columns, data types, and key/null
  information.
Expected Verification
After successful execution: - SHOW TABLES; lists book and
member. - DESCRIBE book; displays the five columns in book. -
DESCRIBE member; displays the five columns in member.
Notes
- This script creates the database structure only; it does not insert
  sample records.
- isbn and email are UNIQUE but are not NOT NULL, so NULL
  values are permitted.
- MySQL versions earlier than 8.0.16 may parse CHECK constraints
  without enforcing them. Use a current MySQL version when testing
  these constraints.