USE StudentManagement;

INSERT INTO ScholarshipStudents
    (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM students
WHERE CGPA >= 8.0;

SELECT * FROM ScholarshipStudents;

UPDATE students
SET CGPA = 8.10
WHERE StudentID = 3;

INSERT INTO ScholarshipStudents
    (StudentID, StudentName, Department, CGPA)
SELECT s.StudentID, s.StudentName, s.Department, s.CGPA
FROM students s
WHERE s.CGPA >= 8.0
AND NOT EXISTS (
    SELECT 1
    FROM ScholarshipStudents ss
    WHERE ss.StudentID = s.StudentID
);

SELECT * FROM ScholarshipStudents;