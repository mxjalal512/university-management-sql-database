PRAGMA foreign_keys = ON;

-- constraint tests: UNIQUE, CHECK, NOT NULL, FOREIGN KEY
INSERT INTO students (first_name, last_name, email, date_of_birth, enrollment_year, department_id)
VALUES ('Fake', 'Emma', 'emma.wilson@uni.edu', '2004-01-01', 2025, 1);

UPDATE enrollments SET mark = 150 WHERE enrollment_id = 1;

INSERT INTO courses (course_code, course_name, credits, department_id)
VALUES ('XX999', 'Impossible Course', 10, 1);

UPDATE students SET status = 'missing' WHERE student_id = 1;

INSERT INTO students (first_name, last_name, email, date_of_birth, enrollment_year, department_id)
VALUES ('NoLastName', NULL, 'nolastname@uni.edu', '2004-01-01', 2025, 1);

INSERT INTO enrollments (student_id, course_id, semester)
VALUES (999, 1, 'Fall 2026');

DELETE FROM departments WHERE department_id = 1;

DELETE FROM courses WHERE course_code = 'CS201';

INSERT INTO enrollments (student_id, course_id, semester)
VALUES (3, 3, 'Fall 2026');

-- trigger tests
INSERT INTO enrollments (student_id, course_id, semester)
VALUES (3, 4, 'Fall 2026');

INSERT INTO enrollments (student_id, course_id, semester)
VALUES (20, 1, 'Fall 2026');

INSERT INTO enrollments (student_id, course_id, semester)
VALUES (19, 2, 'Fall 2026');
