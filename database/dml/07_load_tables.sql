
-- ============================================================
-- Student Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory
-- Phase IV - Task 9: Load Permanent Tables
-- ============================================================

SET SERVEROUTPUT ON;

PROMPT ==========================================
PROMPT BEANTRACK PERMANENT DATA LOADING
PROMPT ==========================================

-- Confirm the current PDB
SHOW CON_NAME;

-- 1. Load product categories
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

-- 2. Load outlets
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

-- 3. Load menu items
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

-- 4. Load sales transactions
-- SALE_ID is generated automatically by Oracle.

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

-- 5. Display loading results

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

PROMPT ==========================================
PROMPT TASK 9 LOADING COMPLETED
PROMPT ==========================================

COMMIT;
