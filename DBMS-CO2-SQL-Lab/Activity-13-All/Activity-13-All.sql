USE StudentManagement;

SELECT *
FROM students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM students
    WHERE Department = 'Commerce'
);


SELECT *
FROM Registrations
WHERE Score > ALL (
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 1
);


SELECT *
FROM TrainingPrograms
WHERE Fee > ALL (
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);
