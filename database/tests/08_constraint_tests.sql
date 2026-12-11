
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Script: 08_constraint_tests.sql
Purpose: Test CHECK, FOREIGN KEY and UNIQUE constraints.
*/

SET ECHO ON;
SET FEEDBACK ON;

PROMPT ==========================================
PROMPT PHASE IV - CONSTRAINT TESTING
PROMPT ==========================================

-- Create temporary parent records for testing
INSERT INTO OUTLETS (OUTLET_ID, OUTLET_CODE, OUTLET_NAME)
VALUES (900001, 'TEST_OUTLET', 'Temporary Test Outlet');

INSERT INTO PRODUCT_CATEGORIES (CATEGORY_ID, CATEGORY_NAME, DESCRIPTION)
VALUES (900001, 'TEST_CATEGORY', 'Temporary test category');

PROMPT ==========================================
PROMPT TEST 1 - NEGATIVE INVENTORY QUANTITY
PROMPT EXPECTED: CHECK CONSTRAINT ERROR
PROMPT ==========================================

INSERT INTO INVENTORY_ITEMS
    (ITEM_NAME, UNIT_OF_MEASURE, QUANTITY_ON_HAND, REORDER_LEVEL, STATUS)
VALUES
    ('Test Coffee Beans', 'KG', -5, 2, 'ACTIVE');

PROMPT ==========================================
PROMPT TEST 2 - NEGATIVE MENU SELLING PRICE
PROMPT EXPECTED: CHECK CONSTRAINT ERROR
PROMPT ==========================================

INSERT INTO MENU_ITEMS
    (CATEGORY_ID, ITEM_NAME, SELLING_PRICE, STATUS)
VALUES
    (900001, 'Test Coffee', -500, 'ACTIVE');

PROMPT ==========================================
PROMPT TEST 3 - INVALID CATEGORY REFERENCE
PROMPT EXPECTED: FOREIGN KEY CONSTRAINT ERROR
PROMPT ==========================================

INSERT INTO MENU_ITEMS
    (CATEGORY_ID, ITEM_NAME, SELLING_PRICE, STATUS)
VALUES
    (999999, 'Invalid Category Test', 1000, 'ACTIVE');

PROMPT ==========================================
PROMPT TEST 4 - DUPLICATE OUTLET CODE
PROMPT EXPECTED: UNIQUE CONSTRAINT ERROR
PROMPT ==========================================

INSERT INTO OUTLETS (OUTLET_ID, OUTLET_CODE, OUTLET_NAME)
VALUES (900002, 'TEST_OUTLET', 'Duplicate Test Outlet');

PROMPT ==========================================
PROMPT REMOVE TEMPORARY TEST RECORDS
PROMPT ==========================================

ROLLBACK;

PROMPT ==========================================
PROMPT CONSTRAINT TESTING COMPLETED
PROMPT ==========================================
