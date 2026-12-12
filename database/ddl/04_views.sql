/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Course: INSY 8311 - Database Development with PL/SQL
Phase: IV - Task 6
Database: B_20251SEN127_JANE_BEAN_DB
Script: 04_views.sql
Purpose: Create, explain and test three database views.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET LINESIZE 200;
SET PAGESIZE 100;

PROMPT ==========================================
PROMPT PHASE IV - TASK 6: CREATING VIEWS
PROMPT ==========================================

-- VIEW 1: SALES DETAIL REPORT
-- Purpose: Combines information from four tables
-- to provide a readable sales report.

CREATE OR REPLACE VIEW VW_SALES_DETAIL AS
SELECT
    s.SALE_ID,
    s.SALE_DATE,
    o.OUTLET_NAME,
    s.PAYMENT_METHOD,
    m.ITEM_NAME,
    si.QUANTITY,
    si.UNIT_PRICE,
    si.LINE_TOTAL,
    s.TOTAL_AMOUNT
FROM SALES s
JOIN OUTLETS o
    ON s.OUTLET_ID = o.OUTLET_ID
JOIN SALE_ITEMS si
    ON s.SALE_ID = si.SALE_ID
JOIN MENU_ITEMS m
    ON si.MENU_ITEM_ID = m.MENU_ITEM_ID;


-- VIEW 2: SALES SUMMARY
-- Purpose: Summarizes transactions and revenue
-- by outlet and payment method using GROUP BY.

CREATE OR REPLACE VIEW VW_SALES_SUMMARY AS
SELECT
    o.OUTLET_ID,
    o.OUTLET_NAME,
    s.PAYMENT_METHOD,
    COUNT(DISTINCT s.SALE_ID) AS TOTAL_TRANSACTIONS,
    SUM(s.NET_SALES_AMOUNT) AS TOTAL_NET_SALES,
    SUM(s.TAX_AMOUNT) AS TOTAL_TAX,
    SUM(s.TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM SALES s
JOIN OUTLETS o
    ON s.OUTLET_ID = o.OUTLET_ID
GROUP BY
    o.OUTLET_ID,
    o.OUTLET_NAME,
    s.PAYMENT_METHOD;


-- -- VIEW 3: READ-ONLY OUTLET VIEW
-- Purpose: Displays outlet information but prevents
-- INSERT, UPDATE and DELETE through this view.

CREATE OR REPLACE VIEW VW_ACTIVE_OUTLETS AS
SELECT
    OUTLET_ID,
    OUTLET_CODE,
    OUTLET_NAME
FROM OUTLETS
WITH READ ONLY;


PROMPT ==========================================
PROMPT VERIFYING CREATED VIEWS
PROMPT ==========================================

SELECT VIEW_NAME
FROM USER_VIEWS
WHERE VIEW_NAME IN (
    'VW_SALES_DETAIL',
    'VW_SALES_SUMMARY',
    'VW_ACTIVE_OUTLETS'
)
ORDER BY VIEW_NAME;


PROMPT ==========================================
PROMPT QUERY 1 - SALES DETAIL VIEW
PROMPT ==========================================

SELECT *
FROM VW_SALES_DETAIL;


PROMPT ==========================================
PROMPT QUERY 2 - SALES SUMMARY VIEW
PROMPT ==========================================

SELECT *
FROM VW_SALES_SUMMARY;


PROMPT ==========================================
PROMPT QUERY 3 - PROTECTED OUTLET VIEW
PROMPT ==========================================

SELECT *
FROM VW_ACTIVE_OUTLETS;


PROMPT ==========================================
PROMPT TASK 6 COMPLETED
PROMPT ==========================================
