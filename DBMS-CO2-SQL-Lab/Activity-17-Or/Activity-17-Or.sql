USE StudentManagement;

SELECT *
FROM students
WHERE Department = 'Computer Science'
OR Department = 'Commerce';


SELECT *
FROM students
WHERE City = 'Kottayam'
OR City = 'Idukki';


SELECT *
FROM students
WHERE CGPA > 8.5
OR Semester = 4;


SELECT *
FROM Registrations
WHERE Status = 'Registered'
OR Status = 'Completed';
