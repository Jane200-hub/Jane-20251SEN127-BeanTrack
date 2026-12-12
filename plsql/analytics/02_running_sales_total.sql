
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Calculates cumulative sales revenue for each outlet.
*/

SELECT
    S.OUTLET_ID,
    O.OUTLET_NAME,
    S.SALE_DATE,
    S.SALE_ID,
    S.TOTAL_AMOUNT,
    SUM(S.TOTAL_AMOUNT) OVER (
        PARTITION BY S.OUTLET_ID
        ORDER BY S.SALE_DATE, S.SALE_ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL
FROM SALES S
JOIN OUTLETS O
    ON S.OUTLET_ID = O.OUTLET_ID
ORDER BY
    S.OUTLET_ID,
    S.SALE_DATE,
    S.SALE_ID;
