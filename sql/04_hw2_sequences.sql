
-- =========================================
-- HOMEWORK 2: SEQUENCES
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- =========================================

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

-- 6. Demonstrate using STUDENT_SEQ to generate a new ID.
-- Roll back the test row so sample data remains unchanged.
SAVEPOINT before_sequence_demo;

INSERT INTO STUDENT
    (Student_ID, First_Name, Last_Name, Email, Date_of_Birth)
VALUES
    (STUDENT_SEQ.NEXTVAL, 'Sequence', 'Test', 'sequence.test@uni.com',
     DATE '2005-01-01');

SELECT * FROM STUDENT WHERE Email = 'sequence.test@uni.com';

ROLLBACK TO before_sequence_demo;

-- Note: Oracle sequence values are not rolled back; the next value
-- may skip the ID consumed by this demonstration.
