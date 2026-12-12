
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests the inventory reorder checking procedure.
*/

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('Test: Check Reorder Items');
    DBMS_OUTPUT.PUT_LINE('Checking inventory levels...');

    PR_CHECK_REORDER_ITEMS;

    DBMS_OUTPUT.PUT_LINE('TEST EXECUTION: COMPLETED');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
