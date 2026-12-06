-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM (UAMS)
-- FILE: 01_create_tables.sql
-- Create the five core tables. Run once in a clean Oracle schema.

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
    FOREIGN KEY (Lecturer_ID) REFERENCES LECTURER(Lecturer_ID)
);

CREATE TABLE ENROLLMENT (
    Enrollment_ID NUMBER PRIMARY KEY,
    Student_ID NUMBER NOT NULL,
    Course_ID NUMBER NOT NULL,
    Enrollment_Date DATE DEFAULT SYSDATE,
    Semester VARCHAR2(20) NOT NULL,
    FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID)
);

CREATE TABLE RESULT (
    Result_ID NUMBER PRIMARY KEY,
    Enrollment_ID NUMBER UNIQUE NOT NULL,
    Grade NUMBER(3,1) NOT NULL CHECK (Grade BETWEEN 1 AND 10),
    Exam_Date DATE,
    FOREIGN KEY (Enrollment_ID) REFERENCES ENROLLMENT(Enrollment_ID)
);

-- Notes:
-- Grade NUMBER(3,1) supports 10.0, unlike NUMBER(2,1).
-- Enrollment_Date defaults to SYSDATE when no date is supplied.
-- Run this script once in a clean schema; existing tables cause ORA-00955.
