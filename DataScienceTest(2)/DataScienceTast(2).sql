# Data Collection
# MySQL Database

# marks - 30


-- Q1. Perform the following queries on the below questions:
-- 1.Create a database named SchoolDB
-- 2.Use the database SchoolDB
-- 3.Create a table named Students with the following fields: StudentID, FirstName, LastName, DOB (Date of Birth), and Gender
-- 4.Create a table named Courses with the following fields: CourseID, CourseName, and Credits
-- 5.Create a table named Enrollments with fields: EnrollmentID, StudentID, CourseID, and Grade. Ensure StudentID and CourseID are 6. 7. foreign keys referencing the Students and Courses tables, respectively.
-- 6.Insert five students into the Students table and five courses into the Courses table.
-- 7.Enroll four students in various courses and assign grades.
-- 8.Write a query to display all students’ first names, last names, and dates of birth.
-- 9.Retrieve all the courses where students are enrolled. Display course names and student names (first and last).



-- 1. Create Database
CREATE DATABASE SchoolDB;


-- 2. Use Database
USE SchoolDB;

-- 3. Create Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DOB DATE,
    Gender VARCHAR(10)
);

-- 4. Create Courses Table
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Credits INT
);

-- 5. Create Enrollments Table
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Grade CHAR(2),

    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- 6. Insert Five Students
INSERT INTO Students (StudentID, FirstName, LastName, DOB, Gender)
VALUES
(101, 'Rahul', 'Sharma', '2003-05-15', 'Male'),
(102, 'Priya', 'Singh', '2004-01-20', 'Female'),
(103, 'Amit', 'Kumar', '2003-09-12', 'Male'),
(104, 'Neha', 'Verma', '2004-07-18', 'Female'),
(105, 'Arjun', 'Patel', '2003-11-25', 'Male');

select* from Students;

-- Insert Five Courses
INSERT INTO Courses (CourseID, CourseName, Credits)
VALUES
(201, 'Database Management System', 4),
(202, 'Data Structures', 4),
(203, 'Operating System', 3),
(204, 'Computer Networks', 3),
(205, 'Machine Learning', 4);

select* from Courses;

-- 7. Enroll Four Students
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, Grade)
VALUES
(1, 101, 201, 'A'),
(2, 102, 202, 'B'),
(3, 103, 205, 'A'),
(4, 104, 203, 'C');

select* from Enrollments;

-- 8. Display Student First Name, Last Name and DOB
SELECT FirstName,LastName,DOB
FROM Students;

-- 9. Display Course Names and Student Names
SELECT
    c.CourseName,
    s.FirstName,
    s.LastName
FROM Enrollments e
JOIN Students s
ON e.StudentID = s.StudentID
JOIN Courses c
ON e.CourseID = c.CourseID;
