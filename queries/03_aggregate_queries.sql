/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
File: 03_aggregate_queries.sql
Purpose: Demonstrate aggregate functions and grouping.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET PAGESIZE 100;
SET LINESIZE 180;

PROMPT ==========================================
PROMPT AGGREGATE QUERIES
PROMPT ==========================================

-- 1. Count the total number of sales.
SELECT COUNT(*) AS TOTAL_SALES
FROM SALES;

-- 2. Calculate total revenue.
SELECT SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM SALES;

-- 3. Calculate average transaction amount.
SELECT AVG(TOTAL_AMOUNT) AS AVERAGE_SALE
FROM SALES;

-- 4. Find the highest and lowest sale amounts.
SELECT
    MAX(TOTAL_AMOUNT) AS HIGHEST_SALE,
    MIN(TOTAL_AMOUNT) AS LOWEST_SALE
FROM SALES;

-- 5. Calculate sales by payment method.
SELECT
    PAYMENT_METHOD,
    COUNT(*) AS TRANSACTION_COUNT,
    SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM SALES
GROUP BY PAYMENT_METHOD
ORDER BY TOTAL_REVENUE DESC;

-- 6. Calculate sales by outlet.
SELECT
    O.OUTLET_NAME,
    COUNT(S.SALE_ID) AS TRANSACTION_COUNT,
    SUM(S.TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM OUTLETS O
LEFT JOIN SALES S
    ON O.OUTLET_ID = S.OUTLET_ID
GROUP BY O.OUTLET_ID, O.OUTLET_NAME
ORDER BY TOTAL_REVENUE DESC;

-- 7. Count menu items in each category.
SELECT
    C.CATEGORY_NAME,
    COUNT(M.MENU_ITEM_ID) AS MENU_ITEM_COUNT
FROM PRODUCT_CATEGORIES C
LEFT JOIN MENU_ITEMS M
    ON C.CATEGORY_ID = M.CATEGORY_ID
GROUP BY C.CATEGORY_ID, C.CATEGORY_NAME
ORDER BY C.CATEGORY_NAME;

PROMPT AGGREGATE QUERIES COMPLETED
