CREATE DATABASE StudentManagement;
USE StudentManagement;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration INT
);

CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID)
        REFERENCES Students(StudentID),

    FOREIGN KEY (ProgramID)
        REFERENCES TrainingPrograms(ProgramID)
);

CREATE TABLE ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(1, 'Arun Kumar', 'Male', 'Computer Science', 3, 8.75, 'Kochi'),
(2, 'Anjali Menon', 'Female', 'Commerce', 2, 9.10, 'Kottayam'),
(3, 'Rahul Das', 'Male', 'Computer Science', 4, 7.85, 'Thrissur'),
(4, 'Meera Nair', 'Female', 'Mathematics', 3, 9.25, 'Kochi'),
(5, 'Vishnu Raj', 'Male', 'Computer Science', 2, 8.40, 'Kollam'),
(6, 'Sneha Thomas', 'Female', 'Commerce', 4, 8.95, 'Ernakulam'),
(7, 'Akhil Joseph', 'Male', 'Mathematics', 1, 7.65, 'Idukki'),
(8, 'Diya Paul', 'Female', 'Computer Science', 3, 9.50, 'Kottayam'),
(9, 'Nikhil S', 'Male', 'Commerce', 2, 8.15, 'Palakkad'),
(10, 'Amala George', 'Female', 'Mathematics', 4, 9.05, 'Thrissur');

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(1, 'Python Programming', 'John Mathew', 3000.00, 30),
(2, 'Web Development', 'Anu Joseph', 5000.00, 45),
(3, 'Data Science', 'Rahul Menon', 8000.00, 60),
(4, 'Java Programming', 'David Thomas', 4000.00, 40),
(5, 'Database Management', 'Priya Nair', 2500.00, 25);

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(1, 1, 1, '2026-01-10', 'Completed', 85.50),
(2, 2, 2, '2026-01-12', 'Completed', 92.00),
(3, 3, 3, '2026-01-15', 'Registered', NULL),
(4, 4, 1, '2026-01-18', 'Completed', 95.00),
(5, 5, 4, '2026-01-20', 'Registered', NULL),
(6, 6, 5, '2026-01-22', 'Completed', 88.50),
(7, 7, 3, '2026-01-25', 'Cancelled', NULL),
(8, 8, 3, '2026-01-27', 'Completed', 96.00),
(9, 9, 2, '2026-02-01', 'Registered', NULL),
(10, 10, 4, '2026-02-05', 'Completed', 91.50),
(11, 1, 4, '2026-02-10', 'Cancelled', NULL),
(12, 3, 5, '2026-02-12', 'Completed', 78.00);

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
VALUES
(2, 'Anjali Menon', 'Commerce', 9.10),
(4, 'Meera Nair', 'Mathematics', 9.25),
(8, 'Diya Paul', 'Computer Science', 9.50),
(10, 'Amala George', 'Mathematics', 9.05);

select * from students;
select * from TrainingPrograms;
select * from Registrations;
select * from ScholarshipStudents;