USE StudentManagement;

UPDATE students
SET City = NULL
WHERE StudentID = 1;


SELECT *
FROM students
WHERE City IS NULL;


SELECT *
FROM students
WHERE City IS NOT NULL;


SELECT *
FROM Registrations
WHERE Score IS NULL;


SELECT *
FROM Registrations
WHERE Score IS NOT NULL;


SELECT *
FROM students
WHERE CGPA IS NULL;


UPDATE students
SET City = 'Kochi'
WHERE StudentID = 1;
