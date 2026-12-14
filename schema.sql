PRAGMA foreign_keys = ON;

-- drop old objects first 
DROP TRIGGER IF EXISTS trg_check_capacity;
DROP TRIGGER IF EXISTS trg_check_student_active;
DROP VIEW IF EXISTS student_transcript;
DROP VIEW IF EXISTS course_seats;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    department_name TEXT NOT NULL UNIQUE,
    building        TEXT NOT NULL
);

CREATE TABLE instructors (
    instructor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name    TEXT NOT NULL,
    last_name     TEXT NOT NULL,
    email         TEXT NOT NULL UNIQUE CHECK (email LIKE '%_@_%'),
    hire_date     TEXT NOT NULL,
    salary        INTEGER NOT NULL CHECK (salary > 0),
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE students (
    student_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    email           TEXT NOT NULL UNIQUE CHECK (email LIKE '%_@_%'),
    date_of_birth   TEXT NOT NULL,
    enrollment_year INTEGER NOT NULL CHECK (enrollment_year >= 2000),
    status          TEXT NOT NULL DEFAULT 'active'
                    CHECK (status IN ('active', 'graduated', 'suspended')),
    department_id   INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE courses (
    course_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    course_code   TEXT NOT NULL UNIQUE,
    course_name   TEXT NOT NULL,
    credits       INTEGER NOT NULL CHECK (credits BETWEEN 1 AND 6),
    max_students  INTEGER NOT NULL DEFAULT 30 CHECK (max_students > 0),
    department_id INTEGER NOT NULL,
    instructor_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE enrollments (
    enrollment_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id      INTEGER NOT NULL,
    course_id       INTEGER NOT NULL,
    semester        TEXT NOT NULL,
    enrollment_date TEXT NOT NULL DEFAULT CURRENT_DATE,
    mark            INTEGER CHECK (mark IS NULL OR mark BETWEEN 0 AND 100),
    UNIQUE (student_id, course_id, semester),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE INDEX idx_instructors_department ON instructors(department_id);
CREATE INDEX idx_students_department    ON students(department_id);
CREATE INDEX idx_students_last_name     ON students(last_name);
CREATE INDEX idx_courses_department     ON courses(department_id);
CREATE INDEX idx_courses_instructor     ON courses(instructor_id);
CREATE INDEX idx_enrollments_course_sem ON enrollments(course_id, semester);

CREATE VIEW student_transcript AS
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       c.course_code,
       c.course_name,
       c.credits,
       e.semester,
       e.mark,
       CASE
           WHEN e.mark IS NULL THEN 'In progress'
           WHEN e.mark >= 70 THEN 'A'
           WHEN e.mark >= 60 THEN 'B'
           WHEN e.mark >= 50 THEN 'C'
           WHEN e.mark >= 40 THEN 'D'
           ELSE 'F'
       END AS grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c  ON e.course_id = c.course_id;

CREATE VIEW course_seats AS
SELECT c.course_code,
       c.course_name,
       e.semester,
       COUNT(e.enrollment_id) AS enrolled,
       c.max_students,
       c.max_students - COUNT(e.enrollment_id) AS seats_left
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, e.semester;

-- triggers
CREATE TRIGGER trg_check_capacity
BEFORE INSERT ON enrollments
BEGIN
    SELECT RAISE(ABORT, 'Course is full for this semester')
    WHERE (SELECT COUNT(*) FROM enrollments
           WHERE course_id = NEW.course_id AND semester = NEW.semester)
          >=
          (SELECT max_students FROM courses WHERE course_id = NEW.course_id);
END;

CREATE TRIGGER trg_check_student_active
BEFORE INSERT ON enrollments
BEGIN
    SELECT RAISE(ABORT, 'Only active students can enrol in courses')
    WHERE (SELECT status FROM students WHERE student_id = NEW.student_id) <> 'active';
END;
