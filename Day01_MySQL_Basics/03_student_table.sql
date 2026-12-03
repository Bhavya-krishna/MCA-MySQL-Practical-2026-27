-- =========================================================
-- Practical 03: Student Table
-- Database: college_db
-- Purpose: Create a student table and apply constraints.
-- Prerequisite: Create the department table before this script.
-- =========================================================

USE college_db;

-- Create the student table only if it does not already exist.
-- PRIMARY KEY      : uniquely identifies each student.
-- AUTO_INCREMENT  : automatically generates student_id values.
-- NOT NULL         : requires a value in the specified column.
-- UNIQUE           : prevents duplicate email addresses.
-- CHECK            : accepts only ages greater than or equal to 18.
-- DEFAULT          : sets status to 'Active' when no status is supplied.
-- FOREIGN KEY      : links each student to an existing department.
CREATE TABLE IF NOT EXISTS student
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 18),
    admission_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    department_id INT NOT NULL,

    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);

-- Verify the table structure and table list.
DESCRIBE student;
SHOW TABLES;

-- Note:
-- The referenced department_id must exist before a student is inserted.
-- MySQL 8.0.46 enforces CHECK constraints.
-- IF NOT EXISTS does not update an already-existing table definition.
