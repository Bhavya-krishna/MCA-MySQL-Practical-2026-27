INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

INSERT INTO course
(course_name, course_code, duration, fees, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

UPDATE student
SET department_id = 2
WHERE student_id = 1;

UPDATE course
SET fees = fees * 1.10
WHERE course_id > 0;

DELETE FROM student
WHERE student_id = 13;

DELETE FROM department
WHERE department_id = 3;

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);

ALTER TABLE department
DROP COLUMN building;

SELECT *
FROM student
WHERE age > 20
AND department_id = 1;

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

SELECT *
FROM student
ORDER BY admission_date DESC;

SELECT COUNT(*) AS total_students
FROM student;

SELECT AVG(age) AS average_age
FROM student;

SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;