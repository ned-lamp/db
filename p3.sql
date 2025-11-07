-- College Database Example
-- Demonstrates: Joins, Subqueries, and Views
-- Compatible with Oracle and MySQL (differences mentioned in comments)

-- Drop old tables and views
-- Oracle supports CASCADE CONSTRAINTS, MySQL does not.
-- MySQL: DROP TABLE IF EXISTS enrollment;
DROP VIEW IF EXISTS v_student_course;
DROP TABLE enrollment CASCADE CONSTRAINTS;
DROP TABLE course CASCADE CONSTRAINTS;
DROP TABLE student CASCADE CONSTRAINTS;

-- Create tables
CREATE TABLE student (
    sid INT PRIMARY KEY,
    sname VARCHAR(50),
    age INT
);

CREATE TABLE course (
    cid INT PRIMARY KEY,
    cname VARCHAR(50),
    credits INT
);

CREATE TABLE enrollment (
    sid INT,
    cid INT,
    grade CHAR(2),
    FOREIGN KEY (sid) REFERENCES student(sid),
    FOREIGN KEY (cid) REFERENCES course(cid)
);

-- Insert sample data
INSERT INTO student VALUES (1, 'Ayush', 21);
INSERT INTO student VALUES (2, 'Nikhil', 22);
INSERT INTO student VALUES (3, 'Nilesh', 20);
INSERT INTO student VALUES (4, 'Rahul', 19);

INSERT INTO course VALUES (101, 'DBMS', 4);
INSERT INTO course VALUES (102, 'Networks', 3);
INSERT INTO course VALUES (103, 'AI', 4);

INSERT INTO enrollment VALUES (1, 101, 'A');
INSERT INTO enrollment VALUES (1, 102, 'B');
INSERT INTO enrollment VALUES (2, 103, 'A');
INSERT INTO enrollment VALUES (3, 101, 'C');

-- Create a view
CREATE VIEW v_student_course AS
SELECT s.sname, c.cname, e.grade
FROM student s
JOIN enrollment e ON s.sid = e.sid
JOIN course c ON e.cid = c.cid;

-- 1. Inner Join: students who have enrolled
SELECT s.sname, c.cname, e.grade
FROM student s
INNER JOIN enrollment e ON s.sid = e.sid
INNER JOIN course c ON e.cid = c.cid;

-- 2. Left Join: all students, even if not enrolled
SELECT s.sname, c.cname
FROM student s
LEFT JOIN enrollment e ON s.sid = e.sid
LEFT JOIN course c ON e.cid = c.cid;

-- 3. Right Join: all courses, even if no one enrolled
SELECT s.sname, c.cname
FROM student s
RIGHT JOIN enrollment e ON s.sid = e.sid
RIGHT JOIN course c ON e.cid = c.cid;

-- 4. Full Outer Join: all students and all courses
-- Oracle supports FULL OUTER JOIN directly.
-- MySQL does not support FULL OUTER JOIN.
-- MySQL equivalent:
-- SELECT s.sname, c.cname
-- FROM student s
-- LEFT JOIN enrollment e ON s.sid = e.sid
-- LEFT JOIN course c ON e.cid = c.cid
-- UNION
-- SELECT s.sname, c.cname
-- FROM student s
-- RIGHT JOIN enrollment e ON s.sid = e.sid
-- RIGHT JOIN course c ON e.cid = c.cid;
SELECT s.sname, c.cname
FROM student s
FULL OUTER JOIN enrollment e ON s.sid = e.sid
FULL OUTER JOIN course c ON e.cid = c.cid;

-- 5. Subquery (single-row): student with max age
SELECT sname, age
FROM student
WHERE age = (SELECT MAX(age) FROM student);

-- 6. Subquery (multi-row): students enrolled in courses with credits >= 4
SELECT sname
FROM student
WHERE sid IN (
    SELECT sid FROM enrollment
    WHERE cid IN (SELECT cid FROM course WHERE credits >= 4)
);

-- 7. Correlated subquery: students with more than 1 enrollment
SELECT sname
FROM student s
WHERE 1 < (SELECT COUNT(*) FROM enrollment e WHERE e.sid = s.sid);

-- 8. View: show student and course with grades
SELECT * FROM v_student_course;

-- 9. Update using subquery: increase age of students who took AI
UPDATE student
SET age = age + 1
WHERE sid IN (
    SELECT sid FROM enrollment
    WHERE cid = (SELECT cid FROM course WHERE cname = 'AI')
);

-- 10. Delete using subquery: remove students not enrolled anywhere
DELETE FROM student
WHERE sid NOT IN (SELECT sid FROM enrollment);

-- Check final data
SELECT * FROM student;
SELECT * FROM v_student_course;
