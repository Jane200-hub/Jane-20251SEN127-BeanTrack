
-- =====================================================
-- Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack
-- Phase: VI - Security Trigger
-- Description: Blocks employee inventory changes on
-- weekdays and registered public holidays.
-- =====================================================

CREATE OR REPLACE TRIGGER TRG_INVENTORY_WEEKDAY_RESTRICTION
BEFORE INSERT OR UPDATE OR DELETE
ON INVENTORY_ITEMS
FOR EACH ROW
DECLARE
    V_RESULT VARCHAR2(30);
    V_OPERATION VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSE
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_EMPLOYEE_RESTRICTION(SYSDATE);

    IF V_RESULT <> 'ALLOWED_WEEKEND' THEN
        PR_LOG_AUDIT_ATTEMPT(
            'INVENTORY_ITEMS',
            V_OPERATION,
            'DENIED',
            'Employee operations are restricted on weekdays and public holidays.'
        );

        RAISE_APPLICATION_ERROR(
            -20083,
            'Operation denied: employees cannot modify inventory on weekdays or public holidays.'
        );
    ELSE
        PR_LOG_AUDIT_ATTEMPT(
            'INVENTORY_ITEMS',
            V_OPERATION,
            'ALLOWED',
            NULL
        );
    END IF;
END;
/
