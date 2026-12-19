
USE StudentManagement;

SELECT *
FROM students
WHERE NOT Department = 'Computer Science';


SELECT *
FROM Registrations
WHERE NOT Status = 'Cancelled';


SELECT *
FROM students
WHERE CGPA NOT BETWEEN 6.0 AND 8.0;


SELECT *
FROM students
WHERE City NOT IN ('Kottayam', 'Idukki');


SELECT *
FROM TrainingPrograms
WHERE Fee NOT BETWEEN 3000 AND 8000;
