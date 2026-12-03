-- =========================================================
-- Practical 04: Course Table
-- Database: college_db
-- Purpose: Create and inspect the course table.
-- =========================================================

USE college_db;

-- Create the course table only if it does not already exist.
-- PRIMARY KEY      : uniquely identifies each course.
-- AUTO_INCREMENT  : automatically generates course_id values.
-- NOT NULL         : course_name must be provided.
-- UNIQUE           : prevents duplicate course codes.
-- DECIMAL(10,2)    : stores fees with up to two decimal places.
CREATE TABLE IF NOT EXISTS course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    duration INT,
    fees DECIMAL(10,2)
);

-- Verify the table structure and table list.
DESCRIBE course;
SHOW TABLES;

-- Note:
-- duration and fees are currently optional because they are not declared NOT NULL.
-- IF NOT EXISTS does not update an already-existing table definition.
