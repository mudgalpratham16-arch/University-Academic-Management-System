-- =========================================
-- HOMEWORK 2: REGULAR EXPRESSIONS AND VIEWS
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- =========================================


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