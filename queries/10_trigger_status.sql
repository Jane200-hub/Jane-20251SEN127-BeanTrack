
/*
Student: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Verification of trigger status.
*/

SELECT TRIGGER_NAME, TABLE_NAME, STATUS,
       TRIGGERING_EVENT
FROM USER_TRIGGERS
WHERE TABLE_NAME = 'INVENTORY_ITEMS'
ORDER BY TRIGGER_NAME;
