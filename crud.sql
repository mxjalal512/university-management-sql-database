PRAGMA foreign_keys = ON;

-- CREATE
INSERT INTO students (first_name, last_name, email, date_of_birth, enrollment_year, department_id)
VALUES ('Kevin', 'Murphy', 'kevin.murphy@uni.edu', '2005-03-14', 2026,
        (SELECT department_id FROM departments WHERE department_name = 'Computer Science'));

INSERT INTO courses (course_code, course_name, credits, department_id, instructor_id)
VALUES ('CS350', 'Cloud Computing', 3,
        (SELECT department_id FROM departments WHERE department_name = 'Computer Science'),
        (SELECT instructor_id FROM instructors WHERE email = 'peter.hughes@uni.edu'));

INSERT INTO enrollments (student_id, course_id, semester)
VALUES ((SELECT student_id FROM students WHERE email = 'kevin.murphy@uni.edu'),
        (SELECT course_id FROM courses WHERE course_code = 'CS101'),
        'Fall 2026');

SELECT * FROM students WHERE email = 'kevin.murphy@uni.edu';
SELECT * FROM courses WHERE course_code = 'CS350';
SELECT * FROM student_transcript WHERE student_name = 'Kevin Murphy';

-- READ
SELECT s.student_id,
       s.first_name,
       s.last_name,
       s.enrollment_year,
       s.status,
       d.department_name
FROM students s
JOIN departments d ON s.department_id = d.department_id
ORDER BY d.department_name, s.last_name;

SELECT c.course_code,
       c.course_name,
       c.credits,
       d.department_name,
       i.first_name || ' ' || i.last_name AS instructor
FROM courses c
JOIN departments d ON c.department_id = d.department_id
LEFT JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY c.course_code;

SELECT s.student_id,
       s.first_name,
       s.last_name,
       e.mark
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_id = c.course_id
WHERE c.course_code = 'CS201'
  AND e.semester = 'Fall 2025'
ORDER BY e.mark DESC;

SELECT course_code, course_name, credits, semester, mark, grade
FROM student_transcript
WHERE student_name = 'Olivia Brown'
ORDER BY semester;

SELECT s.first_name, s.last_name, s.enrollment_year
FROM students s
JOIN departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science'
  AND s.status = 'active'
  AND s.enrollment_year >= 2024
ORDER BY s.enrollment_year, s.last_name;

SELECT student_name, course_code, semester, mark
FROM student_transcript
WHERE semester IN ('Fall 2025', 'Spring 2026')
  AND mark BETWEEN 60 AND 79
ORDER BY mark DESC;

SELECT student_id, first_name, last_name, email
FROM students
WHERE last_name LIKE 'M%';

-- UPDATE
UPDATE enrollments
SET mark = 68
WHERE student_id = (SELECT student_id FROM students WHERE email = 'kevin.murphy@uni.edu')
  AND course_id = (SELECT course_id FROM courses WHERE course_code = 'CS101')
  AND semester = 'Fall 2026';

SELECT course_code, semester, mark, grade
FROM student_transcript
WHERE student_name = 'Kevin Murphy';

UPDATE courses
SET max_students = 45
WHERE course_code = 'MATH101';

SELECT first_name, last_name, salary FROM instructors
WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Mathematics');

UPDATE instructors
SET salary = ROUND(salary * 1.03)
WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Mathematics');

SELECT first_name, last_name, salary FROM instructors
WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Mathematics');

-- DELETE: deleting a student also deletes their enrollments 
DELETE FROM enrollments
WHERE student_id = (SELECT student_id FROM students WHERE email = 'jacob.anderson@uni.edu')
  AND course_id = (SELECT course_id FROM courses WHERE course_code = 'BUS220')
  AND semester = 'Fall 2026';

DELETE FROM courses WHERE course_code = 'CS350';

SELECT COUNT(*) AS kevin_enrollments_before
FROM enrollments
WHERE student_id = (SELECT student_id FROM students WHERE email = 'kevin.murphy@uni.edu');

DELETE FROM students WHERE email = 'kevin.murphy@uni.edu';

SELECT COUNT(*) AS enrollments_left_for_deleted_student
FROM enrollments
WHERE student_id NOT IN (SELECT student_id FROM students);