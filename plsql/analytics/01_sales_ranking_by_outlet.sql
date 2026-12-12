
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Ranks outlets according to their total sales revenue.
*/

SELECT
    O.OUTLET_ID,
    O.OUTLET_NAME,
    SUM(S.TOTAL_AMOUNT) AS TOTAL_REVENUE,
    RANK() OVER (
        ORDER BY SUM(S.TOTAL_AMOUNT) DESC
    ) AS SALES_RANK
FROM OUTLETS O
JOIN SALES S
    ON O.OUTLET_ID = S.OUTLET_ID
GROUP BY
    O.OUTLET_ID,
    O.OUTLET_NAME
ORDER BY SALES_RANK;
