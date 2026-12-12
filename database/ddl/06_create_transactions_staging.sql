
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Script: 06_create_transactions_staging.sql
Purpose: Create a staging table for raw transaction CSV data.
*/

SET ECHO ON;
SET FEEDBACK ON;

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

PROMPT TRANSACTIONS STAGING TABLE CREATED
