USE StudentManagement;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 1000
WHERE ProgramID = 2;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;

ROLLBACK;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 2;

COMMIT;

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 2;