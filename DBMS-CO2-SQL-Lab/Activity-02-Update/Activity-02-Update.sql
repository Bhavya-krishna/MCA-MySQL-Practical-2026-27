USE StudentManagement;

UPDATE students
SET city = 'Kochi'
WHERE StudentID = 1;

UPDATE students
SET cgpa = 8.75
WHERE StudentID = 2;

UPDATE TrainingPrograms
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 1;

UPDATE Registrations
SET Status = 'Completed'
WHERE StudentID = 1
AND ProgramID = 1
AND Status = 'Registered';

UPDATE Registrations
SET Score = 90
WHERE ProgramID = 1;

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 1;



SELECT * FROM students;


SELECT * FROM TrainingPrograms;


SELECT * FROM Registrations;