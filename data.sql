-- run schema.sql before this file
PRAGMA foreign_keys = ON;

INSERT INTO departments (department_id, department_name, building) VALUES
(1, 'Computer Science', 'Block A'),
(2, 'Mathematics',      'Block B'),
(3, 'Physics',          'Block C'),
(4, 'Business',         'Block D'),
(5, 'Biology',          'Block E');

INSERT INTO instructors (instructor_id, first_name, last_name, email, hire_date, salary, department_id) VALUES
(1, 'Sarah',  'Mitchell', 'sarah.mitchell@uni.edu', '2015-09-01', 72000, 1),
(2, 'Peter',  'Hughes',   'peter.hughes@uni.edu',   '2018-01-15', 65000, 1),
(3, 'Laura',  'Bennett',  'laura.bennett@uni.edu',  '2012-09-01', 78000, 2),
(4, 'David',  'Fischer',  'david.fischer@uni.edu',  '2019-02-01', 61000, 2),
(5, 'Sofia',  'Rossi',    'sofia.rossi@uni.edu',    '2016-09-01', 70000, 3),
(6, 'James',  'Carter',   'james.carter@uni.edu',   '2014-09-01', 68000, 4),
(7, 'Helen',  'Walker',   'helen.walker@uni.edu',   '2020-09-01', 60000, 4),
(8, 'Tom',    'Becker',   'tom.becker@uni.edu',     '2017-09-01', 66000, 5);

INSERT INTO students (student_id, first_name, last_name, email, date_of_birth, enrollment_year, status, department_id) VALUES
(1,  'Emma',     'Wilson',   'emma.wilson@uni.edu',     '2003-04-12', 2024, 'active',    1),
(2,  'Liam',     'Johnson',  'liam.johnson@uni.edu',    '2002-11-03', 2023, 'active',    1),
(3,  'Olivia',   'Brown',    'olivia.brown@uni.edu',    '2004-02-20', 2025, 'active',    1),
(4,  'Noah',     'Davis',    'noah.davis@uni.edu',      '2003-07-15', 2024, 'active',    1),
(5,  'Ava',      'Martinez', 'ava.martinez@uni.edu',    '2002-09-30', 2023, 'active',    1),
(6,  'Ethan',    'Garcia',   'ethan.garcia@uni.edu',    '2003-01-25', 2024, 'active',    1),
(7,  'Mia',      'Thompson', 'mia.thompson@uni.edu',    '2004-05-18', 2025, 'active',    2),
(8,  'Lucas',    'Schmidt',  'lucas.schmidt@uni.edu',   '2003-08-09', 2024, 'active',    2),
(9,  'Sophia',   'Clarke',   'sophia.clarke@uni.edu',   '2002-12-14', 2023, 'active',    2),
(10, 'Mason',    'Lee',      'mason.lee@uni.edu',       '2004-03-22', 2025, 'active',    3),
(11, 'Isabella', 'Moreau',   'isabella.moreau@uni.edu', '2003-06-06', 2024, 'active',    3),
(12, 'Logan',    'Murray',   'logan.murray@uni.edu',    '2002-10-19', 2023, 'active',    3),
(13, 'Amelia',   'Taylor',   'amelia.taylor@uni.edu',   '2003-09-27', 2024, 'active',    4),
(14, 'Jacob',    'Anderson', 'jacob.anderson@uni.edu',  '2004-01-08', 2025, 'active',    4),
(15, 'Harper',   'Thomas',   'harper.thomas@uni.edu',   '2002-05-29', 2023, 'active',    4),
(16, 'Daniel',   'Moore',    'daniel.moore@uni.edu',    '2003-03-11', 2024, 'active',    4),
(17, 'Chloe',    'Jackson',  'chloe.jackson@uni.edu',   '2004-07-02', 2025, 'active',    5),
(18, 'Henry',    'White',    'henry.white@uni.edu',     '2003-11-23', 2024, 'active',    5),
(19, 'Zara',     'Hamilton', 'zara.hamilton@uni.edu',   '2001-08-16', 2021, 'graduated', 1),
(20, 'Ben',      'Harris',   'ben.harris@uni.edu',      '2002-02-05', 2023, 'active',    2);


INSERT INTO courses (course_id, course_code, course_name, credits, max_students, department_id, instructor_id) VALUES
(1,  'CS101',   'Introduction to Programming', 4, 30, 1, 1),
(2,  'CS201',   'Database Systems',            4, 25, 1, 1),
(3,  'CS220',   'Data Structures',             4, 25, 1, 2),
(4,  'CS305',   'Machine Learning',            3,  5, 1, 2),
(5,  'MATH101', 'Calculus I',                  4, 40, 2, 3),
(6,  'MATH210', 'Linear Algebra',              3, 30, 2, 4),
(7,  'MATH310', 'Statistics',                  3, 30, 2, 3),
(8,  'PHY101',  'Mechanics',                   4, 30, 3, 5),
(9,  'BUS101',  'Principles of Management',    3, 40, 4, 6),
(10, 'BUS220',  'Marketing Basics',            3, 35, 4, 6),
(11, 'BUS400',  'Special Topics in Business',  2, 20, 4, NULL),
(12, 'BIO101',  'Cell Biology',                4, 30, 5, 8),
(13, 'BIO210',  'Genetics',                    3, 30, 5, 8);

INSERT INTO enrollments (student_id, course_id, semester, enrollment_date, mark) VALUES
(3,  1,  'Fall 2025', '2025-09-01', 72),
(3,  5,  'Fall 2025', '2025-09-01', 70),
(7,  5,  'Fall 2025', '2025-09-02', 58),
(10, 8,  'Fall 2025', '2025-09-02', 66),
(14, 9,  'Fall 2025', '2025-09-03', 64),
(17, 12, 'Fall 2025', '2025-09-03', 75),
(1,  2,  'Fall 2025', '2025-09-01', 78),
(4,  2,  'Fall 2025', '2025-09-01', 55),
(6,  2,  'Fall 2025', '2025-09-02', 83),
(2,  3,  'Fall 2025', '2025-09-02', 69),
(5,  3,  'Fall 2025', '2025-09-03', 45),
(8,  6,  'Fall 2025', '2025-09-02', 62),
(9,  7,  'Fall 2025', '2025-09-03', 71),
(11, 8,  'Fall 2025', '2025-09-01', 59),
(12, 8,  'Fall 2025', '2025-09-01', 48),
(13, 9,  'Fall 2025', '2025-09-04', 68),
(15, 10, 'Fall 2025', '2025-09-04', 74),
(16, 10, 'Fall 2025', '2025-09-04', 52),
(18, 12, 'Fall 2025', '2025-09-03', 61),
(20, 7,  'Fall 2025', '2025-09-05', 38);

INSERT INTO enrollments (student_id, course_id, semester, enrollment_date, mark) VALUES
(3,  2,  'Spring 2026', '2026-01-19', 63),
(1,  3,  'Spring 2026', '2026-01-19', 74),
(4,  3,  'Spring 2026', '2026-01-20', 58),
(6,  3,  'Spring 2026', '2026-01-20', 80),
(2,  4,  'Spring 2026', '2026-01-21', 71),
(5,  2,  'Spring 2026', '2026-01-21', 51),
(7,  6,  'Spring 2026', '2026-01-19', 60),
(8,  7,  'Spring 2026', '2026-01-20', 77),
(9,  6,  'Spring 2026', '2026-01-20', 68),
(10, 5,  'Spring 2026', '2026-01-22', 54),
(11, 5,  'Spring 2026', '2026-01-22', 66),
(12, 5,  'Spring 2026', '2026-01-22', 40),
(13, 10, 'Spring 2026', '2026-01-21', 70),
(14, 9,  'Spring 2026', '2026-01-21', 61),
(15, 9,  'Spring 2026', '2026-01-23', 57),
(16, 9,  'Spring 2026', '2026-01-23', 63),
(17, 13, 'Spring 2026', '2026-01-20', 79),
(18, 13, 'Spring 2026', '2026-01-20', 64);

-- Fall 2026 has no marks yet (NULL)
INSERT INTO enrollments (student_id, course_id, semester, enrollment_date, mark) VALUES
(1,  4,  'Fall 2026', '2026-09-01', NULL),
(2,  4,  'Fall 2026', '2026-09-01', NULL),
(4,  4,  'Fall 2026', '2026-09-02', NULL),
(5,  4,  'Fall 2026', '2026-09-02', NULL),
(6,  4,  'Fall 2026', '2026-09-02', NULL),
(3,  3,  'Fall 2026', '2026-09-03', NULL),
(3,  6,  'Fall 2026', '2026-09-03', NULL),
(7,  7,  'Fall 2026', '2026-09-03', NULL),
(8,  1,  'Fall 2026', '2026-09-04', NULL),
(9,  7,  'Fall 2026', '2026-09-04', NULL),
(10, 6,  'Fall 2026', '2026-09-04', NULL),
(11, 8,  'Fall 2026', '2026-09-05', NULL),
(12, 5,  'Fall 2026', '2026-09-05', NULL),
(13, 10, 'Fall 2026', '2026-09-05', NULL),
(14, 10, 'Fall 2026', '2026-09-06', NULL),
(15, 10, 'Fall 2026', '2026-09-06', NULL),
(17, 1,  'Fall 2026', '2026-09-06', NULL),
(18, 1,  'Fall 2026', '2026-09-07', NULL);

-- suspend Ben last, because the trigger would block his old enrollment
UPDATE students SET status = 'suspended' WHERE student_id = 20;