USE StudentManagement;

SELECT DISTINCT Department
FROM students;


SELECT DISTINCT City
FROM students;


SELECT DISTINCT Status
FROM Registrations;


SELECT DISTINCT Semester
FROM students;


SELECT DISTINCT Department, City
FROM students;


SELECT DISTINCT
    t.ProgramID,
    t.ProgramName
FROM TrainingPrograms t
INNER JOIN Registrations r
    ON t.ProgramID = r.ProgramID;
