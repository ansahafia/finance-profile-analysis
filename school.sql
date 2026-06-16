create database school;
USE school;


CREATE TABLE student(
student_id INT PRIMARY KEY NOT NULL,
full_name VARCHAR(255),
programme VARCHAR (255),
 year_of_study VARCHAR(255));
 
 CREATE TABLE RESULTS(
 result_id INT PRIMARY KEY NOT NULL,
 student_id INT,
 course_name VARCHAR (255),
 score INT);
 
use school;
INSERT INTO student
VALUES
(1, 'Angela Mensah', 'Data Analytics', 3),
(2, 'Joseph Owusu', 'Computer Science', 2),
(3, 'Patricia Addo', 'Information Systems', 4),
(4, 'Samuel Agyeman', 'Software Engineering', 1),
(5, 'Naomi Darko', 'Cybersecurity', 3),
(6, 'Richard Ofori', 'Information Technology', 2),
(7, 'Gloria Nyarko', 'Data Science', 4),
(8, 'Daniel Appiah', 'Computer Engineering', 1);

use school;
INSERT INTO results
VALUES
(101, 1, 'Database Systems', 85),
(102, 2, 'Programming Fundamentals', 49),
(103, 3, 'Information Security', 91),
(104, 4, 'Web Development', 70),
(105, 5, 'Network Administration', 64),
(106, 6, 'Database Systems', 58),
(107, 7, 'Machine Learning', 95),
(108, 8, 'Computer Architecture', 40);

select * from student;
 
 select * from results;

-- Show all students and their scores, sorted highest to lowest
use school;
SELECT full_name, score
FROM student
JOIN results ON student.student_id = results.student_id
ORDER BY score DESC;


--  Find students who scored below 50 in any course

use school;
SELECT full_name, score
FROM student
JOIN results ON student.student_id = results.student_id
WHERE score < 50;


-- Calculate the average score per course

SELECT course_name, AVG(score) AS average_score
FROM results
GROUP BY course_name;

--  Find the highest and lowest score recorded across all courses

SELECT MAX(score) AS highest_score, MIN(score) AS lowest_score
FROM results;

