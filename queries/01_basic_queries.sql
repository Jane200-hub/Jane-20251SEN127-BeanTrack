/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
File: 01_basic_queries.sql
Purpose: Demonstrate basic SELECT, filtering and sorting.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET PAGESIZE 100;
SET LINESIZE 150;

PROMPT ==========================================
PROMPT BASIC SELECT QUERIES
PROMPT ==========================================

-- 1. Display all product categories.
SELECT *
FROM PRODUCT_CATEGORIES;

-- 2. Display all menu items.
SELECT *
FROM MENU_ITEMS;

-- 3. Display menu items with their selling prices.
SELECT ITEM_NAME, VARIANT, SELLING_PRICE
FROM MENU_ITEMS
ORDER BY ITEM_NAME;

-- 4. Display menu items with prices greater than 10000.
SELECT ITEM_NAME, SELLING_PRICE
FROM MENU_ITEMS
WHERE SELLING_PRICE > 10000
ORDER BY SELLING_PRICE DESC;

-- 5. Display all outlets.
SELECT OUTLET_ID, OUTLET_CODE, OUTLET_NAME
FROM OUTLETS
ORDER BY OUTLET_CODE;

-- 6. Display completed sales transactions.
SELECT SALE_ID, SALE_DATE, TOTAL_AMOUNT, PAYMENT_METHOD
FROM SALES
WHERE STATUS = 'COMPLETED'
ORDER BY SALE_DATE DESC;

PROMPT BASIC SELECT QUERIES COMPLETED
