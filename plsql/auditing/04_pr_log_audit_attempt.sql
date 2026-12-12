
-- =====================================================
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack
-- Phase: VI - Audit Logging
-- Description: Records allowed and denied database operations.
-- =====================================================

CREATE OR REPLACE PROCEDURE PR_LOG_AUDIT_ATTEMPT (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION IN VARCHAR2,
    P_ACTION_RESULT IN VARCHAR2,
    P_ERROR_MESSAGE IN VARCHAR2 DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO BEANTRACK_AUDIT_LOG (
        USER_NAME,
        ACTION_DATE,
        TABLE_NAME,
        OPERATION,
        ACTION_RESULT,
        ERROR_MESSAGE
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_ACTION_RESULT),
        P_ERROR_MESSAGE
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
