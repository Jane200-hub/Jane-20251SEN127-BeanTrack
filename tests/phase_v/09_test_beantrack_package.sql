
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests the BeanTrack operations package.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_ITEM_ID NUMBER := 2;
    V_STATUS VARCHAR2(30);
BEGIN
    DBMS_OUTPUT.PUT_LINE('Test: BeanTrack Operations Package');
    DBMS_OUTPUT.PUT_LINE('Package: PKG_BEANTRACK_OPERATIONS');

    V_STATUS :=
        PKG_BEANTRACK_OPERATIONS.GET_STOCK_STATUS(V_ITEM_ID);

    DBMS_OUTPUT.PUT_LINE('Inventory Item ID: ' || V_ITEM_ID);
    DBMS_OUTPUT.PUT_LINE('Stock Status: ' || V_STATUS);
    DBMS_OUTPUT.PUT_LINE('PACKAGE TEST: PASSED');
    DBMS_OUTPUT.PUT_LINE('TEST EXECUTION: COMPLETED');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('PACKAGE TEST: FAILED');
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
