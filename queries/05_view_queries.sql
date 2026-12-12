/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
File: 05_view_queries.sql
Purpose: Demonstrate the use of database views.
*/

SET ECHO ON;
SET FEEDBACK ON;
SET PAGESIZE 100;
SET LINESIZE 180;

PROMPT ==========================================
PROMPT DATABASE VIEW QUERIES
PROMPT ==========================================

-- 1. Display sales details using VW_SALES_DETAIL.
SELECT *
FROM VW_SALES_DETAIL
ORDER BY SALE_DATE DESC;

-- 2. Display sales summaries using VW_SALES_SUMMARY.
SELECT *
FROM VW_SALES_SUMMARY
ORDER BY OUTLET_NAME, PAYMENT_METHOD;

-- 3. Display outlets using VW_ACTIVE_OUTLETS.
SELECT *
FROM VW_ACTIVE_OUTLETS
ORDER BY OUTLET_NAME;

-- 4. Count the sales records available in the sales detail view.
SELECT COUNT(*) AS SALES_DETAIL_RECORDS
FROM VW_SALES_DETAIL;

-- 5. Display total revenue by outlet from the summary view.
SELECT
    OUTLET_NAME,
    SUM(TOTAL_REVENUE) AS OUTLET_REVENUE
FROM VW_SALES_SUMMARY
GROUP BY OUTLET_NAME
ORDER BY OUTLET_REVENUE DESC;

PROMPT VIEW QUERIES COMPLETED
