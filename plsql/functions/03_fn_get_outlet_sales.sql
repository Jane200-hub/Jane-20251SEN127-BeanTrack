
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Calculates total sales revenue for a specific outlet.
*/

CREATE OR REPLACE FUNCTION FN_GET_OUTLET_SALES (
    P_OUTLET_ID IN OUTLETS.OUTLET_ID%TYPE
)
RETURN NUMBER
AS
    V_TOTAL_SALES NUMBER(14,2);
BEGIN
    SELECT NVL(SUM(TOTAL_AMOUNT), 0)
    INTO V_TOTAL_SALES
    FROM SALES
    WHERE OUTLET_ID = P_OUTLET_ID;

    RETURN V_TOTAL_SALES;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20061,
            'Unable to calculate outlet sales: ' || SQLERRM
        );
END;
/
