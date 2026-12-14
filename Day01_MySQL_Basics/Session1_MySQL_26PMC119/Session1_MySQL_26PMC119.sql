CREATE DATABASE IF NOT EXISTS college_db1;

use college_db1;

CREATE TABLE IF NOT EXISTS department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT,
    admission_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    department_id INT NOT NULL,
    phone_number VARCHAR(15),

    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE IF NOT EXISTS course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    duration INT,
    fee DECIMAL(10,2),
    status VARCHAR(20) DEFAULT 'Active'
);

describe department;
describe student;
describe course;

CREATE INDEX idx_student_name
ON student(student_name);

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM student;
SHOW INDEX FROM course;

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;

ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

DESCRIBE student;

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

ALTER TABLE department
ADD COLUMN building VARCHAR(50) DEFAULT 'Main Block';

ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;

ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;

INSERT INTO department (department_id, department_name, building)
VALUES (1, 'Computer Science', 'Main Block');
INSERT INTO department (department_id, department_name)
VALUES (2, 'Mechanical Engineering');
INSERT INTO department (department_name, building)
VALUES ('Civil Engineering', 'Science Block');

CREATE TABLE department_copy AS
SELECT * FROM department;

select * from department_copy;

TRUNCATE TABLE department_copy;

select * from department_copy;

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test
VALUES (1, 'Testing');

SELECT * FROM temp_test;

DROP TABLE temp_test;

SHOW TABLES;

DROP TABLE IF EXISTS department_copy;

use library_db1;

SHOW TABLES;

DESCRIBE book;
DESCRIBE member;

CREATE INDEX idx_book_title
ON book(title);

ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

DESCRIBE book;

SHOW INDEX FROM book;

TRUNCATE TABLE book;

SELECT COUNT(*) AS total_books
FROM book;

SHOW TABLE STATUS LIKE 'book';