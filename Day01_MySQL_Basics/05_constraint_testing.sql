-- =========================================================
-- Practical 05: Insert Records and Verify Constraints
-- Database: college_db
-- Purpose: Insert sample department and student records.
-- Prerequisites:
--   1. department table must exist.
--   2. student table must exist.
-- =========================================================

USE college_db;

-- Insert sample departments.
-- department_name is UNIQUE, so do not insert the same names again.
INSERT INTO department
    (department_name, building)
VALUES
    ('Computer Applications', 'Block A'),
    ('Commerce', 'Block B');

-- Insert a sample student.
-- department_id = 1 assumes that the intended department has ID 1.
-- Check the department table first if your IDs are different.
INSERT INTO student
    (student_name, email, age, admission_date, department_id)
VALUES
    ('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- Display the inserted records.
SELECT * FROM department;
SELECT * FROM student;

-- Constraint tests you can try separately:
-- 1. Duplicate department name: should fail because of UNIQUE.
-- 2. Duplicate student email: should fail because of UNIQUE.
-- 3. Student age below 18: should fail because of CHECK.
-- 4. A department_id that does not exist: should fail because of FOREIGN KEY.
-- 5. NULL in a NOT NULL column: should fail.
--
-- These tests are intentionally not executed here because they are expected
-- to produce errors. Run them individually when practising constraints.
--
-- Important:
-- This sample INSERT script is intended to be run once on a fresh set of tables.
-- Running it again can produce duplicate-value errors (1062).
