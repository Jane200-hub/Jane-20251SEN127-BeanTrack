
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Compares each sale with the previous sale from the same outlet.
*/

SELECT
    S.OUTLET_ID,
    O.OUTLET_NAME,
    S.SALE_DATE,
    S.SALE_ID,
    S.TOTAL_AMOUNT,
    LAG(S.TOTAL_AMOUNT) OVER (
        PARTITION BY S.OUTLET_ID
        ORDER BY S.SALE_DATE, S.SALE_ID
    ) AS PREVIOUS_SALE_AMOUNT,
    S.TOTAL_AMOUNT -
    LAG(S.TOTAL_AMOUNT) OVER (
        PARTITION BY S.OUTLET_ID
        ORDER BY S.SALE_DATE, S.SALE_ID
    ) AS SALES_DIFFERENCE
FROM SALES S
JOIN OUTLETS O
    ON S.OUTLET_ID = O.OUTLET_ID
ORDER BY
    S.OUTLET_ID,
    S.SALE_DATE,
    S.SALE_ID;
