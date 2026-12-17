# University Management SQL Database

A relational database project developed using **SQL, SQLite and Visual Studio Code** to manage university departments, students, instructors, courses and enrollments.

The project demonstrates database design, relationships between tables, CRUD operations, advanced SQL queries, views, indexes, constraints and triggers.

## Technologies used

- **SQLite** — stores and manages the database locally.
- **SQL** — creates tables, manages records and retrieves information.
- **Visual Studio Code** — used to develop and execute the project through its integrated terminal.
- **Draw.io** — used to design the entity relationship diagram (ERD).
- **GitHub** — used to store and document the project.

## Project structure

```text
university-management-sql-database-main/
├── schema.sql
├── data.sql
├── crud.sql
├── advanced_queries.sql
├── constraint_tests.sql
├── university.db
├── ERD.png
├── ERD.drawio
└── README.md
```

| File | Description |
| --- | --- |
| `schema.sql` | Creates the five tables, primary keys, foreign keys, constraints, indexes, views and triggers. |
| `data.sql` | Populates the tables with sample university records. |
| `crud.sql` | Demonstrates creating, reading, updating and deleting records, including cascade deletion. |
| `advanced_queries.sql` | Contains analytical queries, joins, aggregate functions, subqueries and query execution plans. |
| `constraint_tests.sql` | Tests database constraints and triggers by intentionally attempting invalid operations. |
| `university.db` | The existing SQLite database file, which can be opened directly. |
| `ERD.png` | Image of the database entity relationship diagram. |
| `ERD.drawio` | Editable version of the ER diagram. |
| `README.md` | Project documentation and execution instructions. |

## Database structure

### Entity relationship diagram

![University Management Database ER Diagram](ERD.png)

### Database tables

| Table | Primary key | Purpose |
| --- | --- | --- |
| `departments` | `department_id` | Stores department names and buildings. |
| `students` | `student_id` | Stores student details, enrollment years, statuses and departments. |
| `instructors` | `instructor_id` | Stores instructor details, salaries and departments. |
| `courses` | `course_id` | Stores course codes, names, credits, capacities and assigned instructors. |
| `enrollments` | `enrollment_id` | Connects students with courses and stores semesters, enrollment dates and marks. |

### Relationships

- A department can have multiple students, instructors and courses.
- An instructor can teach multiple courses. A course may also have no assigned instructor.
- A student can enroll in multiple courses, and a course can have multiple students.
- The `enrollments` table implements the many-to-many relationship between students and courses.

Primary keys uniquely identify records, while foreign keys maintain relationships and referential integrity.

### Sample data

The original dataset created by `data.sql` contains:

| Table | Records |
| --- | ---: |
| Departments | 5 |
| Students | 20 |
| Instructors | 8 |
| Courses | 13 |
| Enrollments | 56 |
| **Total** | **102** |

The database includes records for Fall 2025, Spring 2026 and Fall 2026. Record counts may change after executing modification scripts.

## Main database features

- **CRUD operations:** Insert, retrieve, update and delete university records.
- **Advanced queries:** Calculate student averages, analyse instructor workload and produce academic reports.
- **Views:** `student_transcript` displays academic records and calculated grades; `course_seats` displays capacity and remaining seats for course-semester combinations with enrollments.
- **Indexes:** Six custom indexes support searches by department, instructor, student surname, and course and semester.
- **Constraints:** Primary keys, foreign keys, UNIQUE, NOT NULL and CHECK constraints help maintain valid data.
- **Triggers:** `trg_check_capacity` rejects new enrollments in full courses, and `trg_check_student_active` rejects new enrollments for inactive students.

## How to run the project in Visual Studio Code

### Step 1: Download the required software

- [Visual Studio Code](https://code.visualstudio.com/download)
- [SQLite command-line tools](https://www.sqlite.org/download.html)

#### Installing SQLite on Windows from the official website

1. Visit [https://www.sqlite.org/download.html](https://www.sqlite.org/download.html).
2. Scroll down to **Precompiled Binaries for Windows**.
3. Download the `sqlite-tools-win-x64-*.zip` package for a 64-bit Windows PC. Choose the tools package, not the DLL package.
4. Extract the ZIP file into a folder such as `C:\sqlite`. Make sure `sqlite3.exe` is directly inside that folder.
5. Search Windows for **Edit the system environment variables** and open it.
6. Click **Environment Variables**, select **Path** under User variables, and click **Edit**.
7. Click **New**, add `C:\sqlite` (or the actual folder containing `sqlite3.exe`), and click **OK** to save.
8. Close and reopen Visual Studio Code, then open a new terminal.

Verify the installation:

```powershell
sqlite3 --version
```

If a version number appears, SQLite is ready to use.

SQLite is a local database engine, so no MariaDB or MySQL server is required.

### Step 2: Download and open the project

1. On GitHub, click **Code → Download ZIP**.
2. Extract the ZIP file.
3. Open Visual Studio Code and select **File → Open Folder**.
4. Select the folder that directly contains `schema.sql`, `data.sql` and `university.db`.
5. Open **Terminal → New Terminal**.

Make sure the terminal is in the actual project folder, not its parent directory. On Windows, use `dir` to check the files.

### Step 3: Open the database

In the VS Code terminal, enter:

```powershell
sqlite3 university.db
```

The SQLite prompt will appear. You are now connected to the database.

### Step 4: Load the original sample data (optional)

The repository already includes `university.db`, so this step is only necessary if you want to rebuild the database from scratch or restore the original sample records.

**Warning:** `schema.sql` drops and recreates the project tables. Back up your database before running these commands if you want to preserve existing changes.

Run the following inside SQLite, one line at a time:

```sql
.read schema.sql
.read data.sql
```

### Step 5: Display the database

Enter the following commands inside SQLite:

```sql
.headers on
.mode box
PRAGMA foreign_keys = ON;
.tables
```

The tables and views should now be displayed. To view a sample of the stored data, run:

```sql
SELECT * FROM students LIMIT 5;
```

The results will appear as a formatted table in the terminal.

### Step 6: Explore the project files

The following commands can be used to explore the database or execute the included SQL scripts. Run each command separately as needed.

| Command | Purpose |
| --- | --- |
| `.schema` | Display the complete database structure. |
| `.indexes` | Display database indexes. |
| `.read advanced_queries.sql` | Run the included analytical queries. |
| `.read crud.sql` | Demonstrate CRUD operations. |
| `.read constraint_tests.sql` | Run the constraint and trigger tests. |
| `.quit` | Exit SQLite and return to PowerShell. |

The CRUD script modifies records and is best run once on a fresh demonstration copy. The constraint tests intentionally produce errors when the database rules reject invalid operations; use a backup or fresh sample database for testing. If you open a new terminal, run `sqlite3 university.db` again before using SQLite commands.

## Project summary

This project demonstrates how a relational database can be used to manage university information in a structured and consistent manner. It combines database design, data manipulation, reporting and data integrity mechanisms in a single SQLite project that can be run locally in Visual Studio Code.
