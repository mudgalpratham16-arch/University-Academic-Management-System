
-- =========================================
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- HOMEWORK 1: BASIC SQL QUERIES
-- =========================================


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


-- 9. Update a student's email
SAVEPOINT before_update_demo;

UPDATE STUDENT
SET Email = 'pratham.updated@uni.com'
WHERE Student_ID = 101;

ROLLBACK TO before_update_demo;

COMMIT;


-- Verify the update
SELECT * FROM STUDENT
WHERE Student_ID = 101;


-- 10. Delete a sample enrollment
SAVEPOINT before_delete_demo;

DELETE FROM ENROLLMENT
WHERE Enrollment_ID = 404;

ROLLBACK TO before_delete_demo;

COMMIT;


-- Verify the deletion
SELECT * FROM ENROLLMENT;
