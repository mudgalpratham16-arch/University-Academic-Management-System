-- =========================================
-- HOMEWORK 4: ROW-LEVEL TRIGGER
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- =========================================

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