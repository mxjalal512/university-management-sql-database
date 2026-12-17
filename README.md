# University Management SQL Database

A relational database project for managing university departments, instructors, students, courses and enrollments. Developed using **SQL, SQLite and Visual Studio Code**, the project demonstrates database design, CRUD operations, analytical queries, referential integrity, indexing, views and automated business rules.

![Database engine](https://img.shields.io/badge/Database-SQLite-003B57?logo=sqlite)
![Language](https://img.shields.io/badge/Language-SQL-blue)
![Editor](https://img.shields.io/badge/Editor-VS%20Code-007ACC)

## Table of contents

- [Project objectives](#project-objectives)
- [Technology stack](#technology-stack)
- [Repository structure](#repository-structure)
- [Database design](#database-design)
- [Sample dataset](#sample-dataset)
- [Installation and setup](#installation-and-setup)
- [CRUD operations](#crud-operations)
- [Advanced SQL queries](#advanced-sql-queries)
- [Views and grading](#views-and-grading)
- [Constraints and triggers](#constraints-and-triggers)
- [Indexes and query optimization](#indexes-and-query-optimization)
- [Testing and validation](#testing-and-validation)
- [Video demonstration](#video-demonstration)
- [Limitations and future improvements](#limitations-and-future-improvements)

## Project objectives

The project models common academic administration processes in a university. Rather than storing all information in one large table, it separates related entities into tables connected through primary and foreign keys.

The main objectives are to:

- Design a structured relational database and document its relationships using an ER diagram.
- Store and retrieve academic information using SQL.
- Implement the four fundamental CRUD operations.
- Maintain data integrity through constraints and referential actions.
- Automate enrollment validation through triggers.
- Produce useful academic reports using joins, aggregation, subqueries and views.
- Demonstrate index usage through query execution plans.
- Validate the implementation with deliberately invalid SQL operations.

## Technology stack

| Technology | Purpose |
|---|---|
| SQLite | Embedded relational database engine |
| SQL | Schema definition, data manipulation and reporting |
| Visual Studio Code | Development and terminal-based demonstration |
| SQLite command-line shell | Executing SQL scripts and inspecting the database |
| Draw.io / diagrams.net | Entity relationship diagram design |
| Git / GitHub | Source code version control and repository hosting |

SQLite stores the database in a local file; no separate database server is required. The scripts use SQLite-specific syntax and are not directly portable to MariaDB or MySQL without changes.

## Repository structure

```text
university-management-sql-database-main/
├── schema.sql             # Tables, constraints, indexes, views and triggers
├── data.sql               # Initial sample data
├── crud.sql               # Create, read, update and delete demonstrations
├── advanced_queries.sql   # Analytical queries and execution plans
├── constraint_tests.sql   # Deliberately invalid operations
├── university.db          # SQLite database file
├── ERD.png                # Entity relationship diagram
├── ERD.drawio             # Editable diagram source
└── README.md              # Project documentation
```

The SQL scripts are the reproducible source of the database. The included database file provides a convenient starting point, but its contents may change when modification scripts are executed.

## Database design

### Entity relationship diagram (ERD)

![University Management Database ER Diagram](ERD.png)

The database contains five main entities. The editable diagram is available in [`ERD.drawio`](ERD.drawio), and the complete implementation is in [`schema.sql`](schema.sql).

### Tables and attributes

| Table | Primary key | Other attributes |
|---|---|---|
| `departments` | `department_id` | department_name, building |
| `instructors` | `instructor_id` | first_name, last_name, email, hire_date, salary, department_id |
| `students` | `student_id` | first_name, last_name, email, date_of_birth, enrollment_year, status, department_id |
| `courses` | `course_id` | course_code, course_name, credits, max_students, department_id, instructor_id |
| `enrollments` | `enrollment_id` | student_id, course_id, semester, enrollment_date, mark |

All primary keys are integer identifiers generated using `AUTOINCREMENT` when no explicit identifier is supplied. Dates are represented as text in ISO-style `YYYY-MM-DD` format in the sample data.

### Relationships and referential actions

| Parent | Child | Relationship | On parent deletion |
|---|---|---|---|
| Departments | Students | One-to-many | RESTRICT |
| Departments | Instructors | One-to-many | RESTRICT |
| Departments | Courses | One-to-many | RESTRICT |
| Instructors | Courses | One-to-many; instructor optional | SET NULL |
| Students | Enrollments | One-to-many | CASCADE |
| Courses | Enrollments | One-to-many | RESTRICT |

All six foreign keys specify `ON UPDATE CASCADE`. Students and courses have a many-to-many relationship implemented through `enrollments`. A composite unique constraint on `(student_id, course_id, semester)` prevents duplicate enrollment in the same course and semester while allowing enrollment in a different semester.

### Normalization approach

The schema separates department, student, instructor and course information from enrollment records. Each table stores attributes for a specific entity, and foreign keys reference related entities rather than duplicating their descriptive information.

- **1NF:** Attributes are stored as individual values rather than lists of courses or students.
- **2NF:** Entity-specific attributes are separated from the student-course-semester enrollment relationship.
- **3NF design objective:** Department names, instructor details and course details are maintained in their own tables, reducing transitive duplication in enrollment data.

This design follows normalization principles; a formal proof of every functional dependency is outside the scope of the project. Derived grades and remaining seats are calculated in views rather than stored redundantly.

## Sample dataset

The initial dataset created by `schema.sql` and `data.sql` contains:

| Table | Records |
|---|---:|
| Departments | 5 |
| Instructors | 8 |
| Students | 20 |
| Courses | 13 |
| Enrollments | 56 |
| **Total** | **102** |

The departments are Computer Science, Mathematics, Physics, Business and Biology.

| Semester | Enrollment records | Graded records |
|---|---:|---:|
| Fall 2025 | 20 | 20 |
| Spring 2026 | 18 | 18 |
| Fall 2026 | 18 | 0 |

The sample data includes completed and ungraded enrollments, active and inactive students, an instructor without assigned courses, a course without an instructor and a course at maximum capacity. These cases support the analytical queries and validation tests. The records are demonstration data, not a live university system.

## Installation and setup

### 1. Prerequisites

- [Visual Studio Code](https://code.visualstudio.com/)
- [SQLite command-line tools](https://sqlite.org/download.html)
- A local copy of this repository, obtained through Git or downloaded and extracted as a ZIP.

On Windows, SQLite can be installed from PowerShell using Windows Package Manager:

```powershell
winget install SQLite.SQLite
```

Restart the terminal after installation and verify:

```powershell
sqlite3 --version
```

### 2. Open the project

In VS Code, select **File > Open Folder** and choose the directory containing `schema.sql`, `data.sql` and the other project files. Open **Terminal > New Terminal** and check the working directory using `dir` in PowerShell (or `ls` on Linux/macOS).

### 3. Start SQLite

For a clean, separate demonstration database, execute this from the system terminal:

```powershell
sqlite3 university_demo.db
```

The original included database can instead be opened with `sqlite3 university.db`. A new database is created if the specified file does not exist.

### 4. Initialize the database

Once inside the SQLite shell, execute each command separately:

```sql
.read schema.sql
.read data.sql
PRAGMA foreign_keys = ON;
.headers on
.mode box
```

> **Warning:** `schema.sql` drops and recreates the project's existing database objects. It deletes existing project data in the selected database. Use a disposable demonstration database or make a backup before resetting. Do not execute `data.sql` again against already populated tables.

### 5. Inspect and verify

```sql
.tables
.schema students
.schema enrollments
.indexes
```

Verify the sample data with this single-line query:

```sql
SELECT 'departments' AS table_name, COUNT(*) AS rows_in_table FROM departments UNION ALL SELECT 'instructors', COUNT(*) FROM instructors UNION ALL SELECT 'students', COUNT(*) FROM students UNION ALL SELECT 'courses', COUNT(*) FROM courses UNION ALL SELECT 'enrollments', COUNT(*) FROM enrollments;
```

### 6. Run the demonstration scripts

Recommended order for the original sample dataset:

```sql
.read advanced_queries.sql
.read constraint_tests.sql
.read crud.sql
```

The constraint tests intentionally report errors. Run them on a fresh demo database before CRUD so the original test fixtures are intact. The CRUD script modifies persistent records, including instructor salaries, course capacity and enrollment data. Do not rerun it repeatedly without resetting the demo database. To exit the SQLite shell, type `.quit`.

SQLite dot commands such as `.read`, `.tables` and `.indexes` belong inside the SQLite shell, not PowerShell. SQL statements end with a semicolon; dot commands do not.

## CRUD operations

The [`crud.sql`](crud.sql) script demonstrates all four operations using realistic academic scenarios. The following extracts can also be executed individually on a fresh demonstration database instead of running the entire CRUD script.

### Create — register a student

```sql
INSERT INTO students (first_name, last_name, email, date_of_birth, enrollment_year, department_id) VALUES ('Kevin', 'Murphy', 'kevin.murphy@uni.edu', '2005-03-14', 2026, 1);
```

The student identifier is generated automatically, and the status defaults to `active`. The full CRUD script also creates the Cloud Computing course (CS350) and enrolls Kevin in CS101.

### Read — retrieve related data

```sql
SELECT * FROM students WHERE email = 'kevin.murphy@uni.edu';
```

Retrieve course information with department and instructor details:

```sql
SELECT c.course_code, c.course_name, c.credits, d.department_name, i.first_name || ' ' || i.last_name AS instructor FROM courses c JOIN departments d ON c.department_id = d.department_id LEFT JOIN instructors i ON c.instructor_id = i.instructor_id ORDER BY c.course_code;
```

The `LEFT JOIN` preserves courses that have no assigned instructor, such as BUS400 in the sample dataset.

### Update — modify instructor salaries

```sql
SELECT first_name, last_name, salary FROM instructors WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Mathematics');
UPDATE instructors SET salary = ROUND(salary * 1.03) WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Mathematics');
SELECT first_name, last_name, salary FROM instructors WHERE department_id = (SELECT department_id FROM departments WHERE department_name = 'Mathematics');
```

| Instructor | Original salary | After one 3% increase |
|---|---:|---:|
| Laura Bennett | 78000 | 80340 |
| David Fischer | 61000 | 62830 |

The full script also updates Kevin's mark and increases the capacity of MATH101. The salary update is cumulative if repeated.

### Delete — demonstrate cascade deletion

If Kevin was created using the individual CREATE example and has not yet been enrolled, run:

```sql
PRAGMA foreign_keys = ON;
INSERT INTO enrollments (student_id, course_id, semester) VALUES ((SELECT student_id FROM students WHERE email = 'kevin.murphy@uni.edu'), 1, 'Fall 2026');
SELECT COUNT(*) AS kevin_enrollments_before FROM enrollments WHERE student_id = (SELECT student_id FROM students WHERE email = 'kevin.murphy@uni.edu');
DELETE FROM students WHERE email = 'kevin.murphy@uni.edu';
SELECT COUNT(*) AS orphaned_enrollments FROM enrollments WHERE student_id NOT IN (SELECT student_id FROM students);
```

Expected results: one enrollment before deletion and zero orphaned enrollments afterward. `ON DELETE CASCADE` removes the dependent enrollment automatically when the student is deleted. This maintains referential integrity.

## Advanced SQL queries

The [`advanced_queries.sql`](advanced_queries.sql) file includes 17 read-only statements covering reporting and query plans.

| Report | SQL concepts |
|---|---|
| Students per department | LEFT JOIN, COUNT, GROUP BY |
| Course performance statistics | AVG, MIN, MAX, HAVING |
| Top five students by weighted average | SUM, ROUND, JOIN, LIMIT |
| Failed enrollments and grade distribution | Views, filtering, aggregation |
| Department pass rates | CASE, SUM, COUNT, GROUP BY |
| Course seat availability | View, WHERE, ORDER BY |
| Instructor workload | Multiple joins, COUNT(DISTINCT) |
| Unassigned instructors and courses | LEFT JOIN, IS NULL |
| Students without enrollments | NOT IN subquery |
| Students above the overall average | HAVING, scalar subquery |
| Highest-performing students per department | Nested and correlated subqueries |
| Cross-department enrollments | Multiple joins and comparisons |
| Query execution strategies | EXPLAIN QUERY PLAN |

### Example 1 — Top five students by credit-weighted average

```sql
SELECT s.student_id, s.first_name || ' ' || s.last_name AS student_name,
       SUM(c.credits) AS credits_graded,
       ROUND(SUM(e.mark * c.credits) * 1.0 / SUM(c.credits), 1) AS weighted_average
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.mark IS NOT NULL
GROUP BY s.student_id
ORDER BY weighted_average DESC
LIMIT 5;
```

The weighted average divides the sum of each mark multiplied by its course credits by the total graded credits. Ungraded enrollments are excluded.

| Student | Graded credits | Weighted average |
|---|---:|---:|
| Ethan Garcia | 8 | 81.5 |
| Chloe Jackson | 7 | 76.7 |
| Emma Wilson | 8 | 76.0 |
| Liam Johnson | 7 | 69.9 |
| Sophia Clarke | 6 | 69.5 |

### Example 2 — Students above the overall average

```sql
SELECT s.first_name || ' ' || s.last_name AS student_name,
       ROUND(AVG(e.mark), 1) AS average_mark
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.mark IS NOT NULL
GROUP BY s.student_id
HAVING AVG(e.mark) > (SELECT AVG(mark) FROM enrollments)
ORDER BY average_mark DESC;
```

This compares each student's arithmetic mean against the mean of all recorded marks, not the mean of individual student averages. `HAVING` filters the grouped results.

### Example 3 — Instructor workload

```sql
SELECT i.first_name || ' ' || i.last_name AS instructor, d.department_name,
       COUNT(DISTINCT c.course_id) AS courses_taught,
       COUNT(e.enrollment_id) AS total_enrollments
FROM instructors i
JOIN departments d ON i.department_id = d.department_id
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY i.instructor_id
ORDER BY total_enrollments DESC;
```

The report includes instructors with no assigned courses. Distinct course IDs prevent duplicate course counts when multiple enrollment records exist. Total enrollments count registrations, not unique students.

## Views and grading

Views provide reusable queries without duplicating stored information.

### `student_transcript`

Combines student names, course codes, course names, credits, semesters, marks and calculated grades.

```sql
SELECT * FROM student_transcript WHERE student_name = 'Olivia Brown';
```

The project uses the following illustrative grading rules:

| Mark | Grade |
|---|---|
| 70–100 | A |
| 60–69 | B |
| 50–59 | C |
| 40–49 | D |
| 0–39 | F |
| NULL | In progress |

### `course_seats`

Calculates the number of enrollments, maximum capacity and remaining seats for each course-semester combination represented in the enrollment table.

```sql
SELECT course_code, course_name, enrolled, max_students, seats_left FROM course_seats WHERE semester = 'Fall 2026' ORDER BY seats_left;
```

For example, Machine Learning (CS305) has five enrollments and a capacity of five in the original Fall 2026 data, leaving zero available seats. The view currently uses an inner join, so course-semester combinations without enrollments are not displayed.

## Constraints and triggers

### Declarative constraints

| Constraint | Implementation examples |
|---|---|
| PRIMARY KEY | Unique integer identifiers for all five entities |
| FOREIGN KEY | Valid references to departments, instructors, students and courses |
| UNIQUE | Department names, student/instructor emails, course codes and enrollment combinations |
| NOT NULL | Required names and other mandatory fields |
| CHECK | Marks 0–100 or NULL; credits 1–6; positive salaries and course capacities; enrollment year >= 2000 |
| DEFAULT | Student status `active`, course capacity 30, enrollment date CURRENT_DATE |

Student status is restricted to `active`, `graduated` or `suspended`. Email addresses are checked using a basic SQL pattern (`LIKE '%_@_%'`), not comprehensive email validation.

### Automated business rules

| Trigger | Event | Rule |
|---|---|---|
| `trg_check_capacity` | BEFORE INSERT on enrollments | Rejects an enrollment if the course has reached its capacity in that semester. |
| `trg_check_student_active` | BEFORE INSERT on enrollments | Rejects new enrollments for students whose status is not active. |

The triggers use SQLite's `RAISE(ABORT, ...)` to reject invalid insert statements with descriptive messages. Existing historical enrollments are retained when a student's status changes.

Inspect these database objects using:

```sql
SELECT type, name FROM sqlite_master WHERE type IN ('view', 'trigger');
```

## Indexes and query optimization

Six explicit indexes are defined in the schema in addition to SQLite-managed indexes for relevant uniqueness constraints.

| Index | Indexed columns |
|---|---|
| `idx_instructors_department` | instructors.department_id |
| `idx_students_department` | students.department_id |
| `idx_students_last_name` | students.last_name |
| `idx_courses_department` | courses.department_id |
| `idx_courses_instructor` | courses.instructor_id |
| `idx_enrollments_course_sem` | enrollments.course_id, enrollments.semester |

Inspect execution strategies:

```sql
EXPLAIN QUERY PLAN SELECT * FROM students WHERE last_name = 'Wilson';
EXPLAIN QUERY PLAN SELECT * FROM enrollments WHERE course_id = 2 AND semester = 'Fall 2025';
EXPLAIN QUERY PLAN SELECT * FROM students WHERE date_of_birth = '2003-04-12';
```

Expected plan characteristics on the original schema:

| Query | Expected strategy |
|---|---|
| Search by surname | SEARCH using `idx_students_last_name` |
| Search by course and semester | SEARCH using `idx_enrollments_course_sem` |
| Search by date of birth | SCAN students |

An indexed search can avoid reading every row. These examples demonstrate access strategies, not measured execution-time improvements. Actual query plans can vary depending on SQLite version, statistics and database contents.

## Testing and validation

The [`constraint_tests.sql`](constraint_tests.sql) script contains 12 deliberately invalid operations. Run it on a fresh copy of the original sample dataset with foreign keys enabled:

```sql
PRAGMA foreign_keys = ON;
.bail off
.read constraint_tests.sql
```

All 12 statements are expected to fail. The errors are the intended results, not installation problems.

| Test | Invalid operation | Expected rejection |
|---:|---|---|---|
| 1 | Duplicate student email | UNIQUE |
| 2 | Set mark to 150 | CHECK |
| 3 | Create course with 10 credits | CHECK |
| 4 | Set invalid student status | CHECK |
| 5 | Insert student without surname | NOT NULL |
| 6 | Enroll nonexistent student | FOREIGN KEY |
| 7 | Delete referenced department | FOREIGN KEY |
| 8 | Delete referenced course | FOREIGN KEY |
| 9 | Duplicate course enrollment in same semester | UNIQUE |
| 10 | Enroll in full course | Course is full for this semester |
| 11 | Enroll suspended student | Only active students can enrol in courses |
| 12 | Enroll graduated student | Only active students can enrol in courses |

### Integrity verification

```sql
PRAGMA integrity_check;
PRAGMA foreign_key_check;
```

The first command should return `ok`; the second should return no rows when there are no foreign key violations.

### Reproducibility check

The original SQL files were checked on a fresh in-memory SQLite database during this documentation revision. All 17 advanced query statements and all 25 CRUD statements executed without errors, all 12 invalid constraint operations were rejected, the initial record counts matched the dataset above, and the final integrity and foreign key checks passed. This is a local functional check, not a production-scale performance or security audit.

## Video demonstration

A suggested four-to-five-minute screen recording in VS Code:

| Stage | Demonstration |
|---|---|
| Introduction | Explain the project purpose and show the repository files. |
| Database design | Open `ERD.png` and explain the five entities and relationships. |
| Initialization | Run schema and data scripts against a demo database. |
| Database inspection | Show `.tables`, `.schema enrollments`, `.indexes` and record counts. |
| CRUD | Register a student, retrieve records, update salaries and demonstrate cascade deletion. |
| Advanced SQL | Show the weighted average report and the course seats view. |
| Optimization | Compare indexed searches with a full table scan using EXPLAIN QUERY PLAN. |
| Validation | Show expected constraint errors and integrity checks. |

For a readable terminal display, use `.headers on` and `.mode box`. The example CRUD statements can be used instead of the full CRUD script during recording. Run validation tests before modifying the fixtures, or reset the demo database before recording the validation section.

## Troubleshooting

| Issue | Suggested solution |
|---|---|
| `sqlite3` is not recognized | Install SQLite and restart the terminal; verify PATH. |
| `.tables` or `.indexes` is not recognized in PowerShell | Start `sqlite3 university_demo.db` first. |
| `.read` cannot open a file | Verify the terminal is in the folder containing the SQL scripts. |
| No tables appear | Check which database is open using `.databases`; initialize the intended demo database if necessary. |
| Duplicate records when loading sample data | Reset the disposable database using schema.sql before reloading data.sql. |
| Cascade deletion does not occur | Enable foreign keys for the current connection before performing writes. |
| Constraint test unexpectedly succeeds | Reset to the original sample dataset and confirm foreign keys are enabled. |

## Limitations and future improvements

This is an educational, local SQL database rather than a deployed university application. Current limitations and possible next steps include:

- Add a dedicated semester table and course offerings to represent courses with zero enrollments in a semester.
- Extend enrollment validation to relevant UPDATE operations and capacity reductions; the existing triggers cover INSERT only.
- Introduce stronger date and email validation and more detailed academic rules.
- Add role-based access, authentication and auditing in an application or server-based database environment.
- Build a graphical interface or API for student registration and reporting.
- Add automated regression tests and transaction-based workflows.
- Benchmark indexing with larger datasets and measured execution times.
- Create a separate MariaDB or PostgreSQL version after converting dialect-specific SQL.

## Conclusion

This project demonstrates the practical implementation of a relational database, from entity relationship modelling and schema creation to data manipulation, analytical reporting, query optimization and validation. Its reproducible SQL scripts and sample dataset provide a foundation for further database development and academic demonstrations.
