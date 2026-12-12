/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Course: INSY 8311 - Database Development with PL/SQL
Phase: IV - Task 7
Database: B_20251SEN127_JANE_BEAN_DB
Script: 05_create_staging_tables.sql
Purpose: Create staging tables for raw product and transaction CSV data.
*/

SET ECHO ON;
SET FEEDBACK ON;

PROMPT ==========================================
PROMPT CREATING PRODUCTS STAGING TABLE
PROMPT ==========================================

CREATE TABLE STG_PRODUCTS (
    PRODUCT_ID   VARCHAR2(50),
    PRODUCT_NAME VARCHAR2(200),
    VARIANT      VARCHAR2(100),
    CATEGORY     VARCHAR2(100),
    PRICE        VARCHAR2(50),
    DESCRIPTION  VARCHAR2(1000)
) TABLESPACE BEAN_DATA;

PROMPT ==========================================
PROMPT CREATING TRANSACTIONS STAGING TABLE
PROMPT ==========================================

CREATE TABLE STG_TRANSACTIONS (
    OUTLET             VARCHAR2(50),
    TRANSACTION_DATE   VARCHAR2(50),
    TRANSACTION_TIME   VARCHAR2(50),
    NET_SALES          VARCHAR2(50),
    TAX                VARCHAR2(50),
    TOTAL_AMOUNT       VARCHAR2(50),
    RECEIPT_NUMBER     VARCHAR2(100),
    ITEMS              VARCHAR2(2000),
    TOTAL_ITEM         VARCHAR2(50),
    PAYMENT_METHOD     VARCHAR2(50),
    USE_LOYALTY_CARD   VARCHAR2(50)
) TABLESPACE BEAN_DATA;

PROMPT ==========================================
PROMPT VERIFYING STAGING TABLES
PROMPT ==========================================

DESC STG_PRODUCTS;
DESC STG_TRANSACTIONS;

SELECT 'STG_PRODUCTS' AS TABLE_NAME, COUNT(*) AS TOTAL_ROWS
FROM STG_PRODUCTS
UNION ALL
SELECT 'STG_TRANSACTIONS', COUNT(*)
FROM STG_TRANSACTIONS;

PROMPT ==========================================
PROMPT STAGING TABLES CREATED SUCCESSFULLY
PROMPT ==========================================
