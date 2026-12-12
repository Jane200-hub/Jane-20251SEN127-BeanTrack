
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Tests the outlet sales function.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_OUTLET_ID NUMBER;
    V_OUTLET_NAME VARCHAR2(150);
    V_TOTAL_SALES NUMBER;
BEGIN
    SELECT OUTLET_ID, OUTLET_NAME
    INTO V_OUTLET_ID, V_OUTLET_NAME
    FROM OUTLETS
    WHERE ROWNUM = 1;

    V_TOTAL_SALES := FN_GET_OUTLET_SALES(V_OUTLET_ID);

    DBMS_OUTPUT.PUT_LINE('Test: Get Outlet Sales');
    DBMS_OUTPUT.PUT_LINE('Outlet ID: ' || V_OUTLET_ID);
    DBMS_OUTPUT.PUT_LINE('Outlet Name: ' || V_OUTLET_NAME);
    DBMS_OUTPUT.PUT_LINE('Total Sales: ' || V_TOTAL_SALES);
    DBMS_OUTPUT.PUT_LINE('TEST EXECUTION: COMPLETED');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
