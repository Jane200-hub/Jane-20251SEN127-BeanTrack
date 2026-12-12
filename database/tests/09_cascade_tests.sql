/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Script: 09_cascade_tests.sql
Purpose: Demonstrate CASCADE, SET NULL and NO ACTION delete rules.
Phase: IV - Referential Integrity Testing

NOTE:
Temporary test records are created to demonstrate referential actions.
The final ROLLBACK removes all temporary changes.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET SERVEROUTPUT ON;
SET PAGESIZE 100;
SET LINESIZE 150;

PROMPT ==========================================
PROMPT BEANTRACK - PHASE IV DELETE RULE TESTING
PROMPT ==========================================

-- Confirm the current database container.
SHOW CON_NAME;

-- =================================================
-- 1. CREATE TEMPORARY PARENT RECORDS
-- =================================================

INSERT INTO PRODUCT_CATEGORIES (
    CATEGORY_ID,
    CATEGORY_NAME,
    DESCRIPTION
)
VALUES (
    990001,
    'DELETE_TEST_CATEGORY',
    'Temporary delete test'
);

INSERT INTO INVENTORY_ITEMS (
    INVENTORY_ITEM_ID,
    ITEM_NAME,
    UNIT_OF_MEASURE,
    QUANTITY_ON_HAND,
    REORDER_LEVEL,
    STATUS
)
VALUES (
    990001,
    'Delete Test Coffee Beans',
    'KG',
    10,
    2,
    'ACTIVE'
);

INSERT INTO MENU_ITEMS (
    MENU_ITEM_ID,
    CATEGORY_ID,
    ITEM_NAME,
    SELLING_PRICE,
    STATUS
)
VALUES (
    990001,
    990001,
    'Delete Test Coffee',
    1500,
    'ACTIVE'
);

INSERT INTO SUPPLIERS (
    SUPPLIER_ID,
    SUPPLIER_NAME,
    STATUS
)
VALUES (
    990001,
    'Delete Test Supplier',
    'ACTIVE'
);

PROMPT TEMPORARY PARENT RECORDS CREATED

-- =================================================
-- 2. CREATE DEPENDENT RECORDS
-- =================================================

INSERT INTO RECIPES (
    MENU_ITEM_ID,
    INVENTORY_ITEM_ID,
    QUANTITY_REQUIRED,
    UNIT_OF_MEASURE
)
VALUES (
    990001,
    990001,
    0.020,
    'KG'
);

INSERT INTO SUPPLIER_ITEMS (
    SUPPLIER_ID,
    INVENTORY_ITEM_ID,
    SUPPLIER_PRICE,
    LEAD_TIME_DAYS
)
VALUES (
    990001,
    990001,
    8000,
    3
);

INSERT INTO PURCHASE_ORDERS (
    SUPPLIER_ID,
    SUPPLIER_NAME_AT_ORDER,
    ORDER_DATE,
    STATUS,
    TOTAL_COST
)
VALUES (
    990001,
    'Delete Test Supplier',
    SYSDATE,
    'ORDERED',
    8000
);

PROMPT DEPENDENT RECORDS CREATED

-- =================================================
-- 3. TEST NO ACTION
-- EXPECTED: ORA-02292
-- =================================================

PROMPT ==========================================
PROMPT TEST 1 - NO ACTION
PROMPT EXPECTED: DELETE REJECTED WITH ORA-02292
PROMPT ==========================================

DELETE FROM PRODUCT_CATEGORIES
WHERE CATEGORY_ID = 990001;

PROMPT CHECK THAT THE CATEGORY STILL EXISTS

SELECT COUNT(*) AS CATEGORY_ROWS_REMAINING
FROM PRODUCT_CATEGORIES
WHERE CATEGORY_ID = 990001;

-- =================================================
-- 4. TEST CASCADE ON RECIPES
-- EXPECTED: RECIPE RECORD DELETED
-- =================================================

PROMPT ==========================================
PROMPT TEST 2 -
