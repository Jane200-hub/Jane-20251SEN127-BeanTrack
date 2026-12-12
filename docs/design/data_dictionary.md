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
| waste_date | DATE | No | DEFAULT, NOT NULL | Date and time the waste occurred. Defaults to SYSDATE. |
| reason | VARCHAR2(100) | No | NOT NULL | Reason for the waste, such as expired, damaged or spoiled. |
| notes | VARCHAR2(500) | Yes | — | Additional information about the waste event. |

### 3.13 OUTLETS

**Purpose:** Stores information about the cafe outlets represented in the transaction dataset.

**Normalization:** Outlet information is stored separately from SALES. This prevents outlet names and codes from being repeated in every sales record.

**Key justification:** `outlet_id` is a surrogate primary key. `outlet_code` is unique because each outlet must have its own source identifier.

| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| outlet_id | NUMBER(10) | No | PK, IDENTITY | Unique identifier for each outlet. |
| outlet_code | VARCHAR2(30) | No | NOT NULL, UQ | Original outlet identifier, such as SHOP001. |
| outlet_name | VARCHAR2(150) | No | NOT NULL | Name or description of the outlet. |

---

## 4. Normalization summary

BeanTrack uses Third Normal Form (3NF) to reduce data duplication and maintain data consistency.

| Normal form | Application in BeanTrack |
|---|---|
| First Normal Form (1NF) | Each column contains a single value. Repeating groups such as multiple ingredients in one recipe are stored as separate records. |
| Second Normal Form (2NF) | Non-key attributes in junction tables depend on the complete composite key. For example, recipe quantities depend on both the menu item and inventory item. |
| Third Normal Form (3NF) | Non-key attributes depend on the primary key and not on other non-key attributes. Supplier details, outlet details, categories and menu information are stored in separate tables. |

The following tables are especially important in achieving normalization:

- RECIPES resolves the many-to-many relationship between menu items and ingredients.
- SALE_ITEMS separates sale details from the sales header.
- SUPPLIER_ITEMS resolves the many-to-many relationship between suppliers and inventory items.
- PURCHASE_ORDER_LINES separates purchase order details from the order header.
- OUTLETS stores outlet information separately from sales.
- PRODUCT_CATEGORIES stores category information separately from menu items.

---

## 5. Foreign-key decision table – Referential actions

Oracle supports `ON DELETE CASCADE`, `ON DELETE SET NULL` and the default `NO ACTION` behaviour. Oracle does not support `ON UPDATE CASCADE`.

| Rule | Oracle support | What happens to child rows | When and why to apply it |
|---|---|---|---|
| ON DELETE CASCADE | Supported | Child rows referencing the deleted parent are automatically deleted. | Used when child records have no independent meaning without the parent. |
| ON DELETE SET NULL | Supported; FK column must be nullable | The child foreign-key value becomes NULL, but the child record remains. | Used when the child record should be retained even after the parent is removed. |
| NO ACTION | Supported as Oracle default | Parent deletion is rejected if matching child records exist. | Used to protect important historical or transactional records. |
| ON UPDATE CASCADE | Not supported | Oracle does not automatically update child foreign keys when a parent key changes. | Stable surrogate keys and controlled transactions are used instead. |

### 5.1 BeanTrack foreign-key decisions

| Foreign key name | Child table | Parent table | Rule chosen | Why this rule |
|---|---|---|---|---|
| fk_menu_items_category | MENU_ITEMS | PRODUCT_CATEGORIES | NO ACTION | A category cannot be deleted while menu items still reference it. |
| fk_recipes_menu_item | RECIPES | MENU_ITEMS | ON DELETE CASCADE | Recipe ingredients should not remain when their menu item is deleted. |
| fk_recipes_inventory_item | RECIPES | INVENTORY_ITEMS | ON DELETE CASCADE | Recipe associations should disappear when the inventory item is deleted. |
| fk_sales_outlet | SALES | OUTLETS | NO ACTION | Outlet records must be protected when sales history exists. |
| fk_sale_items_sale | SALE_ITEMS | SALES | NO ACTION | Sales records should not be deleted while their sale details exist. |
| fk_sale_items_menu_item | SALE_ITEMS | MENU_ITEMS | NO ACTION | Menu items referenced in sales history must be protected. |
| fk_stock_movements_inventory | STOCK_MOVEMENTS | INVENTORY_ITEMS | NO ACTION | Inventory movement history must be preserved. |
| fk_supplier_items_supplier | SUPPLIER_ITEMS | SUPPLIERS | ON DELETE CASCADE | Supplier-item associations have no independent meaning after supplier deletion. |
| fk_supplier_items_inventory | SUPPLIER_ITEMS | INVENTORY_ITEMS | ON DELETE CASCADE | Supplier-item associations should disappear when the inventory item is deleted. |
| fk_purchase_orders_supplier | PURCHASE_ORDERS | SUPPLIERS | ON DELETE SET NULL | Purchase orders remain available even if the supplier profile is deleted. |
| fk_purchase_lines_order | PURCHASE_ORDER_LINES | PURCHASE_ORDERS | NO ACTION | Purchase order lines must be protected while the order exists. |
| fk_purchase_lines_inventory | PURCHASE_ORDER_LINES | INVENTORY_ITEMS | NO ACTION | Inventory items referenced in purchase history must be protected. |
| fk_waste_inventory | WASTE_RECORDS | INVENTORY_ITEMS | NO ACTION | Waste history must be preserved. |

### 5.2 Handling primary-key updates in Oracle

Oracle does not support ON UPDATE CASCADE. BeanTrack therefore uses generated numeric primary keys that are not normally changed after creation.

If a primary key must be replaced, a controlled transaction will be used. A new parent record will be created, child foreign keys will be updated to reference the new record, and the old parent record will be removed only after the relationships have been verified. This protects referential integrity.

---

## 6. Additional integrity rules

The following rules will be implemented through named Oracle constraints where possible.

1. Selling prices, tax amounts, total amounts and purchase costs cannot be negative.
2. Recipe quantities and waste quantities must be greater than zero.
3. Sale quantities and purchase quantities must be greater than zero.
4. Received purchase quantities cannot exceed ordered quantities.
5. Inventory balances and reorder levels cannot be negative.
6. Menu items, suppliers and inventory items must have valid status values.
7. Sales must use permitted payment methods and sale statuses.
8. Purchase orders must use permitted order statuses.
9. A sale's total amount must equal its net sales amount plus tax.
10. Expected and actual delivery dates cannot be earlier than the purchase order date.
11. A completed sale triggers ingredient consumption using the quantities recorded in RECIPES.
12. Pending and cancelled sales must not reduce inventory.
13. Received purchases increase inventory quantities.
14. Waste records reduce available inventory.
15. Every inventory change must be recorded in STOCK_MOVEMENTS.
16. Inventory balance changes and movement records must be processed together in a database transaction.

Some rules involve values across multiple rows or tables. These cannot be safely enforced using ordinary row-level CHECK constraints. They will be implemented and tested through PL/SQL procedures or triggers where appropriate.

---

## 7. Important implementation notes

### 7.1 Historical prices

The unit price stored in SALE_ITEMS represents the price at the time of the sale. It must not automatically change when the current menu price changes.

### 7.2 Purchase order totals

The purchase order total should agree with the sum of its purchase order lines. This will be maintained through controlled database operations.

### 7.3 Inventory balance

`quantity_on_hand` stores the current inventory balance. STOCK_MOVEMENTS provides the history of changes. Database procedures or triggers will ensure both remain consistent.

### 7.4 Source dataset preservation

The original Products.csv and Transactions.csv files must remain unchanged. Cleaning and transformation will be performed using separate working copies and staging tables.

### 7.5 Data loading

Parent tables will be populated before their child tables to satisfy foreign-key constraints. The staging table will retain raw source values as text before cleaning and conversion.

---

## 1. Table Justifications and Normalization

BeanTrack uses 13 related tables to manage cafe products, sales, ingredients, suppliers, purchases, inventory movements and waste. The tables are separated according to their responsibilities to reduce data duplication and maintain data accuracy.

| Table | Purpose and justification |
|---|---|
| PRODUCT_CATEGORIES | Stores the categories used to classify menu products. Keeping categories separately avoids repeating category descriptions for every menu item. |
| MENU_ITEMS | Stores the cafe products, their category, names, variants, selling prices and status. It separates product information from sales transactions. |
| INVENTORY_ITEMS | Stores ingredients and other stock items, including their units of measurement, available quantities and reorder levels. |
| RECIPES | Connects menu items to the inventory ingredients they require. It resolves the many-to-many relationship between menu items and inventory items and stores the quantity required for each ingredient. |
| SALES | Stores the main information about each completed sale, including its outlet, receipt number, date, amounts, payment method and loyalty-card status. |
| SALE_ITEMS | Stores the individual menu items associated with a sale. It resolves the many-to-many relationship between sales and menu items. |
| STOCK_MOVEMENTS | Records changes in inventory quantities, providing a history of stock increases and decreases. |
| SUPPLIERS | Stores supplier contact and identification information separately from purchase records. |
| SUPPLIER_ITEMS | Records which suppliers provide which inventory items, including supplier prices and lead times. It resolves the many-to-many relationship between suppliers and inventory items. |
| PURCHASE_ORDERS | Stores the main information about orders placed with suppliers, including order dates, delivery dates, status and total cost. |
| PURCHASE_ORDER_LINES | Stores the individual inventory items and quantities included in each purchase order. It separates order-level information from item-level details. |
| WASTE_RECORDS | Records inventory items that are wasted, including the quantity, date and reason. This supports waste monitoring and inventory accountability. |
| OUTLETS | Stores the cafe outlet identification details separately so that sales can be associated with the correct outlet. |

### Normalization to Third Normal Form (3NF)

The BeanTrack database is designed to follow Third Normal Form (3NF).

**First Normal Form (1NF):**
- Each table has a primary key.
- Each column stores a single value.
- Repeating groups and multi-valued attributes are avoided in the permanent relational tables.

**Second Normal Form (2NF):**
- Tables are in 1NF.
- Non-key attributes depend on the whole primary key.
- The junction tables RECIPES and SUPPLIER_ITEMS use composite primary keys, and their descriptive attributes depend on the complete key.

**Third Normal Form (3NF):**
- Tables are in 2NF.
- Non-key attributes depend on the key, the whole key and nothing but the key.
- Category details are stored in PRODUCT_CATEGORIES rather than repeated in MENU_ITEMS.
- Supplier details are stored in SUPPLIERS rather than repeatedly stored in purchase records.
- Outlet details are stored in OUTLETS rather than repeated in SALES.

The PURCHASE_ORDERS table also stores SUPPLIER_NAME_AT_ORDER so that the supplier name remains available as a historical reference if the supplier record is later deleted. This is a deliberate historical snapshot, not a replacement for the supplier master record.

### Primary Key Design

Each main table uses a primary key to uniquely identify its records. Numeric generated identifiers are used for the main entities. The junction tables RECIPES and SUPPLIER_ITEMS use composite primary keys because each record represents a unique combination of two related entities.

### Many-to-Many Relationships

The following many-to-many relationships are resolved using junction tables:

- MENU_ITEMS and INVENTORY_ITEMS are connected through RECIPES.
- SALES and MENU_ITEMS are connected through SALE_ITEMS.
- SUPPLIERS and INVENTORY_ITEMS are connected through SUPPLIER_ITEMS.

This design avoids storing multiple values in one column and supports relational integrity.

## 2. Foreign-Key Referential Action Decisions

BeanTrack uses three referential actions: ON DELETE CASCADE, ON DELETE SET NULL and NO ACTION. Each action is selected according to the relationship and the importance of preserving historical records.

| Foreign key | Parent table | Delete rule | Justification |
|---|---|---|---|
| MENU_ITEMS.FK_MENU_CATEGORY | PRODUCT_CATEGORIES | NO ACTION | A category cannot be deleted while menu items still refer to it. This prevents menu items from losing their category. |
| PURCHASE_ORDERS.FK_PO_SUPPLIER | SUPPLIERS | ON DELETE SET NULL | A supplier may be deleted without deleting its purchase-order history. The supplier reference becomes NULL, while SUPPLIER_NAME_AT_ORDER preserves the supplier name recorded when the order was created. |
| PURCHASE_ORDER_LINES.FK_POL_INVENTORY | INVENTORY_ITEMS | NO ACTION | An inventory item cannot be deleted while it is referenced by a purchase-order line. This protects purchasing records. |
| PURCHASE_ORDER_LINES.FK_POL_PO | PURCHASE_ORDERS | NO ACTION | A purchase order cannot be deleted while it contains order lines. This protects the order details. |
| RECIPES.FK_RECIPES_INVENTORY | INVENTORY_ITEMS | ON DELETE CASCADE | Recipe ingredient records are dependent on their inventory item. If an inventory item is deleted, its associated recipe links are also deleted. |
| RECIPES.FK_RECIPES_MENU | MENU_ITEMS | ON DELETE CASCADE | Recipe ingredient links are dependent on the menu item. Deleting a menu item also deletes its recipe links. |
| SALES.FK_SALES_OUTLET | OUTLETS | NO ACTION | An outlet cannot be deleted while sales records refer to it. This preserves sales history. |
| SALE_ITEMS.FK_SALEITEM_MENU | MENU_ITEMS | NO ACTION | A menu item cannot be deleted while it appears in recorded sale details. This protects transaction history. |
| SALE_ITEMS.FK_SALEITEM_SALE | SALES | NO ACTION | A sale cannot be deleted while its sale-item details exist. This protects transaction records. |
| STOCK_MOVEMENTS.FK_STOCK_INVENTORY | INVENTORY_ITEMS | NO ACTION | An inventory item cannot be deleted while stock movement records refer to it. This preserves stock history. |
| SUPPLIER_ITEMS.FK_SUPITEM_INVENTORY | INVENTORY_ITEMS | ON DELETE CASCADE | Supplier-item links depend on the inventory item. Deleting the inventory item removes its associated supplier links. |
| SUPPLIER_ITEMS.FK_SUPITEM_SUPPLIER | SUPPLIERS | ON DELETE CASCADE | Supplier-item links depend on the supplier. Deleting the supplier removes its associated supplier-item links. |
| WASTE_RECORDS.FK_WASTE_INVENTORY | INVENTORY_ITEMS | NO ACTION | An inventory item cannot be deleted while waste records refer to it. This preserves waste history. |

### Summary of Referential Actions

- ON DELETE CASCADE: 4 foreign keys.
- ON DELETE SET NULL: 1 foreign key.
- NO ACTION: 8 foreign keys.

The NO ACTION rule prevents deletion of a parent record when dependent records exist. ON DELETE CASCADE is used for dependent junction records that should not remain without their parent. ON DELETE SET NULL is used for purchase orders because historical orders should remain available even if their supplier record is removed.

Oracle does not support ON UPDATE CASCADE. Primary-key values are therefore not updated through cascading foreign-key actions.

## 3. Constraint Design

BeanTrack uses named constraints to protect the accuracy and consistency of the database.

### Primary Key Constraints

Primary keys uniquely identify each record and prevent duplicate or NULL key values.

### Foreign Key Constraints

Foreign keys maintain valid relationships between parent and child tables and prevent orphan records.

### UNIQUE Constraints

UNIQUE constraints prevent duplicate values in columns or combinations of columns that must remain unique. Examples include:

- PRODUCT_CATEGORIES.CATEGORY_NAME
- OUTLETS.OUTLET_CODE
- SUPPLIERS.EMAIL
- SALES (OUTLET_ID, SOURCE_RECEIPT_NUMBER)

### CHECK Constraints

CHECK constraints restrict values to valid conditions. Examples include:

- Inventory quantities cannot be negative.
- Menu selling prices cannot be negative.
- Sale amounts must satisfy the total consistency rule.
- Loyalty-card values must be either Y or N.
- Quantities and other monetary values must satisfy their defined non-negative rules.

### DEFAULT Values

DEFAULT values provide an automatic value when an INSERT statement does not supply one for a column. They help maintain consistent initial values for columns with defined defaults. A default does not replace a NOT NULL or CHECK constraint.

All permanent table constraints were checked in Oracle and found ENABLED and VALIDATED.


## 8. Conclusion

The BeanTrack physical data dictionary defines the structure and integrity rules for the Oracle database. It extends the logical design from Phase II by providing Oracle data types, column sizes, key definitions, constraints and referential actions.

The 13 tables support the main cafe operations while reducing unnecessary data duplication and preserving historical information. The document will guide the creation of the Oracle tables, constraints, indexes and views in Phase IV.
