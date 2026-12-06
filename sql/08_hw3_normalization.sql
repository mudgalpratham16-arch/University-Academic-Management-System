-- =========================================
-- HOMEWORK 3: DATABASE NORMALIZATION
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- Conceptual explanation of the normalization process
-- The final design remains the existing five-table UAMS schema.
-- =========================================

-- BEFORE NORMALIZATION: conceptual unnormalized relation
-- UAMS_RAW(Student_ID, Student_Name, Email, Courses,
--          Lecturer_Name, Lecturer_Email, Credits, Grade)
--
-- Example conceptual record:
-- Student_ID 101, Student_Name 'Pratham Mudgal',
-- Email 'pratham@uni.com', Courses 'Databases, AI',
-- Lecturer_Name 'John Smith, Anna Brown',
-- Lecturer_Email 'john@uni.com, anna@uni.com',
-- Credits '6, 8', Grade '9.0, 8.5'
--
-- Problems:
-- * Courses and lecturer details contain multiple values in one field.
-- * Student and lecturer details repeat for each course.
-- * Updating a lecturer or student can require many row changes.


-- =========================================
-- 1. FIRST NORMAL FORM (1NF)
-- =========================================
-- Make every field atomic and remove repeating groups.
-- Use one row per student-course enrollment.
--
-- Conceptual UAMS_1NF:
-- UAMS_1NF(Student_ID, Student_Name, Email, Course_ID,
--          Course_Name, Credits, Lecturer_ID, Lecturer_Name,
--          Lecturer_Email, Grade)
--
-- Example rows for student 101:
-- (101, 'Pratham Mudgal', 'pratham@uni.com', 301,
--  'Databases', 6, 201, 'John Smith', 'john@uni.com', 9.0)
-- (101, 'Pratham Mudgal', 'pratham@uni.com', 302,
--  'Artificial Intelligence', 8, 202, 'Anna Brown',
--  'anna@uni.com', 8.5)
--
-- Every attribute contains one value, but student/course/lecturer
-- details are repeated across rows.


-- =========================================
-- 2. SECOND NORMAL FORM (2NF)
-- =========================================
-- 2NF requires 1NF and no partial dependency on part of a
-- composite candidate key. In the conceptual UAMS_1NF relation,
-- a natural enrollment key is (Student_ID, Course_ID).
--
-- Student_Name and Email depend only on Student_ID.
-- Course_Name, Credits, Lecturer_ID, Lecturer_Name and
-- Lecturer_Email depend only on Course_ID.
-- Grade depends on the student-course enrollment.
--
-- Separate the partial dependencies into:
-- STUDENT(Student_ID, First_Name, Last_Name, Email, Date_of_Birth)
-- COURSE(Course_ID, Course_Name, Credits, Lecturer_ID,
--       Lecturer_Name, Lecturer_Email)
-- ENROLLMENT(Enrollment_ID, Student_ID, Course_ID,
--            Enrollment_Date, Semester)
-- RESULT(Result_ID, Enrollment_ID, Grade, Exam_Date)
--
-- In the actual final design, each table uses a single-column
-- primary key, so partial dependencies on a composite primary key
-- cannot occur in those final tables.


-- =========================================
-- 3. THIRD NORMAL FORM (3NF)
-- =========================================
-- COURSE has a transitive dependency:
-- Course_ID -> Lecturer_ID -> Lecturer_Name, Lecturer_Email
--
-- Lecturer_Name and Lecturer_Email describe the lecturer, not
-- the course. Move those attributes into LECTURER:
--
-- LECTURER(Lecturer_ID, First_Name, Last_Name, Email)
-- COURSE(Course_ID, Course_Name, Credits, Lecturer_ID)
--
-- Final normalized design:
-- STUDENT(Student_ID, First_Name, Last_Name, Email, Date_of_Birth)
-- LECTURER(Lecturer_ID, First_Name, Last_Name, Email)
-- COURSE(Course_ID, Course_Name, Credits, Lecturer_ID)
-- ENROLLMENT(Enrollment_ID, Student_ID, Course_ID,
--            Enrollment_Date, Semester)
-- RESULT(Result_ID, Enrollment_ID, Grade, Exam_Date)
--
-- Each non-key attribute depends on the key, the whole key,
-- and nothing but the key. This design is in 3NF and BCNF
-- under the stated functional dependencies.


-- =========================================
-- 4. DISPLAY THE NORMALIZED TABLES
-- =========================================
SELECT * FROM STUDENT;
SELECT * FROM LECTURER;
SELECT * FROM COURSE;
SELECT * FROM ENROLLMENT;
SELECT * FROM RESULT;


-- =========================================
-- 5. DISPLAY RELATED DATA USING JOIN
-- =========================================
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
