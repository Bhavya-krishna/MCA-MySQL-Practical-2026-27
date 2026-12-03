-- =========================================================
-- Practical 02: Department Table
-- Database: college_db
-- Purpose: Create and inspect the department table.
-- Prerequisite: college_db must already exist.
-- =========================================================

-- Check available databases.
SHOW DATABASES;

-- Select the database for this practical.
USE college_db;

-- Create the department table only if it does not already exist.
-- PRIMARY KEY      : uniquely identifies each department.
-- AUTO_INCREMENT  : automatically generates department_id values.
-- NOT NULL         : department_name cannot be empty (NULL).
-- UNIQUE           : prevents duplicate department names.
-- DEFAULT          : uses 'Main Block' when building is not supplied.
CREATE TABLE IF NOT EXISTS department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Verify that the table exists and inspect its columns.
SHOW TABLES;
DESCRIBE department;

-- Note:
-- IF NOT EXISTS prevents the table-already-exists error (1050).
-- It does not modify a table that already exists with a different structure.
