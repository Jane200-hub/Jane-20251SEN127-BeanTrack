
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests the inventory reorder checking procedure.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_ITEMS_FOUND NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Test: Check Reorder Items');
    DBMS_OUTPUT.PUT_LINE('Checking inventory levels...');

    PR_CHECK_REORDER_ITEMS(V_ITEMS_FOUND);

    DBMS_OUTPUT.PUT_LINE('Items requiring reorder: ' || V_ITEMS_FOUND);
    DBMS_OUTPUT.PUT_LINE('TEST EXECUTION: COMPLETED');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
