USE StudentManagement;

select * from Students;

SELECT *
FROM students
WHERE Department IN ('Commerce', 'Computer Science');


SELECT *
FROM students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


SELECT *
FROM Registrations
WHERE Status IN ('Registered', 'Completed');


SELECT *
FROM TrainingPrograms
WHERE Trainer IN ('John Mathew', 'Anu Joseph');


SELECT *
FROM students
WHERE Semester IN (2, 3, 4);
