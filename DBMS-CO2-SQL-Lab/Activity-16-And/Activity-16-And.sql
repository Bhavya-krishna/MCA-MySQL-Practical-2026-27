USE StudentManagement;

SELECT *
FROM students
WHERE CGPA > 7.5
AND Department = 'Computer Science';


SELECT *
FROM students
WHERE CGPA > 8.0
AND Semester = 2;


SELECT *
FROM students
WHERE City = 'Kottayam'
AND CGPA > 7.0;


SELECT *
FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;
