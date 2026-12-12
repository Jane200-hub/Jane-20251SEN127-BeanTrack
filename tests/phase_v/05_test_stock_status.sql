
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests the stock status function.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_ITEM_ID NUMBER;
    V_ITEM_NAME VARCHAR2(150);
    V_STATUS VARCHAR2(30);
BEGIN
    SELECT INVENTORY_ITEM_ID, ITEM_NAME
    INTO V_ITEM_ID, V_ITEM_NAME
    FROM INVENTORY_ITEMS
    WHERE ROWNUM = 1;

    V_STATUS := FN_GET_STOCK_STATUS(V_ITEM_ID);

    DBMS_OUTPUT.PUT_LINE('Test: Get Stock Status');
    DBMS_OUTPUT.PUT_LINE('Inventory Item ID: ' || V_ITEM_ID);
    DBMS_OUTPUT.PUT_LINE('Item Name: ' || V_ITEM_NAME);
    DBMS_OUTPUT.PUT_LINE('Stock Status: ' || V_STATUS);
    DBMS_OUTPUT.PUT_LINE('TEST EXECUTION: COMPLETED');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: No inventory items found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
