USE StudentManagement;

SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee + 500 AS RevisedFee
FROM TrainingPrograms;

SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee + (Fee * 0.10) AS IncreasedFee
FROM TrainingPrograms;

SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee - (Fee * 0.15) AS DiscountedFee
FROM TrainingPrograms;

SELECT
    StudentID,
    StudentName,
    CGPA,
    CGPA * 10 AS PercentageEquivalent
FROM students;

SELECT
    StudentID,
    StudentName,
    CGPA,
    CGPA - 8.0 AS CGPADifference
FROM students;

SELECT
    RegistrationID,
    StudentID,
    ProgramID,
    Score,
    Score + 5 AS BonusScore
FROM Registrations;

SELECT
    ProgramID,
    ProgramName,
    Fee,
    Fee - 1000 AS RemainingFee
FROM TrainingPrograms;