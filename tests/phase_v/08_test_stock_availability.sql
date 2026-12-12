
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests the stock availability function.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_ITEM_ID NUMBER;
    V_ITEM_NAME VARCHAR2(150);
    V_AVAILABLE NUMBER;
    V_REQUIRED NUMBER := 5;
BEGIN
    SELECT INVENTORY_ITEM_ID, ITEM_NAME
    INTO V_ITEM_ID, V_ITEM_NAME
    FROM INVENTORY_ITEMS
    WHERE ROWNUM = 1;

    V_AVAILABLE := FN_CHECK_STOCK_AVAILABILITY(
        V_ITEM_ID,
        V_REQUIRED
    );

    DBMS_OUTPUT.PUT_LINE('Test: Check Stock Availability');
    DBMS_OUTPUT.PUT_LINE('Inventory Item ID: ' || V_ITEM_ID);
    DBMS_OUTPUT.PUT_LINE('Item Name: ' || V_ITEM_NAME);
    DBMS_OUTPUT.PUT_LINE('Required Quantity: ' || V_REQUIRED);

    IF V_AVAILABLE = 1 THEN
        DBMS_OUTPUT.PUT_LINE('Stock Available: YES');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Stock Available: NO');
    END IF;

    DBMS_OUTPUT.PUT_LINE('Function Result: ' || V_AVAILABLE);
    DBMS_OUTPUT.PUT_LINE('TEST EXECUTION: COMPLETED');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
