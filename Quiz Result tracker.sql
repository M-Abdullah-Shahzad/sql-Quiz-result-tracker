-- Step 1: Drop and recreate database
DROP DATABASE IF EXISTS QuizResultTracker;
CREATE DATABASE QuizResultTracker;
USE QuizResultTracker;

-- Step 2: Drop tables if they exist
DROP TABLE IF EXISTS Scores;
DROP TABLE IF EXISTS Quizzes;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS Subjects;

-- Step 3: Create Tables

-- Subjects Table
CREATE TABLE Subjects (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL UNIQUE CHECK (CHAR_LENGTH(subject_name) >= 3)
);

-- Teachers Table
CREATE TABLE Teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL CHECK (CHAR_LENGTH(name) >= 3),
    email VARCHAR(100) UNIQUE NOT NULL CHECK (email LIKE '%_@__%.__%')
);

-- Students Table
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL CHECK (CHAR_LENGTH(full_name) >= 3),
    email VARCHAR(100) UNIQUE NOT NULL CHECK (email LIKE '%_@__%.__%')
);

-- Quizzes Table
CREATE TABLE Quizzes (
    quiz_id INT AUTO_INCREMENT PRIMARY KEY,
    quiz_title VARCHAR(100) NOT NULL CHECK (CHAR_LENGTH(quiz_title) >= 5),
    total_marks INT NOT NULL CHECK (total_marks > 0 AND total_marks <= 100),
    quiz_date DATE NOT NULL,
    subject_id INT,
    teacher_id INT,
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id) ON DELETE SET NULL,
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id) ON DELETE SET NULL
);

-- Scores Table
CREATE TABLE Scores (
    score_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    quiz_id INT NOT NULL,
    marks_obtained INT NOT NULL CHECK (marks_obtained >= 0 AND marks_obtained <= 100),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (quiz_id) REFERENCES Quizzes(quiz_id) ON DELETE CASCADE
);

-- Step 4: Insert Sample Data

-- Subjects
INSERT INTO Subjects (subject_name) VALUES 
('Mathematics'), 
('Science'), 
('English');

-- Teachers
INSERT INTO Teachers (name, email) VALUES 
('Ali Raza', 'ali.raza@example.com'), 
('Sara Khan', 'sara.khan@example.com');

-- Students
INSERT INTO Students (full_name, email) VALUES 
('Ahmad Ali', 'ahmad.ali@example.com'),
('Zainab Fatima', 'zainab.fatima@example.com'),
('Umar Javed', 'umar.javed@example.com');

-- Quizzes (all total_marks ≤ 100)
INSERT INTO Quizzes (quiz_title, total_marks, quiz_date, subject_id, teacher_id) VALUES 
('Math Quiz 1', 100, '2025-06-01', 1, 1),
('Science Midterm', 100, '2025-06-03', 2, 2),
('English Grammar Test', 80, '2025-06-05', 3, 1);

-- Scores (marks between 0 and 100)
INSERT INTO Scores (student_id, quiz_id, marks_obtained) VALUES 
(1, 1, 85), 
(2, 1, 78),
(3, 1, 90),
(1, 2, 92), 
(2, 2, 88),
(1, 3, 60),
(3, 3, 75);

-- Step 5: Reporting Queries (Using Scores Table, JOINs, GROUP BY, Aggregates)
-- A. Full student-wise quiz result
SELECT 
    st.full_name AS Student,
    q.quiz_title AS Quiz,
    sub.subject_name AS Subject,
    t.name AS Teacher,
    s.marks_obtained AS Marks,
    q.total_marks AS OutOf,
    q.quiz_date
FROM Scores s
JOIN Students st ON s.student_id = st.student_id
JOIN Quizzes q ON s.quiz_id = q.quiz_id
LEFT JOIN Teachers t ON q.teacher_id = t.teacher_id
LEFT JOIN Subjects sub ON q.subject_id = sub.subject_id
ORDER BY st.full_name, q.quiz_date;

-- 1. Student-wise average marks
SELECT 
    st.full_name,
    ROUND(AVG(s.marks_obtained), 2) AS average_marks
FROM Scores s
JOIN Students st ON s.student_id = st.student_id
GROUP BY s.student_id;

-- 2. Quiz-wise highest, lowest, and average marks
SELECT 
    q.quiz_title,
    MAX(s.marks_obtained) AS highest,
    MIN(s.marks_obtained) AS lowest,
    ROUND(AVG(s.marks_obtained), 2) AS average
FROM Scores s
JOIN Quizzes q ON s.quiz_id = q.quiz_id
GROUP BY s.quiz_id;

-- 3. Subject-wise average marks
SELECT 
    sub.subject_name,
    ROUND(AVG(s.marks_obtained), 2) AS average_marks
FROM Scores s
JOIN Quizzes q ON s.quiz_id = q.quiz_id
JOIN Subjects sub ON q.subject_id = sub.subject_id
GROUP BY sub.subject_id;

-- 4. Teacher-wise average student performance
SELECT 
    t.name AS teacher_name,
    ROUND(AVG(s.marks_obtained), 2) AS average_score
FROM Scores s
JOIN Quizzes q ON s.quiz_id = q.quiz_id
JOIN Teachers t ON q.teacher_id = t.teacher_id
GROUP BY t.teacher_id;

-- 5. Student’s best and worst score
SELECT 
    st.full_name,
    MAX(s.marks_obtained) AS best_score,
    MIN(s.marks_obtained) AS lowest_score
FROM Scores s
JOIN Students st ON s.student_id = st.student_id
GROUP BY s.student_id;

-- 6. Quiz-wise number of students who attempted
SELECT 
    q.quiz_title,
    COUNT(s.student_id) AS total_attempts
FROM Scores s
JOIN Quizzes q ON s.quiz_id = q.quiz_id
GROUP BY s.quiz_id;

-- 7. Student average marks per subject
SELECT 
    st.full_name,
    sub.subject_name,
    ROUND(AVG(s.marks_obtained), 2) AS average_marks
FROM Scores s
JOIN Students st ON s.student_id = st.student_id
JOIN Quizzes q ON s.quiz_id = q.quiz_id
JOIN Subjects sub ON q.subject_id = sub.subject_id
GROUP BY s.student_id, sub.subject_id;

-- 8. Subject-wise highest score
SELECT 
    sub.subject_name,
    MAX(s.marks_obtained) AS highest_score
FROM Scores s
JOIN Quizzes q ON s.quiz_id = q.quiz_id
JOIN Subjects sub ON q.subject_id = sub.subject_id
GROUP BY sub.subject_id;

-- 9. Teacher-wise highest score achieved in their quizzes
SELECT 
    t.name AS teacher_name,
    MAX(s.marks_obtained) AS highest_score
FROM Scores s
JOIN Quizzes q ON s.quiz_id = q.quiz_id
JOIN Teachers t ON q.teacher_id = t.teacher_id
GROUP BY t.teacher_id;

-- 10. Student total marks across all quizzes
SELECT 
    st.full_name,
    SUM(s.marks_obtained) AS total_marks
FROM Scores s
JOIN Students st ON s.student_id = st.student_id
GROUP BY s.student_id;
