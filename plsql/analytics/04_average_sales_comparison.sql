
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Compares individual sales with the average sales of each outlet.
*/

SELECT
    S.OUTLET_ID,
    O.OUTLET_NAME,
    S.SALE_DATE,
    S.SALE_ID,
    S.TOTAL_AMOUNT,
    AVG(S.TOTAL_AMOUNT) OVER (
        PARTITION BY S.OUTLET_ID
    ) AS OUTLET_AVERAGE_SALES,
    S.TOTAL_AMOUNT -
    AVG(S.TOTAL_AMOUNT) OVER (
        PARTITION BY S.OUTLET_ID
    ) AS DIFFERENCE_FROM_AVERAGE
FROM SALES S
JOIN OUTLETS O
    ON S.OUTLET_ID = O.OUTLET_ID
ORDER BY
    S.OUTLET_ID,
    S.SALE_DATE,
    S.SALE_ID;
