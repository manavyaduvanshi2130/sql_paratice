-- ===========================================
-- DATABASE
-- ===========================================

CREATE DATABASE collage;

USE collage;

-- ===========================================
-- TABLES
-- ===========================================

CREATE TABLE student (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT NOT NULL,
    grade VARCHAR(1),
    city VARCHAR(20)
);

CREATE TABLE dept (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE teacher (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id)
        REFERENCES dept(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- ===========================================
-- INSERT DATA
-- ===========================================

INSERT INTO dept
VALUES
    (101, 'English'),
    (102, 'IT');

INSERT INTO teacher
VALUES
    (101, 'Adam', 101),
    (102, 'Eve', 102);

-- ===========================================
-- CASCADE UPDATE
-- ===========================================

UPDATE dept
SET id = 103
WHERE id = 102;

SELECT * FROM dept;
SELECT * FROM teacher;

-- ===========================================
-- STUDENT DATA
-- ===========================================

INSERT INTO student
VALUES
    (101, 'Anil', 78, 'C', 'Pune'),
    (102, 'Bhumika', 93, 'A', 'Mumbai'),
    (103, 'Chetan', 85, 'B', 'Mumbai'),
    (104, 'Dhruv', 96, 'A', 'Delhi'),
    (105, 'Emanuel', 12, 'F', 'Delhi'),
    (106, 'Farah', 82, 'B', 'Delhi');

-- ===========================================
-- BASIC QUERIES
-- ===========================================

SELECT name, marks
FROM student;

SELECT *
FROM student;

SELECT DISTINCT city
FROM student;

SELECT *
FROM student
WHERE marks > 80;

SELECT *
FROM student
WHERE city = 'Mumbai';

SELECT *
FROM student
WHERE city = 'Mumbai'
   OR marks > 80;

SELECT *
FROM student
WHERE marks + 10 > 100;

SELECT *
FROM student
WHERE marks BETWEEN 80 AND 90;

SELECT *
FROM student
WHERE city IN ('Delhi', 'Mumbai');

SELECT *
FROM student
WHERE city NOT IN ('Delhi', 'Mumbai');

SELECT name, rollno
FROM student
WHERE marks > 75
LIMIT 2;

SELECT *
FROM student
ORDER BY city ASC;

SELECT *
FROM student
ORDER BY marks ASC
LIMIT 2;

-- ===========================================
-- AGGREGATE FUNCTIONS
-- ===========================================

SELECT MAX(marks)
FROM student;

SELECT AVG(marks)
FROM student;

SELECT city,
       COUNT(rollno)
FROM student
GROUP BY city;

SELECT city
FROM student
GROUP BY city;

SELECT city,
       AVG(marks)
FROM student
GROUP BY city
ORDER BY AVG(marks);

SELECT grade,
       COUNT(rollno)
FROM student
GROUP BY grade;

SELECT COUNT(name),
       city
FROM student
GROUP BY city
HAVING MAX(marks) > 90;

-- ===========================================
-- UPDATE
-- ===========================================

SET SQL_SAFE_UPDATES = 0;

UPDATE student
SET grade = 'O'
WHERE grade = 'A';

UPDATE student
SET marks = 12
WHERE rollno = 105;

UPDATE student
SET grade = 'O'
WHERE marks BETWEEN 90 AND 100;

UPDATE student
SET marks = marks + 1;

SELECT *
FROM student;

-- ===========================================
-- DELETE
-- ===========================================

DELETE FROM student
WHERE marks < 33;

-- ===========================================
-- ALTER TABLE
-- ===========================================

ALTER TABLE student
ADD COLUMN age INT NOT NULL DEFAULT 19;

ALTER TABLE student
MODIFY age VARCHAR(2);

ALTER TABLE student
CHANGE COLUMN age stu_age INT;

ALTER TABLE student
DROP COLUMN stu_age;

ALTER TABLE student
CHANGE COLUMN name full_name VARCHAR(50);

DELETE FROM student
WHERE marks < 80;

ALTER TABLE student
DROP COLUMN grade;

-- ===========================================
-- JOINS
-- ===========================================

-- INNER JOIN

SELECT *
FROM dept
INNER JOIN teacher
ON dept.id = teacher.dept_id;

-- LEFT JOIN

SELECT *
FROM dept AS d
LEFT JOIN teacher AS t
ON d.id = t.dept_id;

-- RIGHT JOIN

SELECT *
FROM dept AS d
RIGHT JOIN teacher AS t
ON d.id = t.dept_id;

-- FULL OUTER JOIN

SELECT *
FROM dept AS d
LEFT JOIN teacher AS t
ON d.id = t.dept_id

UNION

SELECT *
FROM dept AS d
RIGHT JOIN teacher AS t
ON d.id = t.dept_id;

-- LEFT EXCLUSIVE JOIN

SELECT *
FROM dept AS d
LEFT JOIN teacher AS t
ON d.id = t.dept_id
WHERE t.id IS NULL;

-- RIGHT EXCLUSIVE JOIN

SELECT *
FROM dept AS d
RIGHT JOIN teacher AS t
ON d.id = t.dept_id
WHERE d.id IS NULL;

-- ===========================================
-- SELF JOIN
-- ===========================================

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(30),
    manager_id INT
);

INSERT INTO employee
VALUES
    (101, 'Adam', 103),
    (102, 'Bob', 104),
    (103, 'Casey', NULL),
    (104, 'Donald', 103);

SELECT
    e.name AS manager_name,
    b.name AS employee_name
FROM employee AS e
JOIN employee AS b
ON e.id = b.manager_id;

-- ===========================================
-- SUB QUERIES
-- ===========================================

SELECT AVG(marks)
FROM student;

SELECT full_name,
       marks
FROM student
WHERE marks > 89;

SELECT full_name,
       marks
FROM student
WHERE marks >
(
    SELECT AVG(marks)
    FROM student
);

SELECT full_name,
       rollno
FROM student
WHERE rollno IN
(
    SELECT rollno
    FROM student
    WHERE rollno % 2 = 0
);

SELECT MAX(marks)
FROM
(
    SELECT *
    FROM student
    WHERE city = 'Delhi'
) AS temp;

SELECT MAX(marks)
FROM student
WHERE city = 'Delhi';

SELECT
    full_name,
    (SELECT MAX(marks) FROM student) AS highest_marks
FROM student;

-- ===========================================
-- VIEW
-- ===========================================

CREATE VIEW view1 AS
SELECT
    rollno,
    full_name,
    marks
FROM student;

SELECT *
FROM view1;

-- ===========================================
-- TRUNCATE (Optional)
-- ===========================================

-- TRUNCATE TABLE student;