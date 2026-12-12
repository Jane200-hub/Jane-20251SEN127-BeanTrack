/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Script: 06_clean.sql
Purpose: Clean, standardize and validate imported product and transaction data.
Phase: IV - Data Cleaning and Validation
*/

SET ECHO ON;
SET FEEDBACK ON;
SET SERVEROUTPUT ON;
SET PAGESIZE 100;
SET LINESIZE 180;

PROMPT ==========================================
PROMPT BEANTRACK - PHASE IV TASK 8
PROMPT DATA CLEANING AND VALIDATION
PROMPT ==========================================

-- =================================================
-- 1. CREATE CLEANED PRODUCT DATA
-- =================================================

CREATE TABLE CLN_PRODUCTS
TABLESPACE BEAN_DATA
AS
SELECT
    TO_NUMBER(TRIM(PRODUCT_ID)) AS SOURCE_PRODUCT_ID,
    TRIM(PRODUCT_NAME) AS ITEM_NAME,
    NULLIF(TRIM(VARIANT), '-') AS VARIANT,
    TRIM(CATEGORY) AS CATEGORY_NAME,
    ROUND(TO_NUMBER(TRIM(PRICE)), 2) AS SELLING_PRICE,
    TRIM(DESCRIPTION) AS DESCRIPTION,
    'ACTIVE' AS STATUS
FROM STG_PRODUCTS
WHERE PRODUCT_ID IS NOT NULL
  AND PRODUCT_NAME IS NOT NULL
  AND CATEGORY IS NOT NULL
  AND PRICE IS NOT NULL
  AND VALIDATE_CONVERSION(TRIM(PRODUCT_ID) AS NUMBER) = 1
  AND VALIDATE_CONVERSION(TRIM(PRICE) AS NUMBER) = 1
