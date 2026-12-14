USE StudentManagement;

DELETE FROM Registrations
WHERE RegistrationID = 3;


DELETE FROM Registrations
WHERE Status = 'Cancelled';



DELETE FROM Registrations
WHERE ProgramID = 5;


SELECT * FROM Registrations
WHERE RegistrationID = 3;


SELECT * FROM Registrations
WHERE Status = 'Cancelled';


SELECT * FROM Registrations
WHERE ProgramID = 5;



DELETE FROM students
WHERE StudentID = 1;