-- =========================================
-- HOMEWORK 2: INDEXES
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- =========================================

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