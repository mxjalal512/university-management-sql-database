# About

A small database for a university. It stores departments, instructors, students, courses and enrollments (the marks).

## Files

- `schema.sql` - creates the tables, indexes, views and triggers
- `data.sql` - sample data
- `crud.sql` - insert, select, update and delete
- `advanced_queries.sql` - joins, totals and subqueries
- `constraint_tests.sql` - statements that should fail (to test the rules)
- `er_diagram.png` - ER diagram

## How to run

1. Install SQLite: `winget install SQLite.SQLite` (then open a new terminal)
2. Go to this folder and start SQLite: `sqlite3 university.db`
3. Type these one at a time:

```sql
.read schema.sql
.read data.sql
.headers on
.mode box
.read crud.sql
.read advanced_queries.sql
.read constraint_tests.sql
```

1. Type `.quit` to leave. To reset the database, run `.read schema.sql` and then `.read data.sql` again.
