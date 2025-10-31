2 question amazon interview
-- Step 1: Create and select database
CREATE DATABASE aischool3;
USE aischool3;

-- Step 2: Create students table
CREATE TABLE students (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  age INT,
  city VARCHAR(100)
);

-- Step 3: Insert records into students
INSERT INTO students (id, name, age, city) VALUES
(1, 'Piyush', 17, 'Dubai'),
(2, 'Chetan', 18, 'Bangalore'),
(3, 'Saksham', 19, 'America'),
(4, 'Aryan', 20, 'New York'),
(5, 'Tushar', 22, 'Malaysia');

-- Step 4: Create courses table
CREATE TABLE courses (
  course_id INT PRIMARY KEY,
  course_name VARCHAR(100),
  student_id INT
);

-- Step 5: Insert records into courses
INSERT INTO courses (course_id, course_name, student_id) VALUES
(1, 'Math', 1),
(2, 'Science', 2),
(3, 'English', 3),
(4, 'IT', 4);

-- Step 6: View students table
SELECT * FROM students;

-- Step 7: View courses table
SELECT * FROM courses;

-- Step 8: INNER JOIN Example
SELECT 
  s.name AS Student_Name,
  s.city AS City,
  c.course_name AS Course
FROM students s
INNER JOIN courses c
ON s.id = c.student_id;

SELECT 
  s.name AS Student_Name,
  s.city AS City,
  c.course_name AS Course
FROM students s
LEFT JOIN courses c
ON s.id = c.student_id

UNION

SELECT 
  s.name AS Student_Name,
  s.city AS City,
  c.course_name AS Course
FROM students s
RIGHT JOIN courses c
ON s.id = c.student_id;
