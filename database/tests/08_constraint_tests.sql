/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Script: 08_constraint_tests.sql
Purpose: Test CHECK, FOREIGN KEY and UNIQUE constraints.
Phase: IV - Constraint Testing

NOTE:
The Oracle errors expected in this script are intentional.
They demonstrate that database constraints reject invalid records.
All temporary test records are rolled back.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET SERVEROUTPUT ON;
SET PAGESIZE 100;
SET LINESIZE 150;

PROMPT ==========================================
PROMPT BEANTRACK - PHASE IV CONSTRAINT TESTING
PROMPT ==========================================

-- Confirm the database container.
SHOW CON_NAME;

-- =================================================
-- PREPARATION: CREATE TEMPORARY PARENT RECORDS
-- =================================================

INSERT INTO OUTLETS (
    OUTLET_ID,
    OUTLET_CODE,
    OUTLET_NAME
)
VALUES (
    900001,
    'TEST_OUTLET',
    'Temporary Test Outlet'
);

INSERT INTO PRODUCT_CATEGORIES (
    CATEGORY_ID,
    CATEGORY_NAME,
    DESCRIPTION
)
VALUES (
    900001,
    'TEST_CATEGORY',
    'Temporary test category'
);

PROMPT TEMPORARY TEST RECORDS CREATED

-- =================================================
-- TEST 1: CHECK CONSTRAINT
-- NEGATIVE INVENTORY QUANTITY
-- EXPECTED: ORA-02290
-- =================================================

PROMPT ==========================================
PROMPT TEST 1 - NEGATIVE INVENTORY QUANTITY
PROMPT EXPECTED: CHECK CONSTRAINT ERROR ORA-02290
PROMPT ==========================================

INSERT INTO INVENTORY_ITEMS (
    ITEM_NAME,
    UNIT_OF_MEASURE,
    QUANTITY_ON_HAND,
    REORDER_LEVEL,
    STATUS
)
VALUES (
    'Test Coffee Beans',
    'KG',
    -5,
    2,
    'ACTIVE'
);

PROMPT TEST 1 COMPLETED - CHECK THE ERROR ABOVE

-- =================================================
-- TEST 2: CHECK CONSTRAINT
-- NEGATIVE MENU SELLING PRICE
-- EXPECTED: ORA-02290
-- =================================================

PROMPT ==========================================
PROMPT TEST 2 - NEGATIVE MENU SELLING PRICE
PROMPT EXPECTED: CHECK CONSTRAINT ERROR ORA-02290
PROMPT ==========================================

INSERT INTO MENU_ITEMS (
    CATEGORY_ID,
    ITEM_NAME,
    SELLING_PRICE,
    STATUS
)
VALUES (
    900001,
    'Test Coffee',
    -500,
    'ACTIVE'
);

PROMPT TEST 2 COMPLETED - CHECK THE ERROR ABOVE

-- =================================================
-- TEST 3: FOREIGN KEY CONSTRAINT
-- INVALID CATEGORY REFERENCE
-- EXPECTED: ORA-02291
-- =================================================

PROMPT ==========================================
PROMPT TEST 3 - INVALID CATEGORY REFERENCE
PROMPT EXPECTED: FOREIGN KEY ERROR ORA-02291
PROMPT ==========================================

INSERT INTO MENU_ITEMS (
    CATEGORY_ID,
    ITEM_NAME,
    SELLING_PRICE,
    STATUS
)
VALUES (
    999999,
    'Invalid Category Test',
    1000,
    'ACTIVE'
);

PROMPT TEST 3 COMPLETED - CHECK THE ERROR ABOVE

-- =================================================
-- TEST 4: UNIQUE CONSTRAINT
-- DUPLICATE OUTLET CODE
-- EXPECTED: ORA-00001
-- =================================================

PROMPT ==========================================
PROMPT TEST 4 - DUPLICATE OUTLET CODE
PROMPT EXPECTED: UNIQUE CONSTRAINT ERROR ORA-00001
PROMPT ==========================================

INSERT INTO OUTLETS (
    OUTLET_ID,
    OUTLET_CODE,
    OUTLET_NAME
)
VALUES (
    900002,
    'TEST_OUTLET',
    'Duplicate Test Outlet'
);

PROMPT TEST 4 COMPLETED - CHECK THE ERROR ABOVE

-- =================================================
-- FINAL CLEANUP
-- =================================================

PROMPT ==========================================
PROMPT ROLLING BACK TEMPORARY TEST RECORDS
PROMPT ==========================================

ROLLBACK;

PROMPT ==========================================
PROMPT CONSTRAINT TESTING COMPLETED
PROMPT EXPECTED INVALID INSERTS WERE REJECTED
PROMPT ==========================================
