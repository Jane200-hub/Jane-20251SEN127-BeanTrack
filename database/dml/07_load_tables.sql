/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Phase IV - Task 9: Load Permanent Tables
Purpose: Transfer cleaned product and transaction data into permanent tables.

IMPORTANT:
This is a one-time data loading script.
Do not execute it again after successful loading,
because duplicate records may be created.
*/

SET SERVEROUTPUT ON;
SET FEEDBACK ON;
SET ECHO ON;
SET PAGESIZE 100;
SET LINESIZE 150;

PROMPT ==========================================
PROMPT BEANTRACK PERMANENT DATA LOADING
PROMPT ==========================================

-- Confirm the current PDB before loading data.
SHOW CON_NAME;

-- =================================================
-- 1. LOAD PRODUCT CATEGORIES
-- =================================================

INSERT INTO PRODUCT_CATEGORIES (
    CATEGORY_ID,
    CATEGORY_NAME,
    DESCRIPTION
)
SELECT
    ROW_NUMBER() OVER (ORDER BY CATEGORY_NAME),
    CATEGORY_NAME,
    'Product category imported from the source dataset'
FROM (
    SELECT DISTINCT CATEGORY_NAME
    FROM CLN_PRODUCTS
    WHERE CATEGORY_NAME IS NOT NULL
);

PROMPT PRODUCT CATEGORIES LOADED

-- =================================================
-- 2. LOAD OUTLETS
-- =================================================

INSERT INTO OUTLETS (
    OUTLET_ID,
    OUTLET_CODE,
    OUTLET_NAME
)
SELECT
    ROW_NUMBER() OVER (ORDER BY OUTLET_CODE),
    OUTLET_CODE,
    OUTLET_CODE
FROM (
    SELECT DISTINCT OUTLET_CODE
    FROM CLN_TRANSACTIONS
    WHERE OUTLET_CODE IS NOT NULL
);

PROMPT OUTLETS LOADED

-- =================================================
-- 3. LOAD MENU ITEMS
-- =================================================
-- MENU_ITEM_ID is generated automatically by Oracle.

INSERT INTO MENU_ITEMS (
    CATEGORY_ID,
    SOURCE_PRODUCT_ID,
    ITEM_NAME,
    VARIANT,
    SELLING_PRICE,
    DESCRIPTION,
    STATUS
)
SELECT
    C.CATEGORY_ID,
    P.SOURCE_PRODUCT_ID,
    P.ITEM_NAME,
    P.VARIANT,
    P.SELLING_PRICE,
    P.DESCRIPTION,
    P.STATUS
FROM CLN_PRODUCTS P
JOIN PRODUCT_CATEGORIES C
    ON C.CATEGORY_NAME = P.CATEGORY_NAME;

PROMPT MENU ITEMS LOADED

-- =================================================
-- 4. LOAD SALES TRANSACTIONS
-- =================================================
-- SALE_ID is generated automatically by Oracle.
-- TAX_AMOUNT is calculated as the difference between
-- the rounded total and rounded net sales to maintain
-- the sales total consistency constraint.

INSERT INTO SALES (
    OUTLET_ID,
    SOURCE_RECEIPT_NUMBER,
    SALE_DATE,
    NET_SALES_AMOUNT,
    TAX_AMOUNT,
    TOTAL_AMOUNT,
    PAYMENT_METHOD,
    LOYALTY_CARD_USED,
    STATUS
)
SELECT
    O.OUTLET_ID,
    T.SOURCE_RECEIPT_NUMBER,
    T.SALE_DATE,
    ROUND(T.NET_SALES_AMOUNT, 2),
    ROUND(T.TOTAL_AMOUNT, 2) - ROUND(T.NET_SALES_AMOUNT, 2),
    ROUND(T.TOTAL_AMOUNT, 2),
    T.PAYMENT_METHOD,
    T.LOYALTY_CARD_USED,
    'COMPLETED'
FROM CLN_TRANSACTIONS T
JOIN OUTLETS O
    ON O.OUTLET_CODE = T.OUTLET_CODE;

PROMPT SALES TRANSACTIONS LOADED

-- =================================================
-- 5. SALE ITEMS DATA LIMITATION
-- =================================================
-- The source dataset contains transaction-level item
-- descriptions but does not provide reliable individual
-- product quantities and selling prices for every item.
-- Therefore, SALE_ITEMS is not populated with fabricated
-- records. It remains available for future operational use.

PROMPT SALE_ITEMS NOT POPULATED DUE TO SOURCE DATA LIMITATION

-- =================================================
-- 6. DISPLAY PERMANENT TABLE LOADING RESULTS
-- =================================================

PROMPT ==========================================
PROMPT PERMANENT TABLE LOADING RESULTS
PROMPT ==========================================

SELECT 'PRODUCT_CATEGORIES' AS TABLE_NAME,
       COUNT(*) AS TOTAL_ROWS
FROM PRODUCT_CATEGORIES

UNION ALL

SELECT 'OUTLETS', COUNT(*)
FROM OUTLETS

UNION ALL

SELECT 'MENU_ITEMS', COUNT(*)
FROM MENU_ITEMS

UNION ALL

SELECT 'SALES', COUNT(*)
FROM SALES;

-- =================================================
-- 7. VERIFY SALES TOTAL CONSISTENCY
-- =================================================

PROMPT ==========================================
PROMPT SALES TOTAL VALIDATION
PROMPT ==========================================

SELECT COUNT(*) AS INVALID_SALES_TOTALS
FROM SALES
WHERE ABS(TOTAL_AMOUNT - (NET_SALES_AMOUNT + TAX_AMOUNT)) > 0.01;

PROMPT ==========================================
PROMPT TASK 9 LOADING COMPLETED
PROMPT ==========================================

COMMIT;
