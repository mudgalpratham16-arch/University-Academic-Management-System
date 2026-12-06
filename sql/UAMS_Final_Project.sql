-- University Academic Management System (UAMS)
-- Complete SQL script for HW1 to HW4.
-- Run once in a clean Oracle schema. Running it again may cause
-- errors because the tables and other objects already exist.
-- UPDATE and DELETE examples use SAVEPOINT and ROLLBACK.
-- Run trigger definitions as a script so Oracle processes the / lines.

CREATE TABLE STUDENT (
    Student_ID NUMBER PRIMARY KEY,
    First_Name VARCHAR2(50) NOT NULL,
    Last_Name VARCHAR2(50) NOT NULL,
    Email VARCHAR2(100) UNIQUE,
    Date_of_Birth DATE
);

CREATE TABLE LECTURER (
    Lecturer_ID NUMBER PRIMARY KEY,
    First_Name VARCHAR2(50) NOT NULL,
    Last_Name VARCHAR2(50) NOT NULL,
    Email VARCHAR2(100) UNIQUE
);

CREATE TABLE COURSE (
    Course_ID NUMBER PRIMARY KEY,
    Course_Name VARCHAR2(100) NOT NULL,
    Credits NUMBER NOT NULL CHECK (Credits > 0),
    Lecturer_ID NUMBER,
    FOREIGN KEY (Lecturer_ID)
        REFERENCES LECTURER(Lecturer_ID)
);

CREATE TABLE ENROLLMENT (
    Enrollment_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER NOT NULL,
    Course_ID NUMBER NOT NULL,
    Enrollment_Date DATE DEFAULT SYSDATE,
    Semester VARCHAR2(20) NOT NULL,
    FOREIGN KEY (Student_ID)
        REFERENCES STUDENT(Student_ID),
    FOREIGN KEY (Course_ID)
        REFERENCES COURSE(Course_ID)
);

CREATE TABLE RESULT (
    Result_ID NUMBER PRIMARY KEY,
    Enrollment_ID NUMBER UNIQUE NOT NULL,
    Grade NUMBER(3,1) NOT NULL CHECK (Grade BETWEEN 1 AND 10),
    Exam_Date DATE,
    FOREIGN KEY (Enrollment_ID)
        REFERENCES ENROLLMENT(Enrollment_ID)
);


-- -----------------------------------------
-- 1. INSERT STUDENTS
-- -----------------------------------------

INSERT INTO STUDENT (Student_ID, First_Name, Last_Name, Email, Date_of_Birth) VALUES
(101, 'Pratham', 'Mudgal', 'pratham@uni.com', DATE '2005-05-15');

INSERT INTO STUDENT (Student_ID, First_Name, Last_Name, Email, Date_of_Birth) VALUES
(102, 'Rahul', 'Sharma', 'rahul@uni.com', DATE '2004-08-20');

INSERT INTO STUDENT (Student_ID, First_Name, Last_Name, Email, Date_of_Birth) VALUES
(103, 'Aman', 'Singh', 'aman@uni.com', DATE '2005-02-10');


-- -----------------------------------------
-- 2. INSERT LECTURERS
-- -----------------------------------------

INSERT INTO LECTURER (Lecturer_ID, First_Name, Last_Name, Email) VALUES
(201, 'John', 'Smith', 'john@uni.com');

INSERT INTO LECTURER (Lecturer_ID, First_Name, Last_Name, Email) VALUES
(202, 'Anna', 'Brown', 'anna@uni.com');


-- -----------------------------------------
-- 3. INSERT COURSES
-- -----------------------------------------

INSERT INTO COURSE (Course_ID, Course_Name, Credits, Lecturer_ID) VALUES
(301, 'Databases', 6, 201);

INSERT INTO COURSE (Course_ID, Course_Name, Credits, Lecturer_ID) VALUES
(302, 'Artificial Intelligence', 8, 202);

INSERT INTO COURSE (Course_ID, Course_Name, Credits, Lecturer_ID) VALUES
(303, 'Programming', 6, 201);


-- -----------------------------------------
-- 4. INSERT ENROLLMENTS
-- -----------------------------------------

INSERT INTO ENROLLMENT
(Enrollment_ID, Student_ID, Course_ID, Enrollment_Date, Semester)
VALUES (401, 101, 301, DATE '2025-09-01', 'Semester 1');

INSERT INTO ENROLLMENT
(Enrollment_ID, Student_ID, Course_ID, Enrollment_Date, Semester)
VALUES (402, 101, 302, DATE '2025-09-01', 'Semester 1');

INSERT INTO ENROLLMENT
(Enrollment_ID, Student_ID, Course_ID, Enrollment_Date, Semester)
VALUES (403, 102, 301, DATE '2025-09-01', 'Semester 1');

INSERT INTO ENROLLMENT
(Enrollment_ID, Student_ID, Course_ID, Enrollment_Date, Semester)
VALUES (404, 103, 303, DATE '2025-09-01', 'Semester 1');


-- -----------------------------------------
-- 5. INSERT RESULTS
-- -----------------------------------------

INSERT INTO RESULT (Result_ID, Enrollment_ID, Grade, Exam_Date) VALUES
(501, 401, 9.0, DATE '2026-01-15');

INSERT INTO RESULT (Result_ID, Enrollment_ID, Grade, Exam_Date) VALUES
(502, 402, 8.5, DATE '2026-01-18');

INSERT INTO RESULT (Result_ID, Enrollment_ID, Grade, Exam_Date) VALUES
(503, 403, 7.0, DATE '2026-01-15');


-- -----------------------------------------
-- SAVE CHANGES
-- -----------------------------------------

COMMIT;


-- -----------------------------------------
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- HOMEWORK 1: BASIC SQL QUERIES
-- -----------------------------------------


-- 1. Display all students
SELECT * FROM STUDENT;


-- 2. Display all lecturers
SELECT * FROM LECTURER;


-- 3. Display all courses
SELECT * FROM COURSE;


-- 4. Display all enrollments
SELECT * FROM ENROLLMENT;


-- 5. Display all examination results
SELECT * FROM RESULT;


-- 6. Display students by first name
SELECT First_Name, Last_Name, Email
FROM STUDENT
ORDER BY First_Name;


-- 7. Display courses worth more than 6 credits
SELECT Course_Name, Credits
FROM COURSE
WHERE Credits > 6;


-- 8. Display students with grades above 8
-- Using JOIN to combine related tables
SELECT STUDENT.First_Name,
       STUDENT.Last_Name,
       COURSE.Course_Name,
       RESULT.Grade
FROM STUDENT
JOIN ENROLLMENT
    ON STUDENT.Student_ID = ENROLLMENT.Student_ID
JOIN COURSE
    ON ENROLLMENT.Course_ID = COURSE.Course_ID
JOIN RESULT
    ON ENROLLMENT.Enrollment_ID = RESULT.Enrollment_ID
WHERE RESULT.Grade > 8;


-- 9. Demonstrate UPDATE without permanently changing sample data
SAVEPOINT before_update_demo;

UPDATE STUDENT
SET Email = 'pratham.updated@uni.com'
WHERE Student_ID = 101;

-- Verify the temporary update
SELECT * FROM STUDENT
WHERE Student_ID = 101;

ROLLBACK TO before_update_demo;

-- Confirm the original value has been restored
SELECT * FROM STUDENT
WHERE Student_ID = 101;


-- 10. Demonstrate DELETE without permanently deleting sample data
SAVEPOINT before_delete_demo;

DELETE FROM ENROLLMENT
WHERE Enrollment_ID = 404;

-- Verify the temporary deletion
SELECT * FROM ENROLLMENT
WHERE Enrollment_ID = 404;

ROLLBACK TO before_delete_demo;

-- Confirm the enrollment has been restored
SELECT * FROM ENROLLMENT
WHERE Enrollment_ID = 404;


-- -----------------------------------------
-- HOMEWORK 2: SEQUENCES
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- -----------------------------------------

-- 1. Create a sequence for student IDs
CREATE SEQUENCE STUDENT_SEQ
START WITH 104
INCREMENT BY 1
NOCACHE
NOCYCLE;


-- 2. Create a sequence for lecturer IDs
CREATE SEQUENCE LECTURER_SEQ
START WITH 203
INCREMENT BY 1
NOCACHE
NOCYCLE;


-- 3. Create a sequence for course IDs
CREATE SEQUENCE COURSE_SEQ
START WITH 304
INCREMENT BY 1
NOCACHE
NOCYCLE;


-- 4. Create a sequence for enrollment IDs
CREATE SEQUENCE ENROLLMENT_SEQ
START WITH 405
INCREMENT BY 1
NOCACHE
NOCYCLE;


-- 5. Create a sequence for result IDs
CREATE SEQUENCE RESULT_SEQ
START WITH 504
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Test the sequence with a temporary student record.
-- The row is rolled back, but the sequence value is still used.
SAVEPOINT before_sequence_demo;
INSERT INTO STUDENT (Student_ID, First_Name, Last_Name, Email, Date_of_Birth)
VALUES (STUDENT_SEQ.NEXTVAL, 'Sequence', 'Demo', 'sequence.demo@uni.com',
        DATE '2000-01-01');
SELECT * FROM STUDENT WHERE Email = 'sequence.demo@uni.com';
ROLLBACK TO before_sequence_demo;
SELECT * FROM STUDENT WHERE Email = 'sequence.demo@uni.com';



-- -----------------------------------------
-- HOMEWORK 2: INDEXES
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- -----------------------------------------

-- 1. Create an index on student last names
CREATE INDEX IDX_STUDENT_LAST_NAME
ON STUDENT(Last_Name);


-- 2. Create an index on lecturer last names
CREATE INDEX IDX_LECTURER_LAST_NAME
ON LECTURER(Last_Name);


-- 3. Create an index on course names
CREATE INDEX IDX_COURSE_NAME
ON COURSE(Course_Name);


-- 4. Create an index on enrollment student IDs
CREATE INDEX IDX_ENROLLMENT_STUDENT
ON ENROLLMENT(Student_ID);


-- 5. Create an index on enrollment course IDs
CREATE INDEX IDX_ENROLLMENT_COURSE
ON ENROLLMENT(Course_ID);


-- 6. Create an index on exam grades
CREATE INDEX IDX_RESULT_GRADE
ON RESULT(Grade);


-- -----------------------------------------
-- HOMEWORK 2: ALIASES AND SYNONYMS
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- -----------------------------------------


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


-- Creating synonyms may require extra privileges in Oracle.

-- 4. Create a synonym for the STUDENT table
CREATE SYNONYM STUDENTS FOR STUDENT;


-- 5. Use the synonym to display students
SELECT * FROM STUDENTS;


-- 6. Create a synonym for the COURSE table
CREATE SYNONYM COURSES FOR COURSE;


-- 7. Use the synonym to display courses
SELECT * FROM COURSES;


-- -----------------------------------------
-- HOMEWORK 2: REGULAR EXPRESSIONS AND VIEWS
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- -----------------------------------------


-- 1. Find students whose first name contains
--    only alphabetic characters
SELECT Student_ID,
       First_Name,
       Last_Name,
       Email
FROM STUDENT
WHERE REGEXP_LIKE(First_Name, '^[A-Za-z]+$');


-- 2. Find students whose email ends with uni.com
SELECT Student_ID,
       First_Name,
       Last_Name,
       Email
FROM STUDENT
WHERE REGEXP_LIKE(Email, '^[A-Za-z0-9._%+-]+@uni\.com$');


-- 3. Create a view to display student information
CREATE OR REPLACE VIEW STUDENT_DETAILS AS
SELECT Student_ID,
       First_Name,
       Last_Name,
       Email,
       Date_of_Birth
FROM STUDENT;


-- 4. Display all records from the view
SELECT * FROM STUDENT_DETAILS;


-- 5. Create a view showing students and their courses
CREATE OR REPLACE VIEW STUDENT_COURSES AS
SELECT STUDENT.Student_ID,
       STUDENT.First_Name,
       STUDENT.Last_Name,
       COURSE.Course_Name,
       ENROLLMENT.Semester
FROM STUDENT
JOIN ENROLLMENT
    ON STUDENT.Student_ID = ENROLLMENT.Student_ID
JOIN COURSE
    ON ENROLLMENT.Course_ID = COURSE.Course_ID;


-- 6. Display student course information
SELECT * FROM STUDENT_COURSES;


-- -----------------------------------------
-- HOMEWORK 3: DATABASE NORMALIZATION
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- -----------------------------------------

-- Normalization example using a sample raw table (not created here).
--
-- Before normalization:
-- UAMS_RAW(Student_ID, Student_Name, Email, Courses,
--          Lecturer_Names, Lecturer_Emails, Credits, Grades)
-- Example row:
-- (101, 'Pratham Mudgal', 'pratham@uni.com',
--  'Databases, Artificial Intelligence', 'John Smith, Anna Brown',
--  'john@uni.com, anna@uni.com', '6, 8', '9.0, 8.5')
-- Problem: several values are stored as lists in one row.

-- -----------------------------------------
-- 1. FIRST NORMAL FORM (1NF)
-- -----------------------------------------
-- 1NF: each field contains one value, with no lists in a row.
--
-- Split the raw list into one row per student-course enrollment:
-- UAMS_1NF(Student_ID, Student_Name, Email, Course_ID,
--          Course_Name, Lecturer_ID, Lecturer_Name,
--          Lecturer_Email, Credits, Grade)
-- Example rows for student 101:
-- 101 | Pratham Mudgal | pratham@uni.com | 301 | Databases | 201
--     | John Smith | john@uni.com | 6 | 9.0
-- 101 | Pratham Mudgal | pratham@uni.com | 302 | Artificial Intelligence | 202
--     | Anna Brown | anna@uni.com | 8 | 8.5
-- Each row now represents one student and one course.

-- -----------------------------------------
-- 2. SECOND NORMAL FORM (2NF)
-- -----------------------------------------
-- 2NF: non-key fields depend on the whole key, not part of it.
-- With (Student_ID, Course_ID) as the key, these partial dependencies exist:
-- Student_ID -> Student_Name, Email
-- Course_ID  -> Course_Name, Credits, Lecturer_ID
-- Grade depends on the student-course enrollment.
-- Decompose to separate student and course facts from enrollment:
-- STUDENT(Student_ID, First_Name, Last_Name, Email, Date_of_Birth)
-- COURSE(Course_ID, Course_Name, Credits, Lecturer_ID,
--        Lecturer_Name, Lecturer_Email)
-- ENROLLMENT(Enrollment_ID, Student_ID, Course_ID,
--            Enrollment_Date, Semester)
-- RESULT(Result_ID, Enrollment_ID, Grade, Exam_Date)
-- The final tables use single-column primary keys, so they satisfy 2NF.

-- -----------------------------------------
-- 3. THIRD NORMAL FORM (3NF)
-- -----------------------------------------
-- 3NF: non-key fields should not depend on other non-key fields.
-- If lecturer details are stored in COURSE, the dependency is:
-- Course_ID -> Lecturer_ID -> Lecturer_Name, Lecturer_Email
-- Lecturer details depend on Lecturer_ID, so they are moved to LECTURER.
-- Final UAMS design:
-- STUDENT holds student details.
-- LECTURER holds lecturer details.
-- COURSE holds course details and Lecturer_ID (FK).
-- ENROLLMENT links students and courses.
-- RESULT stores a grade for an enrollment.
-- Details are stored in their own tables instead of being repeated.

-- -----------------------------------------
-- 4. DISPLAY THE NORMALIZED TABLES
-- -----------------------------------------

SELECT * FROM STUDENT;
SELECT * FROM LECTURER;
SELECT * FROM COURSE;
SELECT * FROM ENROLLMENT;
SELECT * FROM RESULT;

-- -----------------------------------------
-- 5. DISPLAY RELATED DATA USING JOIN
-- -----------------------------------------

SELECT STUDENT.First_Name,
       STUDENT.Last_Name,
       COURSE.Course_Name,
       RESULT.Grade
FROM STUDENT
JOIN ENROLLMENT
    ON STUDENT.Student_ID = ENROLLMENT.Student_ID
JOIN COURSE
    ON ENROLLMENT.Course_ID = COURSE.Course_ID
JOIN RESULT
    ON ENROLLMENT.Enrollment_ID = RESULT.Enrollment_ID;


-- -----------------------------------------
-- HOMEWORK 4: ROW-LEVEL TRIGGER
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- -----------------------------------------

-- 1. Create a table to store email update history

CREATE TABLE STUDENT_EMAIL_LOG (
    Log_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER,
    Old_Email VARCHAR2(100),
    New_Email VARCHAR2(100),
    Change_Date DATE
);


-- 2. Create a sequence for log IDs

CREATE SEQUENCE STUDENT_EMAIL_LOG_SEQ
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;


-- 3. Create a row-level trigger

CREATE OR REPLACE TRIGGER TRG_STUDENT_EMAIL_UPDATE
AFTER UPDATE OF Email ON STUDENT
FOR EACH ROW
WHEN (OLD.Email IS NULL OR NEW.Email IS NULL OR OLD.Email <> NEW.Email)
BEGIN
    INSERT INTO STUDENT_EMAIL_LOG (
        Log_ID,
        Student_ID,
        Old_Email,
        New_Email,
        Change_Date
    )
    VALUES (
        STUDENT_EMAIL_LOG_SEQ.NEXTVAL,
        :OLD.Student_ID,
        :OLD.Email,
        :NEW.Email,
        SYSDATE
    );
END;
/


-- -----------------------------------------
-- HOMEWORK 4: STATEMENT-LEVEL TRIGGER
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- -----------------------------------------

-- 1. Create a table to store student update activity

CREATE TABLE STUDENT_UPDATE_LOG (
    Log_ID NUMBER PRIMARY KEY,
    Action_Name VARCHAR2(50),
    Action_Date DATE
);

-- 2. Create a sequence for log IDs

CREATE SEQUENCE STUDENT_UPDATE_LOG_SEQ
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- 3. Create a statement-level trigger

CREATE OR REPLACE TRIGGER TRG_STUDENT_UPDATE
AFTER UPDATE ON STUDENT
BEGIN
    INSERT INTO STUDENT_UPDATE_LOG (
        Log_ID,
        Action_Name,
        Action_Date
    )
    VALUES (
        STUDENT_UPDATE_LOG_SEQ.NEXTVAL,
        'STUDENT TABLE UPDATED',
        SYSDATE
    );
END;
/


-- =========================================================
-- FINAL SECTION: HW4 TRIGGER TESTS / VERIFICATION
-- =========================================================

-- A. Test the row-level trigger by changing a student's email.
-- Restoring the original email creates a second log record.

UPDATE STUDENT
SET Email = 'pratham.trigger.test@uni.com'
WHERE Student_ID = 101;

SELECT *
FROM STUDENT_EMAIL_LOG
WHERE Student_ID = 101
ORDER BY Log_ID;

UPDATE STUDENT
SET Email = 'pratham@uni.com'
WHERE Student_ID = 101;

COMMIT;

-- B. STATEMENT-LEVEL TRIGGER TEST
-- The statement trigger fires once per UPDATE statement.
-- The two updates above and this update should add 3 log rows.
-- LOWER() keeps the email values the same, but the UPDATE still fires
-- the statement trigger. The row trigger skips unchanged emails.

UPDATE STUDENT
SET Email = LOWER(Email);

SELECT *
FROM STUDENT_UPDATE_LOG
ORDER BY Log_ID;

COMMIT;

-- C. FINAL DATA CHECKS
SELECT * FROM STUDENT ORDER BY Student_ID;
SELECT * FROM ENROLLMENT ORDER BY Enrollment_ID;
SELECT * FROM STUDENT_EMAIL_LOG ORDER BY Log_ID;
SELECT * FROM STUDENT_UPDATE_LOG ORDER BY Log_ID;
