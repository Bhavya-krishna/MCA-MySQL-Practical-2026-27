USE StudentManagement;

SELECT *
FROM Students
WHERE Department IN ('Mathematics', 'Commerce');

SELECT *
FROM Students
WHERE CGPA > 8.0;

SELECT *
FROM Students
WHERE CGPA > ALL (
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

SELECT *
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

SELECT *
FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;

SELECT *
FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';

SELECT
    S.StudentID,
    S.StudentName,
    R.ProgramID,
    R.Status,
    R.Score
FROM Students S
INNER JOIN Registrations R
ON S.StudentID = R.StudentID
WHERE R.Status = 'Completed'
AND R.Score > 75;

SELECT
    S.StudentID,
    S.StudentName,
    R.RegistrationID,
    R.ProgramID,
    R.Status,
    R.Score
FROM Students S
INNER JOIN Registrations R
ON S.StudentID = R.StudentID
WHERE R.Score IS NULL;


SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee * 0.10 AS Discount,
    Fee * 0.90 AS DiscountedFee
FROM TrainingPrograms;

INSERT INTO ScholarshipStudents
    (StudentID, StudentName, Department, CGPA)
SELECT
    S.StudentID,
    S.StudentName,
    S.Department,
    S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);

SELECT *
FROM ScholarshipStudents;

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 3;

DELETE FROM Registrations
WHERE Status = 'Cancelled';

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;


SELECT *
FROM TrainingPrograms
WHERE ProgramID = 1;

COMMIT;

SELECT *
FROM TrainingPrograms
WHERE ProgramID = 1;

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 1000
WHERE ProgramID = 2;


SELECT *
FROM TrainingPrograms
WHERE ProgramID = 2;

ROLLBACK;


SELECT *
FROM TrainingPrograms
WHERE ProgramID = 2;