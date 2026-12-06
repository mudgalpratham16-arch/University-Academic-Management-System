# University Academic Management System (UAMS)

A database project made in Oracle SQL for managing university data like students, lecturers, courses, enrollments and exam results.

## Aim
The aim is to create a relational database for a university and practice SQL concepts such as tables, queries, views, triggers, and normalization.
## Tools
- Oracle SQL (FreeSQL)
- VS Code
- GitHub

## Tables
- STUDENT
- LECTURER
- COURSE
- ENROLLMENT
- RESULT
- STUDENT_EMAIL_LOG and STUDENT_UPDATE_LOG (used by the triggers)

## What is in the project
- Creating tables with keys and constraints
- Inserting sample data
- Basic queries and joins
- Sequences, indexes, synonyms and views
- Normalization (up to 3NF)
- Row-level and statement-level triggers

## Folder structure
- `sql/` - SQL files. `UAMS_Final_Project.sql` is the full script, the numbered files are the same code split by homework.
- `screenshots/` - output screenshots

## How to run
1. Open a clean Oracle schema (the script should be run only once).
2. Run `sql/UAMS_Final_Project.sql` as a script.
3. Check that there are no errors.

## Screenshots

Tables created:
![Tables created](screenshots/01_tables_created.png)

Student data:
![Student data](screenshots/02_student_data.png)

Join query:
![Join query](screenshots/03_join_query.png)

View output:
![View output](screenshots/04_view_output.png)

Row-level trigger log:
![Email log](screenshots/05_email_log.png)

Statement-level trigger log:
![Update log](screenshots/06_update_log.png)