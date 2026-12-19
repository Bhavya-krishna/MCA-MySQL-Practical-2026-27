USE StudentManagement;

SELECT *
FROM students
WHERE StudentName LIKE 'A%';


SELECT *
FROM students
WHERE StudentName LIKE '%a';


SELECT *
FROM students
WHERE StudentName LIKE '%an%';


SELECT *
FROM students
WHERE StudentName LIKE '_a%';


SELECT *
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';


SELECT *
FROM students
WHERE StudentName LIKE '_____';
