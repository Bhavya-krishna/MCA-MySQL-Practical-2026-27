USE StudentManagement;

-- Q1. Display students whose CGPA is greater than 8.0
SELECT *
FROM students
WHERE CGPA > 8.0;


-- Q2. Display students whose CGPA is less than 6.0
SELECT *
FROM students
WHERE CGPA < 6.0;


-- Q3. Display students whose CGPA is equal to 8.5
SELECT *
FROM students
WHERE CGPA = 8.5;


-- Q4. Display students whose CGPA is not equal to 7.0
SELECT *
FROM students
WHERE CGPA <> 7.0;


-- Q5. Display students whose CGPA is greater than or equal to 7.0
SELECT *
FROM students
WHERE CGPA >= 7.0;


-- Q6. Display students whose CGPA is less than or equal to 6.5
SELECT *
FROM students
WHERE CGPA <= 6.5;


-- Q7. Display training programmes whose fees are greater than 5000
SELECT *
FROM TrainingPrograms
WHERE Fee > 5000;


-- Q8. Display registrations where the score is less than 50
SELECT *
FROM Registrations
WHERE Score < 50;
