CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    major VARCHAR(50)
);

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    credit INT
);

CREATE TABLE enrollments (
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    score NUMERIC(5,2)
);

INSERT INTO students (full_name, major)
VALUES
('Nguyen Van A', 'Information Technology'),
('Tran Thi B', 'Business Administration'),
('Le Van C', 'Information Technology'),
('Pham Thi D', 'Accounting');

INSERT INTO courses (course_name, credit)
VALUES
('Database Systems', 3),
('Java Programming', 4),
('Business Management', 3),
('Accounting Principles', 3);

INSERT INTO enrollments (student_id, course_id, score)
VALUES
(1, 1, 8.5),
(1, 2, 9.0),
(2, 3, 7.0),
(3, 1, 8.0),
(3, 2, 7.5),
(4, 4, 6.5);

SELECT
    s.full_name AS "Ten sinh vien",
    c.course_name AS "Mon hoc",
    e.score AS "Diem"
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON c.course_id = e.course_id;

SELECT
    s.full_name,
    AVG(e.score) AS average_score,
    MAX(e.score) AS highest_score,
    MIN(e.score) AS lowest_score
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name;

SELECT
    s.major,
    AVG(e.score) AS average_score
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
GROUP BY s.major
HAVING AVG(e.score) > 7.5;

SELECT
    s.full_name,
    c.course_name,
    c.credit,
    e.score
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON c.course_id = e.course_id;

SELECT
    s.full_name,
    AVG(e.score) AS average_score
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.score) >
(
    SELECT AVG(score)
    FROM enrollments
);