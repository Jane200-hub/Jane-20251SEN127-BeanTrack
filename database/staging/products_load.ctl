-- Student Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Purpose: Load raw product CSV data into STG_PRODUCTS.

LOAD DATA
CHARACTERSET AL32UTF8
INFILE 'data/raw/Products.csv'
APPEND
INTO TABLE STG_PRODUCTS
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
    PRODUCT_ID,
    PRODUCT_NAME,
    VARIANT,
    CATEGORY,
    PRICE,
    DESCRIPTION
)
