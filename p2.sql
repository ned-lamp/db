
-- DATABASE: College Demo
-- Demonstrates: Table, View, Index, Sequence, Synonym, Constraints
-- and 10+ SQL DML Queries (INSERT, UPDATE, DELETE, SELECT)

-- Drop old objects (if exist)
DROP TABLE Enrollment CASCADE CONSTRAINTS;
DROP TABLE Course CASCADE CONSTRAINTS;
DROP TABLE Student CASCADE CONSTRAINTS;
DROP SEQUENCE seq_student_id;
DROP SEQUENCE seq_course_id;
DROP VIEW v_student_course;
DROP SYNONYM stud;

-- 1. CREATE SEQUENCES (for auto IDs)
CREATE SEQUENCE seq_student_id
START WITH 1
INCREMENT BY 1;

CREATE SEQUENCE seq_course_id
START WITH 100
INCREMENT BY 1;

-- 2. CREATE TABLES WITH CONSTRAINTS

-- STUDENT TABLE
CREATE TABLE Student (
    student_id NUMBER PRIMARY KEY,
    name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) UNIQUE,
    age NUMBER CHECK (age >= 16)
);

-- COURSE TABLE
CREATE TABLE Course (
    course_id NUMBER PRIMARY KEY,
    course_name VARCHAR2(50) NOT NULL,
    credits NUMBER CHECK (credits BETWEEN 1 AND 5)
);

-- ENROLLMENT TABLE (Many-to-Many)
CREATE TABLE Enrollment (
    enroll_id NUMBER PRIMARY KEY,
    student_id NUMBER REFERENCES Student(student_id) ON DELETE CASCADE,
    course_id NUMBER REFERENCES Course(course_id),
    grade CHAR(2)
);

-- 3. CREATE INDEX
CREATE INDEX idx_course_name ON Course(course_name);

-- 4. CREATE SYNONYM
CREATE SYNONYM stud FOR Student;

-- 5. INSERT DATA USING SEQUENCE
INSERT INTO Student VALUES (seq_student_id.NEXTVAL, 'Ayush Ahirrao', 'ayush@example.com', 21);
INSERT INTO Student VALUES (seq_student_id.NEXTVAL, 'Nikhil Rajput', 'nikhil@example.com', 22);
INSERT INTO Student VALUES (seq_student_id.NEXTVAL, 'Nilesh Palkar', 'nilesh@example.com', 20);

INSERT INTO Course VALUES (seq_course_id.NEXTVAL, 'Database Systems', 4);
INSERT INTO Course VALUES (seq_course_id.NEXTVAL, 'Computer Networks', 3);
INSERT INTO Course VALUES (seq_course_id.NEXTVAL, 'Operating Systems', 4);

-- Enroll students
INSERT INTO Enrollment VALUES (1, 1, 100, 'A');
INSERT INTO Enrollment VALUES (2, 2, 101, 'B');
INSERT INTO Enrollment VALUES (3, 3, 102, 'A');

-- 6. CREATE VIEW
CREATE VIEW v_student_course AS
SELECT s.name AS student_name,
       c.course_name,
       e.grade
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id;

-- 7. DML QUERIES

-- SELECT all students
SELECT * FROM stud;

-- SELECT students with grade 'A'
SELECT * FROM v_student_course WHERE grade = 'A';

-- UPDATE student email
UPDATE stud SET email = 'ayush.ahirrao@example.com' WHERE name = 'Ayush Ahirrao';

-- DELETE a course (cascade delete enrollment)
DELETE FROM Course WHERE course_id = 101;

-- Add a new student and enroll
INSERT INTO stud VALUES (seq_student_id.NEXTVAL, 'Rahul Patil', 'rahul@example.com', 23);
INSERT INTO Enrollment VALUES (4, 4, 100, 'B');

-- Show students older than 20
SELECT name, age FROM stud WHERE age > 20;

-- Count total students
SELECT COUNT(*) AS total_students FROM stud;

-- Show courses with more than 3 credits
SELECT * FROM Course WHERE credits > 3;

-- Change grade of a student
UPDATE Enrollment SET grade = 'A+' WHERE enroll_id = 2;

-- Delete a student and verify cascade delete
DELETE FROM stud WHERE student_id = 1;

-- 8. SELECT VIEW AGAIN TO SEE FINAL DATA
SELECT * FROM v_student_course;

-- END OF FILE
