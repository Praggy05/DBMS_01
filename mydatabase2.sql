
USE students;

-- Student Table
CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    department VARCHAR(255)
);

-- Course Table
CREATE TABLE course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    credit_hour INT NOT NULL
);

-- Enrollment Table
CREATE TABLE enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES course(course_id)
);

-- Insert Students
INSERT INTO student (student_id, name, age, department)
VALUES
(1,'Pragun Dhungana',22,'IT'),
(2,'Sudhan Adhikari',20,'Software'),
(3,'Sudeep Gautam',21,'Civil');

SELECT * FROM student;

-- Insert Courses
INSERT INTO course (course_id, name, credit_hour)
VALUES
(1,'DBMS',3),
(2,'JAVA',3),
(3,'DSA',3);

SELECT * FROM course;

-- Oldest Student
SELECT *
FROM student
ORDER BY age DESC
LIMIT 1;

-- Enrollment
INSERT INTO enrollment(student_id,course_id)
VALUES
(1,1),
(1,2),
(2,2),
(2,3),
(3,1),
(3,3);

SELECT * FROM enrollment;
-- Remove Age
ALTER TABLE student
DROP COLUMN age;

-- Rename Course Table
ALTER TABLE course
RENAME TO courses;

-- Add CHECK Constraint
ALTER TABLE courses
ADD CONSTRAINT chk_credit_hour
CHECK (credit_hour >= 1);

-- Update One Phone Number
UPDATE student
SET phone_number='555-9999'
WHERE student_id=1;

-- Update All Phone Numbers
UPDATE student
SET phone_number =
CASE student_id
    WHEN 1 THEN '9827394901'
    WHEN 2 THEN '9827394900'
    WHEN 3 THEN '9811017985'
END
WHERE student_id IN (1,2,3);

SELECT * FROM student;

-- Add Age Again
ALTER TABLE student
ADD age INT;

UPDATE student
SET age =
CASE student_id
    WHEN 1 THEN 22
    WHEN 2 THEN 21
    WHEN 3 THEN 20
END
WHERE student_id IN (1,2,3);

-- Increase Credit Hours
UPDATE courses
SET credit_hour = credit_hour + 1
WHERE credit_hour = 3;

-- Set DSA Credit Hour to 5
UPDATE courses
SET credit_hour = 5
WHERE name='DSA';

SELECT * FROM courses;

-- Delete Student (will delete only if record exists)
DELETE FROM student
WHERE name='Hridaya Shrestha';