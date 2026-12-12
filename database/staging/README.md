# BeanTrack – Staging Data Import

**Student Name:** Kacyeye Igihozo Jane  
**Student ID:** 20251SEN127  
**Group:** B  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Project:** BeanTrack – Smart Cafe Operations and Inventory Management System

## 1. Purpose

The staging area temporarily stores raw CSV data before it is cleaned, validated and transferred into the permanent BeanTrack database tables.

It contains two staging tables:

- `STG_PRODUCTS`
- `STG_TRANSACTIONS`

## 2. Source Data

The project uses the Anonymous Transactional Dataset published on Mendeley Data.

**Dataset reference:**

Engel, M. M., Gaol, F. L., Kurniawan, A., & Budiharto, W. (2026). *Anonymous Transactional Dataset (Version 2)* [Data set]. Mendeley Data.

https://doi.org/10.17632/kcgf45y24m.2

License: CC BY 4.0.

The dataset contains two CSV files:

| CSV file | Records imported | Purpose |
|---|---:|---|
| Products.csv | 96 | Product information |
| Transactions.csv | 53,820 | Sales transaction information |

## 3. Staging Files

| File | Description |
|---|---|
| `products_load.ctl` | Defines how product CSV records are imported into STG_PRODUCTS. |
| `transactions_load.ctl` | Defines how transaction CSV records are imported into STG_TRANSACTIONS. |

## 4. Staging Table Structure

### STG_PRODUCTS

Stores the original product information:

- PRODUCT_ID
- PRODUCT_NAME
- VARIANT
- CATEGORY
- PRICE
- DESCRIPTION

### STG_TRANSACTIONS

Stores the original transaction information:

- OUTLET
- TRANSACTION_DATE
- TRANSACTION_TIME
- NET_SALES
- TAX
- TOTAL_AMOUNT
- RECEIPT_NUMBER
- ITEMS
- TOTAL_ITEM
- PAYMENT_METHOD
- USE_LOYALTY_CARD

The staging columns use character data types to preserve the raw CSV values before validation and conversion.

## 5. Data Import Process

Oracle SQL*Loader was used to import the CSV files into the staging tables.

The import commands used were:

**Products:**

```cmd
sqlldr userid=JANE_ADMIN@"(DESCRIPTION=(ADDRESS=(PROTOCOL=TCP)(HOST=localhost)(PORT=1521))(CONNECT_DATA=(SERVICE_NAME=b_20251sen127_jane_bean_db)))" control=database/staging/products_load.ctl log=database/staging/products_load.log
```

**Transactions:**

```cmd
sqlldr userid=JANE_ADMIN@"(DESCRIPTION=(ADDRESS=(PROTOCOL=TCP)(HOST=localhost)(PORT=1521))(CONNECT_DATA=(SERVICE_NAME=b_20251sen127_jane_bean_db)))" control=database/staging/transactions_load.ctl log=database/staging/transactions_load.log
```

The database password is supplied securely when prompted and is not stored in this documentation.

## 6. Import Results

The staging import was completed successfully.

| Staging table | Imported records |
|---|---:|
| STG_PRODUCTS | 96 |
| STG_TRANSACTIONS | 53,820 |
| **Total** | **53,916** |

## 7. Next Processing Steps

After import, the data goes through the following stages:

1. Raw data is stored in the staging tables.
2. Data quality checks are performed.
3. Validated records are transferred into cleaned tables.
4. Cleaned records are loaded into the permanent BeanTrack tables.

The cleaning and loading scripts are maintained in the `database/dml/` directory.

## 8. Important Note

The staging tables preserve the source dataset before cleaning. They are separate from the permanent operational tables used by BeanTrack.

The imported records represent the source dataset and should not be confused with additional operational records created for testing.
