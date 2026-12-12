/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
File: 06_index_execution_plans.sql
Purpose: Demonstrate execution plans for indexed queries.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET PAGESIZE 100;
SET LINESIZE 200;

PROMPT ==========================================
PROMPT INDEX EXECUTION PLAN DEMONSTRATIONS
PROMPT ==========================================

-- 1. Check the execution plan for a category search.
EXPLAIN PLAN FOR
SELECT
    MENU_ITEM_ID,
    ITEM_NAME,
    SELLING_PRICE
FROM MENU_ITEMS
WHERE CATEGORY_ID = 1;

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);

-- 2. Check the execution plan for sales filtered by date.
EXPLAIN PLAN FOR
SELECT
    SALE_ID,
    SALE_DATE,
    TOTAL_AMOUNT
FROM SALES
WHERE SALE_DATE >= DATE '2025-01-01'
AND SALE_DATE < DATE '2025-02-01';

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);

-- 3. Check the execution plan for sales filtered by payment method and date.
EXPLAIN PLAN FOR
SELECT
    SALE_ID,
    SALE_DATE,
    TOTAL_AMOUNT
FROM SALES
WHERE SALE_DATE >= DATE '2025-01-01'
AND PAYMENT_METHOD = 'Cash';

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);

-- 4. Check the execution plan for an inventory item search.
EXPLAIN PLAN FOR
SELECT
    INVENTORY_ITEM_ID,
    ITEM_NAME,
    QUANTITY_ON_HAND
FROM INVENTORY_ITEMS
WHERE INVENTORY_ITEM_ID = 1;

SELECT *
FROM TABLE(DBMS_XPLAN.DISPLAY);

PROMPT EXECUTION PLAN DEMONSTRATIONS COMPLETED
