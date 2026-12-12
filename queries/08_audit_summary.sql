
/*
Student: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Summary of allowed and denied operations.
*/

SELECT TABLE_NAME, OPERATION, ACTION_RESULT,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM BEANTRACK_AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION, ACTION_RESULT
ORDER BY TABLE_NAME, OPERATION, ACTION_RESULT;
