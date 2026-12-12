# BeanTrack – Smart Cafe Operations and Inventory Management System

## Data Dictionary and Database Design

**Student Name:** Kacyeye Igihozo Jane  
**Student ID:** 20251SEN127  
**Group:** B  
**Project Name:** BeanTrack – Smart Cafe Operations and Inventory Management System  
**Database:** B_20251SEN127_JANE_BEAN_DB  
**Database Platform:** Oracle Database 21c

---

# 1. Introduction

This document describes the database structure of the BeanTrack Smart Cafe Operations and Inventory Management System.

BeanTrack is designed to manage cafe operations, including menu products, product categories, ingredients, recipes, sales, suppliers, purchase orders, inventory movements and waste records.

The database contains 13 main relational tables. Each table stores information about a specific part of the cafe operations. Relationships between tables are maintained using primary keys and foreign keys.

The database was designed to reduce data duplication, maintain data integrity and support accurate reporting and inventory management.

# 2. Database Tables and Their Justifications

The database contains the following 13 main tables.

| No. | Table | Purpose and justification |
|---|---|---|
| 1 | PRODUCT_CATEGORIES | Stores menu product categories. Separating categories avoids repeating category information for every menu item. |
| 2 | MENU_ITEMS | Stores menu product details, including names, variants, prices and descriptions. |
| 3 | INVENTORY_ITEMS | Stores ingredients and other stock items, including available quantities, units and reorder levels. |
| 4 | RECIPES | Connects menu items to the ingredients they require. It resolves the many-to-many relationship between menu items and inventory items. |
| 5 | SALES | Stores the main information about each sale, including outlet, date, receipt number, amounts and payment method. |
| 6 | SALE_ITEMS | Stores the individual menu items associated with each sale. It resolves the many-to-many relationship between sales and menu items. |
| 7 | STOCK_MOVEMENTS | Records changes in inventory quantities and provides a history of stock movements. |
| 8 | SUPPLIERS | Stores supplier information, including names and contact details. |
| 9 | SUPPLIER_ITEMS | Connects suppliers to the inventory items they provide and stores supplier prices and delivery lead times. |
| 10 | PURCHASE_ORDERS | Stores the main information about orders placed with suppliers, including order dates, delivery dates and total costs. |
| 11 | PURCHASE_ORDER_LINES | Stores the individual inventory items and quantities included in purchase orders. |
| 12 | WASTE_RECORDS | Records wasted inventory items, quantities, dates and reasons for waste. |
| 13 | OUTLETS | Stores information identifying the different cafe outlets. |

# 3. Normalization

The BeanTrack database is designed to follow Third Normal Form (3NF).

## 3.1 First Normal Form (1NF)

The database follows First Normal Form because:

- Each table has a primary key.
- Each column stores a single value.
- Repeating groups and multiple values in one column are avoided in the permanent relational tables.
- Each record can be uniquely identified.

## 3.2 Second Normal Form (2NF)

The database follows Second Normal Form because:

- All tables satisfy First Normal Form.
- Non-key attributes depend on the whole primary key.
- Junction tables use composite primary keys where necessary.
- Attributes in RECIPES depend on the combination of MENU_ITEM_ID and INVENTORY_ITEM_ID.
- Attributes in SUPPLIER_ITEMS depend on the combination of SUPPLIER_ID and INVENTORY_ITEM_ID.

## 3.3 Third Normal Form (3NF)

The database follows Third Normal Form because:

- All tables satisfy Second Normal Form.
- Non-key attributes depend on the key, the whole key and nothing but the key.
- Product category information is stored separately in PRODUCT_CATEGORIES.
- Supplier information is stored separately in SUPPLIERS.
- Outlet information is stored separately in OUTLETS.
- Purchase order details are separated from individual purchase order lines.
- Sales information is separated from individual sale items.

The PURCHASE_ORDERS table contains SUPPLIER_NAME_AT_ORDER. This column preserves the supplier name recorded when a purchase order was created. It provides a historical reference if the supplier record is later deleted. The supplier's current master information remains in SUPPLIERS.

## 3.4 Many-to-Many Relationships

The following many-to-many relationships are resolved using junction tables:

1. MENU_ITEMS and INVENTORY_ITEMS are connected through RECIPES.
2. SALES and MENU_ITEMS are connected through SALE_ITEMS.
3. SUPPLIERS and INVENTORY_ITEMS are connected through SUPPLIER_ITEMS.

This approach avoids storing multiple related values in one column and maintains proper relational structure.

# 4. Complete Column Data Dictionary

The following definitions were verified against the actual Oracle database using USER_TAB_COLUMNS.

## 4.1 PRODUCT_CATEGORIES

**Purpose:** Stores the different categories used to classify menu products.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| CATEGORY_ID | NUMBER(10,0) | NOT NULL | Primary Key | Unique identifier for each category. |
| CATEGORY_NAME | VARCHAR2(100) | NOT NULL | UNIQUE | Name of the product category. |
| DESCRIPTION | VARCHAR2(500) | NULL | None | Optional description of the category. |

## 4.2 MENU_ITEMS

**Purpose:** Stores the cafe's menu products and their selling information.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| MENU_ITEM_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each menu item. |
| CATEGORY_ID | NUMBER(10,0) | NOT NULL | Foreign Key | References PRODUCT_CATEGORIES. |
| SOURCE_PRODUCT_ID | NUMBER(10,0) | NULL | None | Identifies the corresponding product in the source dataset. |
| ITEM_NAME | VARCHAR2(150) | NOT NULL | None | Name of the menu item. |
| VARIANT | VARCHAR2(100) | NULL | None | Optional product variant. |
| SELLING_PRICE | NUMBER(12,2) | NOT NULL | CHECK | Selling price of the menu item. |
| DESCRIPTION | VARCHAR2(500) | NULL | None | Optional description of the product. |
| STATUS | VARCHAR2(20) | NOT NULL | DEFAULT 'ACTIVE' | Current status of the menu item. |

## 4.3 INVENTORY_ITEMS

**Purpose:** Stores ingredients and other inventory items used in cafe operations.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| INVENTORY_ITEM_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each inventory item. |
| ITEM_NAME | VARCHAR2(150) | NOT NULL | None | Name of the ingredient or stock item. |
| UNIT_OF_MEASURE | VARCHAR2(30) | NOT NULL | None | Measurement unit used for the inventory item. |
| QUANTITY_ON_HAND | NUMBER(12,3) | NOT NULL | DEFAULT 0; CHECK | Current available stock quantity. |
| REORDER_LEVEL | NUMBER(12,3) | NOT NULL | DEFAULT 0; CHECK | Minimum quantity used to identify when more stock is needed. |
| STATUS | VARCHAR2(20) | NOT NULL | DEFAULT 'ACTIVE' | Current inventory item status. |

## 4.4 RECIPES

**Purpose:** Stores the ingredients and quantities required to prepare each menu item.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| MENU_ITEM_ID | NUMBER(10,0) | NOT NULL | Composite Primary Key; Foreign Key | References MENU_ITEMS. |
| INVENTORY_ITEM_ID | NUMBER(10,0) | NOT NULL | Composite Primary Key; Foreign Key | References INVENTORY_ITEMS. |
| QUANTITY_REQUIRED | NUMBER(12,3) | NOT NULL | CHECK | Quantity of the ingredient required for the menu item. |
| UNIT_OF_MEASURE | VARCHAR2(30) | NOT NULL | None | Measurement unit for the ingredient quantity. |

**Primary Key:** (MENU_ITEM_ID, INVENTORY_ITEM_ID)

## 4.5 SALES

**Purpose:** Stores the main details of each cafe sale.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| SALE_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each sale. |
| OUTLET_ID | NUMBER(10,0) | NOT NULL | Foreign Key | Identifies the outlet where the sale occurred. |
| SOURCE_RECEIPT_NUMBER | VARCHAR2(50) | NULL | Part of composite UNIQUE constraint | Receipt number from the source transaction dataset. |
| SALE_DATE | DATE | NOT NULL | None | Date of the sale. |
| NET_SALES_AMOUNT | NUMBER(12,2) | NOT NULL | CHECK | Sales amount before tax. |
| TAX_AMOUNT | NUMBER(12,2) | NOT NULL | DEFAULT 0; CHECK | Tax charged on the sale. |
| TOTAL_AMOUNT | NUMBER(12,2) | NOT NULL | CHECK | Total sale amount including tax. |
| PAYMENT_METHOD | VARCHAR2(30) | NOT NULL | None | Payment method used for the transaction. |
| LOYALTY_CARD_USED | CHAR(1) | NOT NULL | DEFAULT 'N'; CHECK | Indicates whether a loyalty card was used. |
| STATUS | VARCHAR2(20) | NOT NULL | DEFAULT 'COMPLETED' | Current status of the sale. |

**Unique Key:** (OUTLET_ID, SOURCE_RECEIPT_NUMBER)

## 4.6 SALE_ITEMS

**Purpose:** Stores the individual menu products included in each sale.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| SALE_ITEM_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each sale detail. |
| SALE_ID | NUMBER(10,0) | NOT NULL | Foreign Key | Identifies the sale containing the item. |
| MENU_ITEM_ID | NUMBER(10,0) | NOT NULL | Foreign Key | Identifies the menu item sold. |
| QUANTITY | NUMBER(10,2) | NOT NULL | CHECK | Quantity of the menu item sold. |
| UNIT_PRICE | NUMBER(12,2) | NOT NULL | CHECK | Price per unit of the menu item. |
| LINE_TOTAL | NUMBER(12,2) | NOT NULL | CHECK | Total amount for the sale item line. |

## 4.7 STOCK_MOVEMENTS

**Purpose:** Records increases and decreases in inventory quantities.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| MOVEMENT_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each stock movement. |
| INVENTORY_ITEM_ID | NUMBER(10,0) | NOT NULL | Foreign Key | Identifies the inventory item affected. |
| MOVEMENT_TYPE | VARCHAR2(30) | NOT NULL | None | Type of stock movement. |
| QUANTITY_CHANGED | NUMBER(12,3) | NOT NULL | CHECK | Quantity added to or removed from stock. |
| MOVEMENT_DATE | DATE | NOT NULL | DEFAULT SYSDATE | Date and time of the stock movement. |
| REFERENCE_DESCRIPTION | VARCHAR2(300) | NULL | None | Optional explanation or reference for the movement. |

## 4.8 SUPPLIERS

**Purpose:** Stores supplier identification and contact information.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| SUPPLIER_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each supplier. |
| SUPPLIER_NAME | VARCHAR2(150) | NOT NULL | None | Name of the supplier. |
| CONTACT_PERSON | VARCHAR2(150) | NULL | None | Supplier's contact person. |
| PHONE_NUMBER | VARCHAR2(30) | NULL | None | Supplier telephone number. |
| EMAIL | VARCHAR2(150) | NULL | UNIQUE | Supplier email address. |
| ADDRESS | VARCHAR2(300) | NULL | None | Supplier physical address. |
| STATUS | VARCHAR2(20) | NOT NULL | DEFAULT 'ACTIVE' | Current supplier status. |

## 4.9 SUPPLIER_ITEMS

**Purpose:** Records the inventory items provided by each supplier.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| SUPPLIER_ID | NUMBER(10,0) | NOT NULL | Composite Primary Key; Foreign Key | Identifies the supplier. |
| INVENTORY_ITEM_ID | NUMBER(10,0) | NOT NULL | Composite Primary Key; Foreign Key | Identifies the inventory item supplied. |
| SUPPLIER_PRICE | NUMBER(12,2) | NOT NULL | CHECK | Price offered by the supplier for the item. |
| LEAD_TIME_DAYS | NUMBER(5,0) | NULL | CHECK | Expected delivery lead time in days. |

**Primary Key:** (SUPPLIER_ID, INVENTORY_ITEM_ID)

## 4.10 PURCHASE_ORDERS

**Purpose:** Stores the main details of orders placed with suppliers.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| PURCHASE_ORDER_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each purchase order. |
| SUPPLIER_ID | NUMBER(10,0) | NULL | Foreign Key; ON DELETE SET NULL | References the supplier associated with the order. |
| SUPPLIER_NAME_AT_ORDER | VARCHAR2(150) | NOT NULL | None | Preserves the supplier name recorded when the order was placed. |
| ORDER_DATE | DATE | NOT NULL | None | Date the purchase order was created. |
| EXPECTED_DELIVERY_DATE | DATE | NULL | None | Expected delivery date. |
| ACTUAL_DELIVERY_DATE | DATE | NULL | None | Actual delivery date. |
| STATUS | VARCHAR2(30) | NOT NULL | DEFAULT 'PENDING' | Current purchase order status. |
| TOTAL_COST | NUMBER(12,2) | NOT NULL | DEFAULT 0; CHECK | Total cost of the purchase order. |

## 4.11 PURCHASE_ORDER_LINES

**Purpose:** Stores individual items included in each purchase order.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| PURCHASE_ORDER_LINE_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each purchase order line. |
| PURCHASE_ORDER_ID | NUMBER(10,0) | NOT NULL | Foreign Key | Identifies the purchase order containing the line. |
| INVENTORY_ITEM_ID | NUMBER(10,0) | NOT NULL | Foreign Key | Identifies the inventory item being ordered. |
| QUANTITY_ORDERED | NUMBER(12,3) | NOT NULL | CHECK | Quantity requested from the supplier. |
| QUANTITY_RECEIVED | NUMBER(12,3) | NOT NULL | DEFAULT 0; CHECK | Quantity received from the supplier. |
| UNIT_COST | NUMBER(12,2) | NOT NULL | CHECK | Cost per unit of the ordered item. |
| LINE_TOTAL | NUMBER(12,2) | NOT NULL | CHECK | Total cost of the purchase order line. |

## 4.12 WASTE_RECORDS

**Purpose:** Records inventory waste and supports monitoring of losses.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| WASTE_ID | NUMBER(10,0) | NOT NULL | Primary Key; generated sequence default | Unique identifier for each waste record. |
| INVENTORY_ITEM_ID | NUMBER(10,0) | NOT NULL | Foreign Key | Identifies the inventory item wasted. |
| QUANTITY_WASTED | NUMBER(12,3) | NOT NULL | CHECK | Quantity of inventory wasted. |
| WASTE_DATE | DATE | NOT NULL | DEFAULT SYSDATE | Date and time the waste was recorded. |
| REASON | VARCHAR2(100) | NOT NULL | None | Reason for the recorded waste. |
| NOTES | VARCHAR2(500) | NULL | None | Additional information about the waste record. |

## 4.13 OUTLETS

**Purpose:** Stores the identification details of cafe outlets.

| Column | Data Type | Nullability | Constraint / Default | Description |
|---|---|---|---|---|
| OUTLET_ID | NUMBER(10,0) | NOT NULL | Primary Key | Unique identifier for each outlet. |
| OUTLET_CODE | VARCHAR2(30) | NOT NULL | UNIQUE | Unique code identifying the outlet. |
| OUTLET_NAME | VARCHAR2(150) | NOT NULL | None | Name of the cafe outlet. |

# 5. Primary Key Design

Primary keys uniquely identify records in each table.

The main entity tables use individual primary keys:

- PRODUCT_CATEGORIES: CATEGORY_ID
- MENU_ITEMS: MENU_ITEM_ID
- INVENTORY_ITEMS: INVENTORY_ITEM_ID
- SALES: SALE_ID
- SALE_ITEMS: SALE_ITEM_ID
- STOCK_MOVEMENTS: MOVEMENT_ID
- SUPPLIERS: SUPPLIER_ID
- PURCHASE_ORDERS: PURCHASE_ORDER_ID
- PURCHASE_ORDER_LINES: PURCHASE_ORDER_LINE_ID
- WASTE_RECORDS: WASTE_ID
- OUTLETS: OUTLET_ID

The following junction tables use composite primary keys:

- RECIPES: (MENU_ITEM_ID, INVENTORY_ITEM_ID)
- SUPPLIER_ITEMS: (SUPPLIER_ID, INVENTORY_ITEM_ID)

# 6. Foreign-Key Referential Action Decision Table

Foreign-key referential actions determine what happens to child records when a referenced parent record is deleted.

BeanTrack uses ON DELETE CASCADE, ON DELETE SET NULL and NO ACTION according to the relationship and the need to preserve historical records.

| Foreign Key | Parent Table | Delete Rule | Justification |
|---|---|---|---|
| MENU_ITEMS.FK_MENU_CATEGORY | PRODUCT_CATEGORIES | NO ACTION | Prevents deleting a category while menu items still refer to it. |
| PURCHASE_ORDERS.FK_PO_SUPPLIER | SUPPLIERS | ON DELETE SET NULL | Keeps purchase-order history when a supplier is deleted. SUPPLIER_NAME_AT_ORDER preserves the supplier name. |
| PURCHASE_ORDER_LINES.FK_POL_INVENTORY | INVENTORY_ITEMS | NO ACTION | Protects purchase-order lines from losing their inventory item reference. |
| PURCHASE_ORDER_LINES.FK_POL_PO | PURCHASE_ORDERS | NO ACTION | Prevents deleting a purchase order while its order lines exist. |
| RECIPES.FK_RECIPES_INVENTORY | INVENTORY_ITEMS | ON DELETE CASCADE | Removes dependent recipe links when an inventory item is deleted. |
| RECIPES.FK_RECIPES_MENU | MENU_ITEMS | ON DELETE CASCADE | Removes dependent recipe links when a menu item is deleted. |
| SALES.FK_SALES_OUTLET | OUTLETS | NO ACTION | Protects sales history from losing its outlet reference. |
| SALE_ITEMS.FK_SALEITEM_MENU | MENU_ITEMS | NO ACTION | Protects recorded sale details from losing their menu item reference. |
| SALE_ITEMS.FK_SALEITEM_SALE | SALES | NO ACTION | Prevents deleting a sale while its sale-item records exist. |
| STOCK_MOVEMENTS.FK_STOCK_INVENTORY | INVENTORY_ITEMS | NO ACTION | Preserves stock movement history. |
| SUPPLIER_ITEMS.FK_SUPITEM_INVENTORY | INVENTORY_ITEMS | ON DELETE CASCADE | Removes dependent supplier-item links when an inventory item is deleted. |
| SUPPLIER_ITEMS.FK_SUPITEM_SUPPLIER | SUPPLIERS | ON DELETE CASCADE | Removes dependent supplier-item links when a supplier is deleted. |
| WASTE_RECORDS.FK_WASTE_INVENTORY | INVENTORY_ITEMS | NO ACTION | Preserves waste records and their inventory references. |

## 6.1 Summary of Referential Actions

| Referential Action | Number of Foreign Keys |
|---|---:|
| ON DELETE CASCADE | 4 |
| ON DELETE SET NULL | 1 |
| NO ACTION | 8 |
| **Total** | **13** |

### Explanation of the Decisions

**ON DELETE CASCADE**

This action is used for dependent relationship records that should not remain after their parent record is deleted. It is applied to RECIPES and SUPPLIER_ITEMS.

**ON DELETE SET NULL**

This action is used for the supplier relationship in PURCHASE_ORDERS. If a supplier is deleted, the purchase order remains, but its SUPPLIER_ID becomes NULL. The supplier name recorded at the time of the order remains available.

**NO ACTION**

This action prevents the deletion of a parent record while dependent records still reference it. It is used where preserving historical sales, purchase, stock and waste records is important.

Oracle does not support ON UPDATE CASCADE. Primary-key changes therefore require appropriate handling of the related records rather than an automatic cascading update.

# 7. Constraint Design

BeanTrack uses named database constraints to protect data integrity.

## 7.1 Primary Key Constraints

Primary key constraints ensure that each record has a unique identifier and that primary-key values cannot be NULL.

## 7.2 Foreign Key Constraints

Foreign key constraints maintain relationships between parent and child tables. They prevent child records from referencing parent records that do not exist.

## 7.3 UNIQUE Constraints

Unique constraints prevent duplicate values where uniqueness is required.

The database uses unique constraints for:

- PRODUCT_CATEGORIES.CATEGORY_NAME
- OUTLETS.OUTLET_CODE
- SUPPLIERS.EMAIL
- SALES (OUTLET_ID, SOURCE_RECEIPT_NUMBER)

## 7.4 CHECK Constraints

CHECK constraints prevent invalid values from being stored.

BeanTrack uses CHECK constraints for business rules including:

- Inventory quantities must not be negative.
- Reorder levels must not be negative.
- Menu selling prices must not be negative.
- Sale monetary values must satisfy the sale total consistency rule.
- Loyalty-card values must be Y or N.
- Recipe quantities must satisfy their non-negative rule.
- Sale quantities and prices must satisfy their defined validation rules.
- Purchase quantities and monetary values must satisfy their defined validation rules.
- Waste quantities must satisfy their non-negative rule.

## 7.5 DEFAULT Values

DEFAULT values provide automatic initial values when an INSERT statement does not supply a value for a column.

Examples include:

- Inventory quantity defaults to 0.
- Reorder level defaults to 0.
- Inventory item status defaults to ACTIVE.
- Supplier status defaults to ACTIVE.
- Purchase order status defaults to PENDING.
- Purchase order total cost defaults to 0.
- Sale tax defaults to 0.
- Loyalty-card status defaults to N.
- Sale status defaults to COMPLETED.
- Stock movement date defaults to SYSDATE.
- Waste date defaults to SYSDATE.

A DEFAULT value does not replace a NOT NULL or CHECK constraint.

# 8. Index Design

Indexes are used to improve the retrieval of records from frequently searched and joined columns.

BeanTrack uses indexes on foreign-key columns and other frequently searched columns.

The following indexes were created in the BEAN_IDX tablespace:

| Index | Table / Column | Purpose |
|---|---|---|
| IDX_MENU_CATEGORY | MENU_ITEMS(CATEGORY_ID) | Supports searches and joins by product category. |
| IDX_RECIPE_INVENTORY | RECIPES(INVENTORY_ITEM_ID) | Supports ingredient-related recipe searches. |
| IDX_SUPITEM_INVENTORY | SUPPLIER_ITEMS(INVENTORY_ITEM_ID) | Supports searches for suppliers of an inventory item. |
| IDX_SALEITEM_SALE | SALE_ITEMS(SALE_ID) | Supports retrieving items belonging to a sale. |
| IDX_SALEITEM_MENU | SALE_ITEMS(MENU_ITEM_ID) | Supports searches for sales containing a menu item. |
| IDX_STOCK_INV_DATE | STOCK_MOVEMENTS(INVENTORY_ITEM_ID, MOVEMENT_DATE) | Supports inventory movement searches by item and date. |
| IDX_PO_SUPPLIER | PURCHASE_ORDERS(SUPPLIER_ID) | Supports searches for orders associated with a supplier. |
| IDX_POL_PO | PURCHASE_ORDER_LINES(PURCHASE_ORDER_ID) | Supports retrieving order lines for a purchase order. |
| IDX_POL_INVENTORY | PURCHASE_ORDER_LINES(INVENTORY_ITEM_ID) | Supports searches for purchase orders containing an inventory item. |
| IDX_WASTE_INV_DATE | WASTE_RECORDS(INVENTORY_ITEM_ID, WASTE_DATE) | Supports waste searches by inventory item and date. |
| IDX_SALES_DATE | SALES(SALE_DATE) | Supports date-based sales reports. |
| IDX_MENU_ITEM_NAME | MENU_ITEMS(ITEM_NAME) | Supports menu item name searches. |
| IDX_SALES_DATE_PAYMENT | SALES(SALE_DATE, PAYMENT_METHOD) | Supports sales searches and reports filtered by date and payment method. |
| IDX_SUPPLIER_EMAIL_UPPER | SUPPLIERS(UPPER(EMAIL)) | Supports case-insensitive supplier email searches. |

The indexes support the database's reporting and retrieval operations. Their effectiveness can be assessed using Oracle execution plans after data has been loaded.

# 9. Views

BeanTrack contains three views for reporting and controlled data access.

| View | Purpose |
|---|---|
| VW_SALES_DETAIL | Joins sales, outlets, sale items and menu items to provide detailed sales information. |
| VW_SALES_SUMMARY | Groups sales by outlet and payment method and calculates transaction counts and sales totals. |
| VW_ACTIVE_OUTLETS | Provides a read-only listing of outlet identifiers, codes and names. |

VW_ACTIVE_OUTLETS is protected using WITH READ ONLY. It lists the outlets in the OUTLETS table; the view does not independently filter outlet status.

# 10. Data Loading and Cleaning

BeanTrack uses a staging and cleaning process before inserting data into the permanent database tables.

## 10.1 Source Dataset

The project uses the following public dataset:

Engel, M. M., Gaol, F. L., Kurniawan, A., & Budiharto, W. (2026). *Anonymous Transactional Dataset (Version 2)* [Data set]. Mendeley Data. https://doi.org/10.17632/kcgf45y24m.2

The dataset is licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).

The source contains:

- 96 product records.
- 53,820 transaction records.
- Product names, categories, variants, prices and descriptions.
- Transaction dates, times, outlets, amounts, receipt numbers and payment methods.

## 10.2 Staging Tables

The raw CSV files were first imported into:

- STG_PRODUCTS
- STG_TRANSACTIONS

The staging tables use text columns to receive the original CSV values before cleaning and conversion.

## 10.3 Cleaning Tables

The cleaned data was prepared in:

- CLN_PRODUCTS
- CLN_TRANSACTIONS

The cleaning process included:

- Checking missing required values.
- Checking duplicate product identifiers and receipt numbers.
- Checking numeric values.
- Validating transaction dates.
- Checking negative amounts.
- Checking transaction total consistency.
- Converting source values into appropriate Oracle data types.
- Converting loyalty values from 0 and 1 to N and Y.

## 10.4 Permanent Data Loading

The cleaned data was loaded into the permanent tables in parent-first order.

The final verified counts were:

| Table | Records |
|---|---:|
| PRODUCT_CATEGORIES | 6 |
| OUTLETS | 3 |
| MENU_ITEMS | 96 |
| SALES | 53,820 |

The product dataset contains 96 authentic products. The original product count was retained rather than artificially increasing it.

The transaction source contains 53,820 records, all of which were successfully loaded into SALES.

The source transaction file does not provide reliable individual sale-line quantities and prices for every item in the required relational format. Therefore, individual SALE_ITEMS records were not fabricated from the source data.

The supplier, purchasing, recipe, stock movement and waste tables are part of the database design for cafe operations. Their records require appropriate operational or clearly labelled test data before those workflows can be demonstrated.

# 11. Database Validation

The database was tested to confirm that the loaded data and relationships were valid.

The validation activities included:

1. Comparing staging, cleaning and permanent table row counts.
2. Checking foreign-key relationships for orphan records.
3. Checking constraint status and validation status.
4. Testing invalid inserts and updates.
5. Testing ON DELETE CASCADE.
6. Testing ON DELETE SET NULL.
7. Testing NO ACTION.
8. Testing joins between related tables.
9. Testing GROUP BY reports.
10. Testing subqueries.
11. Querying the three database views.

## 11.1 Row Count Validation

| Dataset / Table | Expected / Verified Records |
|---|---:|
| STG_PRODUCTS | 96 |
| CLN_PRODUCTS | 96 |
| MENU_ITEMS | 96 |
| STG_TRANSACTIONS | 53,820 |
| CLN_TRANSACTIONS | 53,820 |
| SALES | 53,820 |

The row counts confirm that all source product and transaction records passed through staging and cleaning without a reduction in the number of records loaded into the corresponding permanent tables.

## 11.2 Referential Integrity Validation

All 13 foreign-key relationships were checked for orphan records.

The validation returned zero orphan records for every foreign-key relationship.

## 11.3 Constraint Validation

The permanent tables contained:

| Constraint Type | Count |
|---|---:|
| CHECK | 86 |
| PRIMARY KEY | 13 |
| FOREIGN KEY | 13 |
| UNIQUE | 4 |
| **Total** | **116** |

All 116 permanent table constraints were ENABLED and VALIDATED.

## 11.4 Query Validation

JOIN, GROUP BY and subquery tests were executed successfully.

The outlet sales join returned:

| Outlet | Transactions | Total Revenue |
|---|---:|---:|
| SHOP001 | 26,250 | 644,108,000 |
| SHOP002 | 10,817 | 261,664,000 |
| SHOP003 | 16,753 | 409,504,000 |
| **Total** | **53,820** | **1,315,276,000** |

The payment method summary returned:

| Payment Method | Transactions | Total Revenue |
|---|---:|---:|
| BCA | 42,805 | 1,081,473,000 |
| Cash | 10,913 | 231,061,000 |
| GoFood | 102 | 2,742,000 |
| **Total** | **53,820** | **1,315,276,000** |

The category join returned all six source product categories and their corresponding product counts.

Subquery tests successfully identified menu items priced above the average menu price and outlets with revenue above the average outlet revenue.

# 12. Conclusion

The BeanTrack database provides a structured relational design for managing cafe products, sales, inventory, suppliers, purchasing and waste.

The 13 main tables are organized to reduce duplication and support Third Normal Form. Primary keys, foreign keys, unique constraints and check constraints protect data integrity.

The database also includes indexes to support searching and reporting, three views for data access and reporting, and a staging and cleaning process for loading external data.

The completed validation tests confirmed that the 53,820 source transactions and 96 source products were loaded successfully into their corresponding permanent tables. All 116 permanent table constraints were enabled and validated, and the foreign-key checks returned no orphan records.

The database provides a foundation for the further development of BeanTrack's inventory management, purchasing, recipe and cafe operations functionality.
