USE StudentManagement;

SELECT * FROM students;

SELECT * FROM TrainingPrograms;

SELECT * FROM Registrations;

SELECT StudentName, Department, CGPA
FROM students;

SELECT ProgramName, Fee
FROM TrainingPrograms;

SELECT StudentID, ProgramID, Status
FROM Registrations;

SELECT
    StudentName AS 'Student Name',
    CGPA AS 'Academic Performance'
FROM students;