/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Script: 10_validation.sql
Purpose: Validate permanent data, constraints, relationships and query results.
Phase: IV - Data Validation and Testing
*/

SET ECHO ON;
SET FEEDBACK ON;
SET PAGESIZE 100;
SET LINESIZE 180;

PROMPT ==========================================
PROMPT BEANTRACK - PHASE IV DATA VALIDATION
PROMPT ==========================================

-- Confirm the current PDB.
SHOW CON_NAME;

-- =================================================
-- 1. VALIDATE RECORD COUNTS
-- =================================================

PROMPT ==========================================
PROMPT 1. RECORD COUNT VALIDATION
PROMPT ==========================================

SELECT 'STG_PRODUCTS' AS TABLE_NAME, COUNT(*) AS TOTAL_ROWS
FROM STG_PRODUCTS
UNION ALL
SELECT 'CLN_PRODUCTS', COUNT(*)
FROM CLN_PRODUCTS
UNION ALL
SELECT 'MENU_ITEMS', COUNT(*)
FROM MENU_ITEMS
UNION ALL
SELECT 'STG_TRANSACTIONS', COUNT(*)
FROM STG_TRANSACTIONS
UNION ALL
SELECT 'CLN_TRANSACTIONS', COUNT(*)
FROM CLN_TRANSACTIONS
UNION ALL
SELECT 'SALES', COUNT(*)
FROM SALES;

-- =================================================
-- 2. VALIDATE DATABASE CONSTRAINTS
-- =================================================

PROMPT ==========================================
PROMPT 2. CONSTRAINT VALIDATION
PROMPT ==========================================

SELECT
    CONSTRAINT_TYPE,
    STATUS,
    VALIDATED,
    COUNT(*) AS TOTAL_CONSTRAINTS
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
    'PRODUCT_CATEGORIES',
    'MENU_ITEMS',
    'INVENTORY_ITEMS',
    'RECIPES',
    'SALES',
    'SALE_ITEMS',
    'STOCK_MOVEMENTS',
    'SUPPLIERS',
    'SUPPLIER_ITEMS',
    'PURCHASE_ORDERS',
    'PURCHASE_ORDER_LINES',
    'WASTE_RECORDS',
    'OUTLETS'
)
GROUP BY CONSTRAINT_TYPE, STATUS, VALIDATED
ORDER BY CONSTRAINT_TYPE;

-- =================================================
-- 3. CHECK FOR DISABLED OR UNVALIDATED CONSTRAINTS
-- =================================================

PROMPT ==========================================
PROMPT 3. DISABLED OR UNVALIDATED CONSTRAINTS
PROMPT EXPECTED: NO ROWS SELECTED
PROMPT ==========================================

SELECT
    C.CONSTRAINT_NAME,
    C.TABLE_NAME,
    C.STATUS,
    C.VALIDATED
FROM USER_CONSTRAINTS C
JOIN USER_TABLES T
    ON T.TABLE_NAME = C.TABLE_NAME
WHERE C.STATUS <> 'ENABLED'
   OR C.VALIDATED <> 'VALIDATED';

-- =================================================
-- 4. VALIDATE FOREIGN KEY RELATIONSHIPS
-- =================================================

PROMPT ==========================================
PROMPT 4. FOREIGN KEY ORPHAN VALIDATION
PROMPT EXPECTED: ZERO ORPHAN RECORDS
PROMPT ==========================================

SELECT 'MENU_ITEMS - CATEGORY' AS RELATIONSHIP,
       COUNT(*) AS ORPHAN_ROWS
FROM MENU_ITEMS M
WHERE NOT EXISTS (
    SELECT 1
    FROM PRODUCT_CATEGORIES C
    WHERE C.CATEGORY_ID = M.CATEGORY_ID
)
UNION ALL
SELECT 'SALES - OUTLET',
       COUNT(*)
FROM SALES S
WHERE NOT EXISTS (
    SELECT 1
    FROM OUTLETS O
    WHERE O.OUTLET_ID = S.OUTLET_ID
)
UNION ALL
SELECT 'SALE_ITEMS - SALES',
       COUNT(*)
FROM SALE_ITEMS SI
WHERE NOT EXISTS (
    SELECT 1
    FROM SALES S
    WHERE S.SALE_ID = SI.SALE_ID
)
UNION ALL
SELECT 'SALE_ITEMS - MENU_ITEMS',
       COUNT(*)
FROM SALE_ITEMS SI
WHERE NOT EXISTS (
    SELECT 1
    FROM MENU_ITEMS M
    WHERE M.MENU_ITEM_ID = SI.MENU_ITEM_ID
)
UNION ALL
SELECT 'RECIPES - MENU_ITEMS',
       COUNT(*)
FROM RECIPES R
WHERE NOT EXISTS (
    SELECT 1
    FROM MENU_ITEMS M
    WHERE M.MENU_ITEM_ID = R.MENU_ITEM_ID
)
UNION ALL
SELECT 'RECIPES - INVENTORY_ITEMS',
       COUNT(*)
FROM RECIPES R
WHERE NOT EXISTS (
    SELECT 1
    FROM INVENTORY_ITEMS I
    WHERE I.INVENTORY_ITEM_ID = R.INVENTORY_ITEM_ID
)
UNION ALL
SELECT 'STOCK_MOVEMENTS - INVENTORY',
       COUNT(*)
FROM STOCK_MOVEMENTS SM
WHERE NOT EXISTS (
    SELECT 1
    FROM INVENTORY_ITEMS I
    WHERE I.INVENTORY_ITEM_ID = SM.INVENTORY_ITEM_ID
)
UNION ALL
SELECT 'SUPPLIER_ITEMS - SUPPLIERS',
       COUNT(*)
FROM SUPPLIER_ITEMS SI
WHERE NOT EXISTS (
    SELECT 1
    FROM SUPPLIERS S
    WHERE S.SUPPLIER_ID = SI.SUPPLIER_ID
)
UNION ALL
SELECT 'SUPPLIER_ITEMS - INVENTORY',
       COUNT(*)
FROM SUPPLIER_ITEMS SI
WHERE NOT EXISTS (
    SELECT 1
    FROM INVENTORY_ITEMS I
    WHERE I.INVENTORY_ITEM_ID = SI.INVENTORY_ITEM_ID
)
UNION ALL
SELECT 'PURCHASE_ORDERS - SUPPLIERS',
       COUNT(*)
FROM PURCHASE_ORDERS PO
WHERE PO.SUPPLIER_ID IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM SUPPLIERS S
      WHERE S.SUPPLIER_ID = PO.SUPPLIER_ID
  )
UNION ALL
SELECT 'PURCHASE_ORDER_LINES - ORDERS',
       COUNT(*)
FROM PURCHASE_ORDER_LINES POL
WHERE NOT EXISTS (
    SELECT 1
    FROM PURCHASE_ORDERS PO
    WHERE PO.PURCHASE_ORDER_ID = POL.PURCHASE_ORDER_ID
)
UNION ALL
SELECT 'PURCHASE_ORDER_LINES - INVENTORY',
       COUNT(*)
FROM PURCHASE_ORDER_LINES POL
WHERE NOT EXISTS (
    SELECT 1
    FROM INVENTORY_ITEMS I
    WHERE I.INVENTORY_ITEM_ID = POL.INVENTORY_ITEM_ID
)
UNION ALL
SELECT 'WASTE_RECORDS - INVENTORY',
       COUNT(*)
FROM WASTE_RECORDS W
WHERE NOT EXISTS (
    SELECT 1
    FROM INVENTORY_ITEMS I
    WHERE I.INVENTORY_ITEM_ID = W.INVENTORY_ITEM_ID
);

-- =================================================
-- 5. VALIDATE SALES TOTAL CONSISTENCY
-- =================================================

PROMPT ==========================================
PROMPT 5. SALES TOTAL VALIDATION
PROMPT EXPECTED: ZERO INVALID TOTALS
PROMPT ==========================================

SELECT COUNT(*) AS INVALID_SALES_TOTALS
FROM SALES
WHERE ABS(
    TOTAL_AMOUNT - (NET_SALES_AMOUNT + TAX_AMOUNT)
) > 0.01;

-- =================================================
-- 6. VALIDATE SALES BY OUTLET
-- =================================================

PROMPT ==========================================
PROMPT 6. SALES SUMMARY BY OUTLET
PROMPT ==========================================

SELECT
    O.OUTLET_CODE,
    COUNT(S.SALE_ID) AS TOTAL_TRANSACTIONS,
    SUM(S.TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM OUTLETS O
JOIN SALES S
    ON S.OUTLET_ID = O.OUTLET_ID
GROUP BY O.OUTLET_CODE
ORDER BY O.OUTLET_CODE;

-- =================================================
-- 7. VALIDATE SALES BY PAYMENT METHOD
-- =================================================

PROMPT ==========================================
PROMPT 7. SALES SUMMARY BY PAYMENT METHOD
PROMPT ==========================================

SELECT
    PAYMENT_METHOD,
    COUNT(*) AS TOTAL_TRANSACTIONS,
    SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM SALES
GROUP BY PAYMENT_METHOD
ORDER BY PAYMENT_METHOD;

-- =================================================
-- 8. VALIDATE PRODUCT CATEGORY DISTRIBUTION
-- =================================================

PROMPT ==========================================
PROMPT 8. MENU ITEMS BY CATEGORY
PROMPT ==========================================

SELECT
    C.CATEGORY_NAME,
    COUNT(M.MENU_ITEM_ID) AS TOTAL_MENU_ITEMS
FROM PRODUCT_CATEGORIES C
LEFT JOIN MENU_ITEMS M
    ON M.CATEGORY_ID = C.CATEGORY_ID
GROUP BY C.CATEGORY_NAME
ORDER BY C.CATEGORY_NAME;

-- =================================================
-- 9. VALIDATE SALES DETAIL VIEW
-- =================================================

PROMPT ==========================================
PROMPT 9. SALES DETAIL VIEW
PROMPT ==========================================

SELECT COUNT(*) AS SALES_DETAIL_VIEW_ROWS
FROM VW_SALES_DETAIL;

-- Note: This view may return zero rows because the
-- source dataset does not provide reliable individual
-- sale-item records for loading into SALE_ITEMS.

-- =================================================
-- 10. VALIDATE SALES SUMMARY VIEW
-- =================================================

PROMPT ==========================================
PROMPT 10. SALES SUMMARY VIEW
PROMPT ==========================================

SELECT *
FROM VW_SALES_SUMMARY
ORDER BY OUTLET_CODE, PAYMENT_METHOD;

-- =================================================
-- 11. VALIDATE READ-ONLY OUTLET VIEW
-- =================================================

PROMPT ==========================================
PROMPT 11. READ-ONLY OUTLET VIEW
PROMPT ==========================================

SELECT *
FROM VW_ACTIVE_OUTLETS
ORDER BY OUTLET_CODE;

PROMPT ==========================================
PROMPT PHASE IV DATA VALIDATION COMPLETED
PROMPT ==========================================
