
-- =========================================
-- HOMEWORK 4: STATEMENT-LEVEL TRIGGER
-- UNIVERSITY ACADEMIC MANAGEMENT SYSTEM
-- =========================================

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

-- Test note:
-- The statement trigger fires once for each UPDATE statement on STUDENT.
-- In the final master script, the two email UPDATE statements used
-- for the row-trigger demonstration each also fire this trigger.
-- The later table-wide UPDATE fires it once more. Therefore those
-- three test UPDATE statements produce three statement-log rows.
