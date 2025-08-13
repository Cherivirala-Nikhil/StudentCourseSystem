-- Create Database
CREATE DATABASE StudentDB;
USE StudentDB;

-- Create Tables
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert Students
INSERT INTO Students VALUES
(1, 'Alice', 20, 'New York'),
(2, 'Bob', 22, 'Los Angeles'),
(3, 'Charlie', 21, 'Chicago'),
(4, 'David', 23, 'Miami'),
(5, 'Eva', 20, 'Houston');

-- Insert Courses
INSERT INTO Courses VALUES
(101, 'Mathematics', 4),
(102, 'Physics', 3),
(103, 'Computer Science', 5),
(104, 'English Literature', 3),
(105, 'History', 2);

-- Insert Enrollments
INSERT INTO Enrollments VALUES
(1, 1, 101, '2025-01-10'),
(2, 1, 103, '2025-01-12'),
(3, 2, 102, '2025-02-01'),
(4, 3, 103, '2025-02-05'),
(5, 4, 104, '2025-02-10'),
(6, 5, 105, '2025-02-15'),
(7, 3, 101, '2025-02-20'),
(8, 2, 103, '2025-02-25');

-- 1. View all students
SELECT * FROM Students;

-- 2. View all courses
SELECT * FROM Courses;

-- 3. View all enrollments
SELECT * FROM Enrollments;

-- 4. Courses taken by Alice
SELECT s.name, c.course_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE s.name = 'Alice';

-- 5. Students with their enrolled course count
SELECT s.name, COUNT(e.course_id) AS total_courses
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.name;

-- 6. List all students with their courses
SELECT s.name, c.course_name, e.enrollment_date
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- 7. Count students in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- 8. Average age of students
SELECT AVG(age) AS avg_age FROM Students;

-- 9. Most popular course
SELECT c.course_name, COUNT(e.student_id) AS student_count
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY student_count DESC
LIMIT 1;

-- 10. Students from New York
SELECT * FROM Students WHERE city = 'New York';

-- 11. Courses with more than 3 credits
SELECT * FROM Courses WHERE credits > 3;

-- 12. Enrollments in February 2025
SELECT * FROM Enrollments
WHERE MONTH(enrollment_date) = 2 AND YEAR(enrollment_date) = 2025;
