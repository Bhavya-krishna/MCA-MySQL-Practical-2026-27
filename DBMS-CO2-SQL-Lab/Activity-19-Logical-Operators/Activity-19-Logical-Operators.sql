USE StudentManagement;

SELECT *
FROM students
WHERE Department = 'Commerce'
AND CGPA > 8.0
AND (Semester = 2 OR Semester = 4);


SELECT *
FROM students
WHERE (Department = 'Commerce' OR Department = 'Computer Science')
AND CGPA > 7.5;


SELECT *
FROM Registrations
WHERE (Status = 'Completed' AND Score > 70)
OR (Status = 'Registered' AND Score > 80);


SELECT *
FROM students
WHERE NOT City = 'Kottayam'
AND CGPA > 7.0;


SELECT *
FROM students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND (Department = 'Commerce' OR Department = 'Mathematics');
