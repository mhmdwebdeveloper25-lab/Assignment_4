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
    FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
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