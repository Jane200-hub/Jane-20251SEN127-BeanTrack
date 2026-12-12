/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack
Description: Tests transaction rollback.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_BEFORE NUMBER;
    V_AFTER NUMBER;
    V_NEW_BALANCE NUMBER;
BEGIN
    SELECT QUANTITY_ON_HAND
    INTO V_BEFORE
    FROM INVENTORY_ITEMS
    WHERE INVENTORY_ITEM_ID = 2;

    DBMS_OUTPUT.PUT_LINE('Stock Before Test: ' || V_BEFORE);

    SAVEPOINT TEST_START;

    BEGIN
        PR_ADJUST_STOCK(
            2,
            -999999,
            'Rollback test',
            V_NEW_BALANCE
        );
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Expected Error: ' || SQLERRM);
    END;

    ROLLBACK TO TEST_START;

    SELECT QUANTITY_ON_HAND
    INTO V_AFTER
    FROM INVENTORY_ITEMS
    WHERE INVENTORY_ITEM_ID = 2;

    DBMS_OUTPUT.PUT_LINE('Stock After Rollback: ' || V_AFTER);

    IF V_BEFORE = V_AFTER THEN
        DBMS_OUTPUT.PUT_LINE('ROLLBACK TEST: PASSED');
    ELSE
        DBMS_OUTPUT.PUT_LINE('ROLLBACK TEST: FAILED');
    END IF;
END;
/
