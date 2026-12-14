SELECT d.department_name,
       COUNT(s.student_id) AS number_of_students
FROM departments d
LEFT JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_id
ORDER BY number_of_students DESC;

SELECT c.course_code,
       c.course_name,
       COUNT(e.mark)          AS graded_students,
       ROUND(AVG(e.mark), 1)  AS average_mark,
       MAX(e.mark)            AS highest,
       MIN(e.mark)            AS lowest
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.mark IS NOT NULL
GROUP BY c.course_id
HAVING COUNT(e.mark) >= 2
ORDER BY average_mark DESC;

-- credit-weighted average, only graded marks (Fall 2026 marks are NULL)
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       SUM(c.credits) AS credits_graded,
       ROUND(SUM(e.mark * c.credits) * 1.0 / SUM(c.credits), 1) AS weighted_average
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c     ON e.course_id = c.course_id
WHERE e.mark IS NOT NULL
GROUP BY s.student_id
ORDER BY weighted_average DESC
LIMIT 5;

SELECT student_name, course_code, course_name, semester, mark
FROM student_transcript
WHERE mark < 40
ORDER BY mark;

SELECT grade, COUNT(*) AS how_many
FROM student_transcript
WHERE grade <> 'In progress'
GROUP BY grade
ORDER BY grade;

SELECT d.department_name,
       COUNT(e.mark) AS graded_enrollments,
       SUM(CASE WHEN e.mark >= 40 THEN 1 ELSE 0 END) AS passed,
       ROUND(100.0 * SUM(CASE WHEN e.mark >= 40 THEN 1 ELSE 0 END) / COUNT(e.mark), 1) AS pass_rate_percent
FROM departments d
JOIN courses c     ON d.department_id = c.department_id
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.mark IS NOT NULL
GROUP BY d.department_id
ORDER BY pass_rate_percent DESC;

SELECT course_code, course_name, enrolled, max_students, seats_left
FROM course_seats
WHERE semester = 'Fall 2026'
ORDER BY seats_left;

SELECT i.first_name || ' ' || i.last_name AS instructor,
       d.department_name,
       COUNT(DISTINCT c.course_id)  AS courses_taught,
       COUNT(e.enrollment_id)       AS total_enrollments
FROM instructors i
JOIN departments d ON i.department_id = d.department_id
LEFT JOIN courses c     ON i.instructor_id = c.instructor_id
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY i.instructor_id
ORDER BY total_enrollments DESC;

-- LEFT JOIN + IS NULL finds instructors with no courses
SELECT i.instructor_id, i.first_name, i.last_name
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
WHERE c.course_id IS NULL;

SELECT course_code, course_name
FROM courses
WHERE instructor_id IS NULL;

SELECT student_id, first_name, last_name, status
FROM students
WHERE student_id NOT IN (SELECT student_id FROM enrollments);

-- subquery
SELECT s.first_name || ' ' || s.last_name AS student_name,
       ROUND(AVG(e.mark), 1) AS average_mark
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.mark IS NOT NULL
GROUP BY s.student_id
HAVING AVG(e.mark) > (SELECT AVG(mark) FROM enrollments)
ORDER BY average_mark DESC;

SELECT d.department_name,
       s.first_name || ' ' || s.last_name AS student_name,
       ROUND(SUM(e.mark * c.credits) * 1.0 / SUM(c.credits), 1) AS weighted_average
FROM students s
JOIN departments d ON s.department_id = d.department_id
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c     ON e.course_id = c.course_id
WHERE e.mark IS NOT NULL
GROUP BY s.student_id
HAVING SUM(e.mark * c.credits) * 1.0 / SUM(c.credits) = (
        SELECT MAX(avg_table.w_avg)
        FROM (SELECT s2.department_id AS dept,
                     SUM(e2.mark * c2.credits) * 1.0 / SUM(c2.credits) AS w_avg
              FROM students s2
              JOIN enrollments e2 ON s2.student_id = e2.student_id
              JOIN courses c2     ON e2.course_id = c2.course_id
              WHERE e2.mark IS NOT NULL
              GROUP BY s2.student_id) AS avg_table
        WHERE avg_table.dept = s.department_id)
ORDER BY d.department_name;

SELECT s.first_name || ' ' || s.last_name AS student_name,
       sd.department_name AS student_department,
       c.course_code,
       cd.department_name AS course_department,
       e.semester
FROM enrollments e
JOIN students s     ON e.student_id = s.student_id
JOIN courses c      ON e.course_id = c.course_id
JOIN departments sd ON s.department_id = sd.department_id
JOIN departments cd ON c.department_id = cd.department_id
WHERE s.department_id <> c.department_id
  AND e.semester = 'Fall 2026'
ORDER BY student_name;

-- SEARCH means an index is used, SCAN means the whole table is read
EXPLAIN QUERY PLAN
SELECT * FROM students WHERE last_name = 'Wilson';

EXPLAIN QUERY PLAN
SELECT * FROM enrollments WHERE course_id = 2 AND semester = 'Fall 2025';

EXPLAIN QUERY PLAN
SELECT * FROM students WHERE date_of_birth = '2003-04-12';
