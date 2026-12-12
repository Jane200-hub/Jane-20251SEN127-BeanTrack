
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests exception handling for invalid stock adjustments.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_NEW_BALANCE NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Test: Invalid Stock Adjustment');

    PR_ADJUST_STOCK(
        2,
        -999999,
        'Exception handling test',
        V_NEW_BALANCE
    );

    DBMS_OUTPUT.PUT_LINE('TEST FAILED: Invalid adjustment was accepted.');

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20002 THEN
            DBMS_OUTPUT.PUT_LINE('Expected Error Received: ' || SQLERRM);
            DBMS_OUTPUT.PUT_LINE('EXCEPTION TEST: PASSED');
        ELSE
            DBMS_OUTPUT.PUT_LINE('UNEXPECTED ERROR: ' || SQLERRM);
        END IF;
END;
/
