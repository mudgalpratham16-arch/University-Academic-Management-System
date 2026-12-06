-- =========================================
-- HOMEWORK 2: ALIASES AND SYNONYMS
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- =========================================


-- 1. Display student names using column aliases
SELECT
    First_Name AS "First Name",
    Last_Name AS "Last Name",
    Email AS "Student Email"
FROM STUDENT;


-- 2. Display courses using column aliases
SELECT
    Course_Name AS "Course Title",
    Credits AS "Credit Points"
FROM COURSE;


-- 3. Display lecturer information using aliases
SELECT
    First_Name AS "Lecturer First Name",
    Last_Name AS "Lecturer Last Name",
    Email AS "Lecturer Email"
FROM LECTURER;


-- 4. Create a synonym for the STUDENT table
CREATE SYNONYM STUDENTS FOR STUDENT;


-- 5. Use the synonym to display students
SELECT * FROM STUDENTS;


-- 6. Create a synonym for the COURSE table
CREATE SYNONYM COURSES FOR COURSE;


-- 7. Use the synonym to display courses
SELECT * FROM COURSES;
-- Note: Creating private synonyms may require the CREATE SYNONYM
-- privilege. If your Oracle account lacks it, ask the instructor or
-- DBA to grant the privilege; table aliases in SELECT still work.
