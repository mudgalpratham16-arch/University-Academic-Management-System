
-- =========================================
-- 1. INSERT STUDENTS
-- =========================================

INSERT INTO STUDENT VALUES
(101, 'Pratham', 'Mudgal', 'pratham@uni.com', DATE '2005-05-15');

INSERT INTO STUDENT VALUES
(102, 'Rahul', 'Sharma', 'rahul@uni.com', DATE '2004-08-20');

INSERT INTO STUDENT VALUES
(103, 'Aman', 'Singh', 'aman@uni.com', DATE '2005-02-10');


-- =========================================
-- 2. INSERT LECTURERS
-- =========================================

INSERT INTO LECTURER VALUES
(201, 'John', 'Smith', 'john@uni.com');

INSERT INTO LECTURER VALUES
(202, 'Anna', 'Brown', 'anna@uni.com');


-- =========================================
-- 3. INSERT COURSES
-- =========================================

INSERT INTO COURSE VALUES
(301, 'Databases', 6, 201);

INSERT INTO COURSE VALUES
(302, 'Artificial Intelligence', 8, 202);

INSERT INTO COURSE VALUES
(303, 'Programming', 6, 201);


-- =========================================
-- 4. INSERT ENROLLMENTS
-- =========================================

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


-- =========================================
-- 5. INSERT RESULTS
-- =========================================

INSERT INTO RESULT VALUES
(501, 401, 9.0, DATE '2026-01-15');

INSERT INTO RESULT VALUES
(502, 402, 8.5, DATE '2026-01-18');

INSERT INTO RESULT VALUES
(503, 403, 7.0, DATE '2026-01-15');


-- =========================================
-- SAVE CHANGES
-- =========================================

COMMIT;
