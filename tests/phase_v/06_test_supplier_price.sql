
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests the supplier price function.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_SUPPLIER_ID NUMBER;
    V_ITEM_ID NUMBER;
    V_PRICE NUMBER;
BEGIN
    SELECT SUPPLIER_ID, INVENTORY_ITEM_ID, SUPPLIER_PRICE
    INTO V_SUPPLIER_ID, V_ITEM_ID, V_PRICE
    FROM SUPPLIER_ITEMS
    WHERE ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('Test: Get Supplier Price');
    DBMS_OUTPUT.PUT_LINE('Supplier ID: ' || V_SUPPLIER_ID);
    DBMS_OUTPUT.PUT_LINE('Inventory Item ID: ' || V_ITEM_ID);

    V_PRICE := FN_GET_SUPPLIER_PRICE(V_SUPPLIER_ID, V_ITEM_ID);

    DBMS_OUTPUT.PUT_LINE('Supplier Price: ' || V_PRICE);
    DBMS_OUTPUT.PUT_LINE('TEST EXECUTION: COMPLETED');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
