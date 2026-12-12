/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Script: 05_create_staging_tables.sql
Purpose: Create staging tables for raw CSV data import.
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
)
TABLESPACE BEAN_DATA;

PROMPT ==========================================
PROMPT VERIFYING PRODUCTS STAGING TABLE
PROMPT ==========================================

DESC STG_PRODUCTS;

SELECT COUNT(*) AS STAGING_ROWS
FROM STG_PRODUCTS;

PROMPT PRODUCTS STAGING TABLE CREATED
PROMPT ==========================================
