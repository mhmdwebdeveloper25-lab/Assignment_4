-- Part 1:
-- Task 1
CREATE DATABASE university_db;

-- Part 2:
-- Task 2
CREATE TABLE departments(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30) NOT NULL
);

-- Task 3
CREATE TABLE courses(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(30) NOT NULL,
    credits INT NOT NULL DEFAULT 3,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments (dept_id) ON DELETE CASCADE
);

-- Task 4
CREATE TABLE students(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL
);

-- Task 5
CREATE TABLE enrollments(
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses (course_id) ON DELETE CASCADE
);

-- Task 6
CREATE TABLE health_records(
    record_id INT PRIMARY KEY,
    student_id INT,
    blood_group VARCHAR(3),
    FOREIGN KEY (student_id) REFERENCES students (student_id) ON DELETE CASCADE
);

-- Part 3
-- Task 7
INSERT INTO departments
VALUES (1, "computer science"),
       (2, "mathematics"),
       (3, "physics");

INSERT INTO courses
VALUES (1, "database systems", 4, 1),
       (2, "algorithms", 3, 1),
       (3, "calculus", 4, 2),
       (4, "quantum mechanics", 5, 3);

INSERT INTO students
VALUES (1, "alice"),
       (2, "bob"),
       (3, "charlie"),
       (4, "samy"),
       (5, "eva");

INSERT INTO enrollments
VALUES (1, 1, 1),
       (2, 1, 2),
       (3, 2, 1),
       (4, 3, 2),
       (5, 3, 3),
       (6, 4, 3),
       (7, 4, 4),
       (8, 5, NULL);

INSERT INTO health_records
VALUES (1, 1, "A+"),
       (2, 2,"B+"),
       (3, 3,"O-"),
       (4, 4,"AB+"),
       (5, 5,"A-");

-- Part 4
-- Task 8
-- 1-
SELECT students.student_name, health_records.blood_group
FROM health_records INNER JOIN students
ON health_records.student_id = students.student_id;

-- 2-
SELECT students.student_name, health_records.blood_group, courses.course_name
FROM students
INNER JOIN health_records
	ON health_records.student_id = students.student_id
INNER JOIN enrollments
	ON enrollments.student_id = students.student_id
INNER JOIN courses
	ON enrollments.course_id = courses.course_id;

-- Task 9
SELECT students.student_name, courses.course_name
FROM students
LEFT JOIN enrollments
    ON enrollments.student_id = students.student_id
LEFT JOIN courses
    ON enrollments.course_id = courses.course_id;

-- Task 10
SELECT students.student_name, courses.course_name
FROM students
RIGHT JOIN enrollments
    ON enrollments.student_id = students.student_id
RIGHT JOIN courses
    ON enrollments.course_id = courses.course_id;

-- Task 11
DELETE FROM departments
WHERE dept_id = 3;
-- department with id = 3 will be deleted
-- then courses with dept_id = 3 is deleted also
-- then enrollments with course_id that is deleted is also deleted

-- Task 12
DELETE FROM students
WHERE student_id = 1;
-- student with id = 1 will be deleted
-- then health_records with student_id = 1 is deleted also
-- then enrollments with student_id that is deleted is also deleted

-- Part 5
-- Task 15
SELECT COUNT(student_id) AS total_num_students
FROM students;

SELECT AVG(credits) AS average_credits
FROM courses;

SELECT MAX(credits) AS maximum_credit
FROM courses;

SELECT MIN(credits) AS minimum_credit
FROM courses;

SELECT COUNT(student_id)
FROM health_records
WHERE blood_group = "A+";