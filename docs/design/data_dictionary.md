# BeanTrack – Physical Data Dictionary

**Student:** Kacyeye Igihozo Jane  
**Student ID:** 20251SEN127  
**Group:** B  
**Project:** BeanTrack – Smart Cafe Operations and Inventory Management System  
**Phase:** IV – Part A, Task 2

---

## 1. Introduction

This document defines the physical database design for BeanTrack. It extends the Phase II logical data dictionary by specifying Oracle data types, column sizes, primary keys, foreign keys, unique constraints, check constraints, default values and deletion rules.

The database contains 13 related tables. The design supports menu management, sales, inventory tracking, recipes, suppliers, purchasing, stock movements and waste recording.

The tables will be created in the `BEAN_DATA` tablespace, with indexes stored in `BEAN_IDX`.

## 2. General design decisions

1. Surrogate numeric primary keys are used for most tables to provide stable identifiers.
2. `RECIPES` and `SUPPLIER_ITEMS` use composite primary keys because each record represents a unique relationship between two entities.
3. Monetary amounts use `NUMBER(12,2)`.
4. Inventory quantities use `NUMBER(12,3)` to support fractional measurements.
5. Dates and times use Oracle `DATE`, which stores both date and time.
6. Status columns use `VARCHAR2` with CHECK constraints to prevent invalid values.
7. Identity columns generate numeric identifiers automatically.
8. Historical sales, purchases, inventory movements and waste records are protected from accidental deletion.

## 3. Table definitions and justifications

### 3.1 PRODUCT_CATEGORIES

**Purpose:** Stores the categories used to organize menu products, such as beverages, snacks and meals.

**Normalization:** The table is in 3NF because each category attribute depends directly on `category_id`. Category information is stored separately from menu items to avoid repeating category descriptions.

**Key justification:** `category_id` is a surrogate primary key. `category_name` is unique because the same category should not be registered more than once.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| category_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier generated automatically for each category. |
| category_name | VARCHAR2(100) | No | NOT NULL, UQ | Name used to identify a category. |
| description | VARCHAR2(500) | Yes | — | Provides additional information about the category. |

### 3.2 MENU_ITEMS

**Purpose:** Stores food and beverage products offered by the cafe.

**Normalization:** Menu information is stored separately from category information. The category description is not repeated in this table. Each menu item is identified by its own primary key.

**Key justification:** `menu_item_id` is a surrogate primary key. `source_product_id` is unique to preserve the original product identifier from Products.csv. `category_id` is mandatory.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| menu_item_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each menu item. |
| category_id | NUMBER(10) | No | FK, NOT NULL | Identifies the category to which the menu item belongs. |
| source_product_id | VARCHAR2(50) | Yes | UQ | Preserves the original ProductId from Products.csv. It is nullable to allow future menu items that do not originate from the dataset. |
| item_name | VARCHAR2(150) | No | NOT NULL | Name displayed for the food or beverage product. |
| variant | VARCHAR2(100) | Yes | — | Stores a product variation from the original dataset. |
| selling_price | NUMBER(12,2) | No | NOT NULL, CK | Current selling price. Must be zero or greater. |
| description | VARCHAR2(500) | Yes | — | Additional information about the menu item. |
| status | VARCHAR2(10) | No | DEFAULT, CK | Indicates whether the item is ACTIVE or INACTIVE. Defaults to ACTIVE. |

### 3.3 INVENTORY_ITEMS

**Purpose:** Stores ingredients and other stock items used by the cafe.

**Normalization:** Each inventory item is recorded once. Supplier information is stored separately in SUPPLIERS and SUPPLIER_ITEMS. This avoids repeating supplier details for each ingredient.

**Key justification:** `inventory_item_id` is a surrogate primary key because an ingredient name is not a reliable permanent identifier.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| inventory_item_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each inventory item. |
| item_name | VARCHAR2(150) | No | NOT NULL | Name of the ingredient or stock item. |
| unit_of_measure | VARCHAR2(30) | No | NOT NULL | Measurement unit, such as GRAM, KG, LITRE or PIECE. |
| quantity_on_hand | NUMBER(12,3) | No | DEFAULT, CK | Current recorded inventory balance. Defaults to zero and cannot be negative. |
| reorder_level | NUMBER(12,3) | No | DEFAULT, CK | Minimum stock quantity that indicates when replenishment is required. Defaults to zero. |
| status | VARCHAR2(10) | No | DEFAULT, CK | Indicates whether the inventory item is ACTIVE or INACTIVE. Defaults to ACTIVE. |

### 3.4 RECIPES

**Purpose:** Defines the ingredients and quantities required to prepare each menu item.

**Normalization:** This junction table resolves the many-to-many relationship between MENU_ITEMS and INVENTORY_ITEMS. Each row represents one ingredient used in one menu item. This avoids storing repeating ingredient groups in MENU_ITEMS.

**Key justification:** The combination of `menu_item_id` and `inventory_item_id` forms a composite primary key. A surrogate key is unnecessary because the combination identifies each recipe ingredient.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| menu_item_id | NUMBER(10) | No | PK, FK | Identifies the menu item whose recipe is being defined. |
| inventory_item_id | NUMBER(10) | No | PK, FK | Identifies the ingredient used in the recipe. |
| quantity_required | NUMBER(12,3) | No | NOT NULL, CK | Quantity of the ingredient required to prepare one menu item. Must be greater than zero. |
| unit_of_measure | VARCHAR2(30) | No | NOT NULL | Measurement unit used for the recipe quantity. |

### 3.5 SALES

**Purpose:** Stores the main information about customer sales transactions.

**Normalization:** Sale header information is stored separately from individual sale items. This prevents repeating item information within a sale record. Outlet information is also stored separately in OUTLETS.

**Key justification:** `sale_id` is a surrogate primary key. A composite unique constraint on `outlet_id` and `source_receipt_number` prevents duplicate source receipts within the same outlet.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| sale_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each sale. |
| outlet_id | NUMBER(10) | No | FK, NOT NULL | Identifies the outlet where the sale occurred. |
| source_receipt_number | VARCHAR2(50) | Yes | — | Preserves the original receipt number from Transactions.csv. It may be absent for manually entered sales. |
| sale_date | DATE | No | NOT NULL | Records the date and time of the transaction. |
| net_sales_amount | NUMBER(12,2) | No | NOT NULL, CK | Sale amount before tax. Must be zero or greater. |
| tax_amount | NUMBER(12,2) | No | DEFAULT, CK | Tax charged on the sale. Defaults to zero and cannot be negative. |
| total_amount | NUMBER(12,2) | No | NOT NULL, CK | Total amount including tax. Must equal net sales plus tax. |
| payment_method | VARCHAR2(30) | No | NOT NULL, CK | Records the payment method, such as CASH, BCA, GOFOOD or OTHER. |
| loyalty_card_used | CHAR(1) | No | DEFAULT, CK | Indicates whether a loyalty card was used. Y means yes and N means no. Defaults to N. |
| status | VARCHAR2(15) | No | DEFAULT, CK | Indicates whether the sale is COMPLETED, PENDING or CANCELLED. Defaults to COMPLETED. |

### 3.6 SALE_ITEMS

**Purpose:** Stores the individual menu items included in each sale.

**Normalization:** This table resolves the one-to-many relationship between SALES and SALE_ITEMS and links sales to MENU_ITEMS. Sale details are separated from sale header information to avoid repeating groups.

**Key justification:** `sale_item_id` is a surrogate primary key. The sale and menu item foreign keys identify the related records.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| sale_item_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each sale line. |
| sale_id | NUMBER(10) | No | FK, NOT NULL | Identifies the sale containing the menu item. |
| menu_item_id | NUMBER(10) | No | FK, NOT NULL | Identifies the menu item sold. |
| quantity | NUMBER(10) | No | NOT NULL, CK | Number of units sold. Must be greater than zero. |
| unit_price | NUMBER(12,2) | No | NOT NULL, CK | Price per unit recorded at the time of the sale. Preserves historical pricing. |
| line_total | NUMBER(12,2) | No | NOT NULL, CK | Total value for this sale line. Must be zero or greater. |

### 3.7 STOCK_MOVEMENTS

**Purpose:** Records every change in inventory quantities.

**Normalization:** Stock movements are stored separately from inventory item details. Each movement represents one inventory event. This creates a transaction history instead of repeatedly overwriting stock records.

**Key justification:** `movement_id` is a surrogate primary key because each movement represents a separate event.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| movement_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each inventory movement. |
| inventory_item_id | NUMBER(10) | No | FK, NOT NULL | Identifies the inventory item affected by the movement. |
| movement_type | VARCHAR2(20) | No | NOT NULL, CK | Describes the movement, such as PURCHASE, SALE, WASTE or ADJUSTMENT. |
| quantity_changed | NUMBER(12,3) | No | NOT NULL, CK | Signed quantity change. Positive values increase stock and negative values decrease stock. |
| movement_date | DATE | No | DEFAULT, NOT NULL | Date and time when the inventory movement occurred. Defaults to SYSDATE. |
| reference_description | VARCHAR2(500) | Yes | — | Describes the transaction or reason associated with the movement. |

### 3.8 SUPPLIERS

**Purpose:** Stores information about suppliers who provide ingredients and other stock items.

**Normalization:** Supplier details are stored separately from inventory items and purchase orders. This avoids repeating supplier contact information in other tables.

**Key justification:** `supplier_id` is a surrogate primary key. Supplier names are not used as primary keys because names may change.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| supplier_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each supplier. |
| supplier_name | VARCHAR2(150) | No | NOT NULL | Registered name of the supplier. |
| contact_person | VARCHAR2(100) | Yes | — | Name of the supplier's main contact person. |
| phone_number | VARCHAR2(30) | Yes | — | Supplier telephone number. Stored as text to preserve country codes and leading zeros. |
| email | VARCHAR2(150) | Yes | UQ | Supplier email address. A unique constraint prevents duplicate non-null email addresses. |
| address | VARCHAR2(300) | Yes | — | Physical address of the supplier. |
| status | VARCHAR2(10) | No | DEFAULT, CK | Indicates whether the supplier is ACTIVE or INACTIVE. Defaults to ACTIVE. |

### 3.9 SUPPLIER_ITEMS

**Purpose:** Defines which inventory items are supplied by each supplier.

**Normalization:** This junction table resolves the many-to-many relationship between SUPPLIERS and INVENTORY_ITEMS. Supplier-specific price and delivery information belongs to the relationship rather than either parent table.

**Key justification:** The combination of `supplier_id` and `inventory_item_id` forms a composite primary key because each supplier-item combination should appear only once.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| supplier_id | NUMBER(10) | No | PK, FK | Identifies the supplier providing the inventory item. |
| inventory_item_id | NUMBER(10) | No | PK, FK | Identifies the inventory item provided by the supplier. |
| supplier_price | NUMBER(12,2) | No | NOT NULL, CK | Price charged by the supplier for the inventory item. Must be greater than zero. |
| lead_time_days | NUMBER(5) | No | DEFAULT, CK | Expected delivery time in days. Defaults to zero and cannot be negative. |

### 3.10 PURCHASE_ORDERS

**Purpose:** Stores purchase orders made by the cafe to suppliers.

**Normalization:** Purchase order header information is stored separately from individual purchase order lines. Supplier details are maintained in SUPPLIERS. The supplier name snapshot preserves historical information if the supplier record is deleted.

**Key justification:** `purchase_order_id` is a surrogate primary key. `supplier_id` is nullable to support ON DELETE SET NULL. `supplier_name_at_order` is mandatory to preserve the supplier's name at the time of ordering.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| purchase_order_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each purchase order. |
| supplier_id | NUMBER(10) | Yes | FK, ON DELETE SET NULL | Identifies the supplier receiving the order. Becomes NULL if the supplier record is deleted. |
| supplier_name_at_order | VARCHAR2(150) | No | NOT NULL | Preserves the supplier name as it was when the purchase order was created. |
| order_date | DATE | No | DEFAULT, NOT NULL | Date and time the order was placed. Defaults to SYSDATE. |
| expected_delivery_date | DATE | Yes | CK | Expected date of delivery. Cannot be earlier than the order date. |
| actual_delivery_date | DATE | Yes | CK | Date the order was actually received. Cannot be earlier than the order date. |
| status | VARCHAR2(20) | No | DEFAULT, CK | Order status: PENDING, PARTIALLY_RECEIVED, RECEIVED or CANCELLED. Defaults to PENDING. |
| total_cost | NUMBER(12,2) | No | DEFAULT, CK | Total purchase order cost. Defaults to zero and cannot be negative. |

### 3.11 PURCHASE_ORDER_LINES

**Purpose:** Stores individual inventory items included in each purchase order.

**Normalization:** This table separates order line details from the purchase order header. It also links purchase orders to inventory items, avoiding repeating item groups in PURCHASE_ORDERS.

**Key justification:** `purchase_order_line_id` is a surrogate primary key. A unique constraint on `purchase_order_id` and `inventory_item_id` prevents the same inventory item from appearing more than once in the same order.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| purchase_order_line_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each purchase order line. |
| purchase_order_id | NUMBER(10) | No | FK, NOT NULL | Identifies the purchase order containing the line. |
| inventory_item_id | NUMBER(10) | No | FK, NOT NULL | Identifies the inventory item being ordered. |
| quantity_ordered | NUMBER(12,3) | No | NOT NULL, CK | Quantity ordered from the supplier. Must be greater than zero. |
| quantity_received | NUMBER(12,3) | No | DEFAULT, CK | Quantity actually received. Defaults to zero and cannot exceed the ordered quantity. |
| unit_cost | NUMBER(12,2) | No | NOT NULL, CK | Cost per unit charged by the supplier. Must be zero or greater. |
| line_total | NUMBER(12,2) | No | NOT NULL, CK | Total cost for the purchase order line. Must be zero or greater. |

### 3.12 WASTE_RECORDS

**Purpose:** Records ingredients or stock items wasted by the cafe.

**Normalization:** Waste events are stored separately from inventory items because one inventory item can have many waste records. This prevents waste history from being overwritten.

**Key justification:** `waste_id` is a surrogate primary key because each waste event must be recorded separately.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| waste_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each waste record. |
| inventory_item_id | NUMBER(10) | No | FK, NOT NULL | Identifies the inventory item that was wasted. |
| quantity_wasted | NUMBER(12,3) | No | NOT NULL, CK | Quantity of stock wasted. Must be greater than zero. |
| waste_date | DATE | No | DEFAULT, NOT NULL | Date
