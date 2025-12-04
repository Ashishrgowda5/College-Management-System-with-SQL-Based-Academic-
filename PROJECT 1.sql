CREATE DATABASE CollegeDB;
USE CollegeDB;

CREATE TABLE DEPARTMENTS
( DeptID INT PRIMARY KEY, DeptName VARCHAR(50));

CREATE TABLE Students 
(StudentID INT PRIMARY KEY,
    FirstName VARCHAR(25),
    LastName VARCHAR(25),
    Gender CHAR(1),
    Age INT,
    DeptID INT,
    JoinYear INT,
    Email VARCHAR(50),
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID));
    
    CREATE TABLE Courses 
    ( CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID));
    
    CREATE TABLE Professors (
    ProfID INT PRIMARY KEY,
    ProfName VARCHAR(40),
    DeptID INT,
    Email VARCHAR(50),
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID));
    
    CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    ProfID INT,
    Grade CHAR(1),
    Semester VARCHAR(10),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (ProfID) REFERENCES Professors(ProfID));
    
    INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Electronics & Communication'),
(3, 'Mechanical Engineering'),
(4, 'Civil Engineering'),
(5, 'Information Technology');

INSERT INTO Students VALUES
(101, 'Amit', 'Kumar', 'M', 21, 1, 2021, 'amit.kumar@college.edu'),
(102, 'Sneha', 'Patil', 'F', 22, 2, 2020, 'sneha.patil@college.edu'),
(103, 'Rahul', 'Sharma', 'M', 21, 3, 2021, 'rahul.sharma@college.edu'),
(104, 'Priya', 'Nair', 'F', 23, 4, 2019, 'priya.nair@college.edu'),
(105, 'Karan', 'Singh', 'M', 20, 2, 2022, 'karan.singh@college.edu'),
(106, 'Divya', 'Menon', 'F', 21, 1, 2021, 'divya.menon@college.edu'),
(107, 'Arjun', 'Verma', 'M', 22, 5, 2020, 'arjun.verma@college.edu');

INSERT INTO Courses VALUES
(201, 'Database Management Systems', 4, 1),
(202, 'Digital Electronics', 3, 2),
(203, 'Thermodynamics', 3, 3),
(204, 'Structural Analysis', 4, 4),
(205, 'Data Structures', 4, 1),
(206, 'Microprocessors', 3, 2),
(207, 'Software Engineering', 3, 5);

INSERT INTO Professors VALUES
(301, 'Dr. Meena Rao', 1, 'meena.rao@college.edu'),
(302, 'Dr. Sanjay Kulkarni', 2, 'sanjay.kulkarni@college.edu'),
(303, 'Dr. Ravi Patil', 3, 'ravi.patil@college.edu'),
(304, 'Dr. Latha Iyer', 4, 'latha.iyer@college.edu'),
(305, 'Dr. Anil Thomas', 5, 'anil.thomas@college.edu');
SELECT * FROM Professors;
INSERT INTO Professors VALUES
(306, 'Dr. Pooja Nair', 1, 'pooja.nair@college.edu'),
(307, 'Dr. Harish Gupta', 2, 'harish.gupta@college.edu');


INSERT INTO Enrollments VALUES
(1, 101, 201, 301, 'A', 'Sem-5'),
(2, 101, 205, 301, 'B', 'Sem-5'),
(3, 102, 202, 302, 'A', 'Sem-6'),
(4, 103, 203, 303, 'C', 'Sem-5'),
(5, 104, 204, 304, 'B', 'Sem-8'),
(6, 105, 206, 302, 'A', 'Sem-3'),
(7, 106, 201, 301, 'A', 'Sem-5'),
(8, 107, 207, 305, 'B', 'Sem-6');
SELECT * FROM Enrollments;
INSERT INTO Enrollments VALUES
(9, 101, 205, 301, 'A', 'Sem-6'),
(10, 105, 207, 305, 'B', 'Sem-6');

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Professors;
SELECT * FROM Enrollments;

-- Find average grade performance by department
SELECT d.DeptName, AVG(CASE e.Grade 
WHEN 'A' THEN 10 WHEN 'B' THEN 8 WHEN 'C' THEN 6 ELSE 0 END) AS AvgPoints
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Departments d ON s.DeptID = d.DeptID
GROUP BY d.DeptName;

-- List professors with their courses
SELECT p.ProfName, c.CourseName
FROM Professors p
JOIN Courses c ON p.DeptID = c.DeptID
ORDER BY p.ProfName;

-- Top performing students
SELECT s.FirstName, s.LastName, c.CourseName, e.Grade
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE e.Grade = 'A';

-- Students per department
SELECT d.DeptName, COUNT(s.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Students s ON d.DeptID = s.DeptID
GROUP BY d.DeptName;

-- Find the department with the highest number of “A” grades
SELECT d.DeptName, COUNT(*) AS A_Grade_Count
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Departments d ON s.DeptID = d.DeptID
WHERE e.Grade = 'A'
GROUP BY d.DeptName
ORDER BY A_Grade_Count DESC
LIMIT 1;

-- List all students who are taught by “Dr. Meena Rao”
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName, p.ProfName
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Professors p ON e.ProfID = p.ProfID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE p.ProfName = 'Dr. Meena Rao';













