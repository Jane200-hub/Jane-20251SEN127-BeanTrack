
/*
Student: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Holiday records and upcoming-month checks.
*/

-- Display registered holidays
SELECT HOLIDAY_ID, HOLIDAY_DATE, HOLIDAY_NAME, COUNTRY
FROM HOLIDAYS
ORDER BY HOLIDAY_DATE;

-- Display holidays in the upcoming month
SELECT HOLIDAY_DATE, HOLIDAY_NAME, COUNTRY
FROM HOLIDAYS
WHERE HOLIDAY_DATE >= ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1)
  AND HOLIDAY_DATE < ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 2)
ORDER BY HOLIDAY_DATE;
