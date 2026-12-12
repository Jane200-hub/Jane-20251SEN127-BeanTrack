/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
File: 04_subqueries.sql
Purpose: Demonstrate SQL subqueries.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET PAGESIZE 100;
SET LINESIZE 180;

PROMPT ==========================================
PROMPT SUBQUERY DEMONSTRATIONS
PROMPT ==========================================

-- 1. Find menu items priced above the average menu price.
SELECT
    ITEM_NAME,
    SELLING_PRICE
FROM MENU_ITEMS
WHERE SELLING_PRICE >
    (SELECT AVG(SELLING_PRICE) FROM MENU_ITEMS)
ORDER BY SELLING_PRICE DESC;

-- 2. Find sales above the average transaction amount.
SELECT
    SALE_ID,
    SALE_DATE,
    TOTAL_AMOUNT
FROM SALES
WHERE TOTAL_AMOUNT >
    (SELECT AVG(TOTAL_AMOUNT) FROM SALES)
ORDER BY TOTAL_AMOUNT DESC;

-- 3. Find outlets that have recorded sales.
SELECT
    OUTLET_ID,
    OUTLET_NAME
FROM OUTLETS
WHERE OUTLET_ID IN
    (SELECT OUTLET_ID FROM SALES);

-- 4. Find inventory items below their reorder level.
SELECT
    INVENTORY_ITEM_ID,
    ITEM_NAME,
    QUANTITY_ON_HAND,
    REORDER_LEVEL
FROM INVENTORY_ITEMS
WHERE QUANTITY_ON_HAND < REORDER_LEVEL;

-- 5. Find suppliers who have purchase orders.
SELECT
    SUPPLIER_ID,
    SUPPLIER_NAME
FROM SUPPLIERS S
WHERE EXISTS (
    SELECT 1
    FROM PURCHASE_ORDERS P
    WHERE P.SUPPLIER_ID = S.SUPPLIER_ID
);

-- 6. Find menu items belonging to the category
-- containing the largest number of menu items.
SELECT
    ITEM_NAME,
    CATEGORY_ID
FROM MENU_ITEMS
WHERE CATEGORY_ID = (
    SELECT CATEGORY_ID
    FROM (
        SELECT CATEGORY_ID, COUNT(*) AS ITEM_COUNT
        FROM MENU_ITEMS
        GROUP BY CATEGORY_ID
        ORDER BY ITEM_COUNT DESC, CATEGORY_ID
    )
    WHERE ROWNUM = 1
);

PROMPT SUBQUERY QUERIES COMPLETED
