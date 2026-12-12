-- Student Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Purpose: Load raw transaction CSV data into STG_TRANSACTIONS.

LOAD DATA
CHARACTERSET AL32UTF8
INFILE 'data/raw/Transactions.csv'
APPEND
INTO TABLE STG_TRANSACTIONS
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
    OUTLET,
    TRANSACTION_DATE,
    TRANSACTION_TIME,
    NET_SALES,
    TAX,
    TOTAL_AMOUNT,
    RECEIPT_NUMBER,
    ITEMS CHAR(2000),
    TOTAL_ITEM,
    PAYMENT_METHOD,
    USE_LOYALTY_CARD
)
