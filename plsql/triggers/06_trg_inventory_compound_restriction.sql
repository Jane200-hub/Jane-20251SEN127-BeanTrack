
/*
Student: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Restricts inventory operations on weekdays and holidays.
*/

CREATE OR REPLACE TRIGGER TRG_INVENTORY_COMPOUND_RESTRICTION
FOR INSERT OR UPDATE OR DELETE ON INVENTORY_ITEMS
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
        V_RESULT VARCHAR2(30);
        V_CHECK_DATE DATE;
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSE
            V_OPERATION := 'DELETE';
        END IF;

        V_CHECK_DATE := PKG_BEANTRACK_TEST_CLOCK.GET_TEST_DATE();

        V_RESULT := FN_CHECK_EMPLOYEE_RESTRICTION(V_CHECK_DATE);

        IF V_RESULT <> 'ALLOWED_WEEKEND' THEN

            PR_LOG_AUDIT_ATTEMPT(
                'INVENTORY_ITEMS',
                V_OPERATION,
                'DENIED',
                'Operation restricted: ' || V_RESULT
            );

            RAISE_APPLICATION_ERROR(
                -20083,
                'Operation denied: ' || V_RESULT
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        PR_LOG_AUDIT_ATTEMPT(
            'INVENTORY_ITEMS',
            V_OPERATION,
            'ALLOWED',
            NULL
        );
    END AFTER STATEMENT;

END TRG_INVENTORY_COMPOUND_RESTRICTION;
/
