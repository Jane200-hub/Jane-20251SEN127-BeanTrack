
/*
Student: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Queries for reviewing audit records.
*/

-- View all audit records
SELECT AUDIT_ID, USER_NAME, ACTION_DATE,
       TABLE_NAME, OPERATION, ACTION_RESULT, ERROR_MESSAGE
FROM BEANTRACK_AUDIT_LOG
ORDER BY AUDIT_ID DESC;

-- View denied operations
SELECT *
FROM BEANTRACK_AUDIT_LOG
WHERE ACTION_RESULT = 'DENIED'
ORDER BY ACTION_DATE DESC;

-- View successful operations
SELECT *
FROM BEANTRACK_AUDIT_LOG
WHERE ACTION_RESULT = 'ALLOWED'
ORDER BY ACTION_DATE DESC;
