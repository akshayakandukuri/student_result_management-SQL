-- --------------------------------------------
-- Student Result Management System - SQL Project
-- Author: Akshay’s SQL Practice
-- --------------------------------------------

-- 1. Create Database
CREATE DATABASE StudentResultDB;
USE StudentResultDB;

-- 2. Create Tables
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    roll_no VARCHAR(20) UNIQUE,
    dob DATE,
    department VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks_obtained INT CHECK (marks_obtained >= 0 AND marks_obtained <= 100),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 3. Insert Sample Students
INSERT INTO Students (name, roll_no, dob, department) VALUES
('Rahul Sharma', 'CSE001', '2003-02-15', 'Computer Science'),
('Neha Verma', 'CSE002', '2002-11-23', 'Computer Science'),
('Ankit Singh', 'ECE001', '2003-06-12', 'Electronics');

-- 4. Insert Sample Courses
INSERT INTO Courses (course_name, credits) VALUES
('Database Management System', 4),
('Computer Networks', 3),
('Operating Systems', 4),
('Digital Electronics', 3);

-- 5. Insert Marks for Students
INSERT INTO Marks (student_id, course_id, marks_obtained) VALUES
(1, 1, 85),
(1, 2, 78),
(1, 3, 90),
(2, 1, 88),
(2, 2, 92),
(2, 3, 81),
(3, 1, 70),
(3, 4, 75);

-- 6. View All Students
SELECT * FROM Students;

-- 7. View All Courses
SELECT * FROM Courses;

-- 8. View Marks of a Specific Student
SELECT s.name, c.course_name, m.marks_obtained
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id
WHERE s.student_id = 1;

-- 9. Calculate Average Marks for Each Student
SELECT s.name, AVG(m.marks_obtained) AS average_marks
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
GROUP BY s.name;

-- 10. Assign Grades Based on Marks
SELECT s.name, c.course_name, m.marks_obtained,
       CASE
           WHEN m.marks_obtained >= 90 THEN 'A+'
           WHEN m.marks_obtained >= 80 THEN 'A'
           WHEN m.marks_obtained >= 70 THEN 'B'
           WHEN m.marks_obtained >= 60 THEN 'C'
           ELSE 'F'
       END AS grade
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id;

-- 11. Students Who Failed Any Subject
SELECT DISTINCT s.name
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
WHERE m.marks_obtained < 40;

-- 12. Top Scorers in Each Course
SELECT c.course_name, s.name, m.marks_obtained
FROM Marks m
JOIN Students s ON m.student_id = s.student_id
JOIN Courses c ON m.course_id = c.course_id
WHERE m.marks_obtained = (
    SELECT MAX(marks_obtained) FROM Marks WHERE course_id = c.course_id
);

-- 13. Update Marks
UPDATE Marks SET marks_obtained = 95 WHERE mark_id = 1;

-- 14. Delete a Student (Also Deletes Marks Due to Foreign Key)
DELETE FROM Students WHERE student_id = 3;

-- 15. Drop Tables (Cleanup if needed)
-- DROP TABLE Marks;
-- DROP TABLE Courses;
-- DROP TABLE Students;
