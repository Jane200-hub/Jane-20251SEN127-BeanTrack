# BeanTrack – Data Dictionary

## 1. Introduction

This document describes the logical data dictionary for BeanTrack, a Smart Cafe Operations and Inventory Management System.

It identifies the main database tables, their attributes, primary keys, foreign keys, and relationships. The design supports sales recording, menu management, ingredient tracking, purchasing, supplier management, waste recording, and inventory forecasting.

The data dictionary represents the logical database design. Oracle-specific data types and column sizes will be defined during the physical database design phase.

## 2. Database Tables

The BeanTrack database consists of 13 tables.

### 2.1 PRODUCT_CATEGORIES

Stores the categories used to organize menu products.

| Attribute | Description | Key |
|---|---|---|
| category_id | Unique identifier for each category | PK |
| category_name | Name of the product category | |
| description | Description of the category | |

### 2.2 MENU_ITEMS

Stores the food and beverage products offered by the cafe.

| Attribute | Description | Key |
|---|---|---|
| menu_item_id | Unique identifier for each menu item | PK |
| category_id | Category to which the menu item belongs | FK |
| source_product_id | Original ProductId from Products.csv | |
| item_name | Name of the menu item | |
| variant | Product variant from Products.csv | |
| selling_price | Current selling price of the menu item | |
| description | Description of the menu item | |
| status | Indicates whether the menu item is active or inactive | |

### 2.3 INVENTORY_ITEMS

Stores information about ingredients and other stock items used by the cafe.

| Attribute | Description | Key |
|---|---|---|
| inventory_item_id | Unique identifier for each inventory item | PK |
| item_name | Name of the ingredient or stock item | |
| unit_of_measure | Unit used to measure the item, such as grams, kilograms, or litres | |
| quantity_on_hand | Current recorded stock balance | |
| reorder_level | Minimum stock level before replenishment is needed | |
| status | Indicates whether the inventory item is active or inactive | |

### 2.4 RECIPES

Defines the ingredients and quantities required to prepare each menu item.

| Attribute | Description | Key |
|---|---|---|
| menu_item_id | Menu item that uses the ingredient | PK, FK |
| inventory_item_id | Ingredient used in the recipe | PK, FK |
| quantity_required | Quantity of the ingredient required for one menu item | |
| unit_of_measure | Measurement unit for the required quantity | |

The combination of menu_item_id and inventory_item_id forms the composite primary key.

### 2.5 SALES

Stores the main information about customer sales transactions.

| Attribute | Description | Key |
|---|---|---|
| sale_id | Unique identifier for each sale | PK |
| outlet_id | Outlet where the sale occurred | FK |
| source_receipt_number | Original receipt number from Transactions.csv | |
| sale_date | Date and time when the sale occurred | |
| net_sales_amount | Sale amount before tax | |
| tax_amount | Tax charged on the sale | |
| total_amount | Total amount paid, including tax | |
| payment_method | Method used to pay for the sale | |
| loyalty_card_used | Indicates whether a loyalty card was used | |
| status | Sale status, such as completed, pending, or cancelled | |

### 2.6 SALE_ITEMS

Stores the individual menu items included in each sale.

| Attribute | Description | Key |
|---|---|---|
| sale_item_id | Unique identifier for each sale item | PK |
| sale_id | Sale to which the item belongs | FK |
| menu_item_id | Menu item sold | FK |
| quantity | Number of units sold | |
| unit_price | Price per unit recorded for the sale | |
| line_total | Total value of the sale item | |

### 2.7 STOCK_MOVEMENTS

Records changes in inventory quantities.

| Attribute | Description | Key |
|---|---|---|
| movement_id | Unique identifier for each stock movement | PK |
| inventory_item_id | Inventory item affected | FK |
| movement_type | Type of movement, such as purchase, sale, waste, or adjustment | |
| quantity_changed | Quantity added to or removed from stock | |
| movement_date | Date and time of the movement | |
| reference_description | Explanation or reference to the transaction that caused the movement | |

### 2.8 SUPPLIERS

Stores information about suppliers who provide ingredients and other stock items.

| Attribute | Description | Key |
|---|---|---|
| supplier_id | Unique identifier for each supplier | PK |
| supplier_name | Name of the supplier | |
| contact_person | Main contact person | |
| phone_number | Supplier contact number | |
| email | Supplier email address | |
| address | Supplier physical address | |
| status | Indicates whether the supplier is active or inactive | |

### 2.9 SUPPLIER_ITEMS

Defines the inventory items supplied by each supplier.

| Attribute | Description | Key |
|---|---|---|
| supplier_id | Supplier providing the inventory item | PK, FK |
| inventory_item_id | Inventory item supplied | PK, FK |
| supplier_price | Price charged by the supplier | |
| lead_time_days | Expected number of days for delivery | |

The combination of supplier_id and inventory_item_id forms the composite primary key.

### 2.10 PURCHASE_ORDERS

Stores purchase orders made by the cafe to suppliers.

| Attribute | Description | Key |
|---|---|---|
| purchase_order_id | Unique identifier for each purchase order | PK |
| supplier_id | Supplier receiving the order | FK |
| order_date | Date when the order was placed | |
| expected_delivery_date | Expected delivery date | |
| actual_delivery_date | Date the order was received | |
| status | Order status, such as pending, partially received, received, or cancelled | |
| total_cost | Total cost of the purchase order | |

### 2.11 PURCHASE_ORDER_LINES

Stores the individual inventory items included in each purchase order.

| Attribute | Description | Key |
|---|---|---|
| purchase_order_line_id | Unique identifier for each purchase order line | PK |
| purchase_order_id | Purchase order to which the line belongs | FK |
| inventory_item_id | Inventory item being ordered | FK |
| quantity_ordered | Quantity ordered | |
| quantity_received | Quantity actually received | |
| unit_cost | Cost per unit | |
| line_total | Total cost of the purchase order line | |

### 2.12 WASTE_RECORDS

Records ingredients or stock items wasted by the cafe.

| Attribute | Description | Key |
|---|---|---|
| waste_id | Unique identifier for each waste record | PK |
| inventory_item_id | Inventory item wasted | FK |
| quantity_wasted | Quantity of stock wasted | |
| waste_date | Date and time the waste occurred | |
| reason | Reason for the waste | |
| notes | Additional information about the waste | |

### 2.13 OUTLETS

Stores information about the cafe outlets represented in the dataset.

| Attribute | Description | Key |
|---|---|---|
| outlet_id | Unique identifier for each outlet | PK |
| outlet_code | Original outlet code, such as SHOP001 | Unique |
| outlet_name | Name or description of the outlet | |

## 3. Relationships Between Tables

The following relationships define how the tables are connected:

1. PRODUCT_CATEGORIES to MENU_ITEMS: One category can contain many menu items. Each menu item belongs to one category.
2. MENU_ITEMS to RECIPES: One menu item can have many recipe ingredients. Each recipe record belongs to one menu item.
3. INVENTORY_ITEMS to RECIPES: One inventory item can be used in many recipes.
4. OUTLETS to SALES: One outlet can record many sales. Each sale belongs to one outlet.
5. SALES to SALE_ITEMS: One sale can contain many sale items. Each sale item belongs to one sale.
6. MENU_ITEMS to SALE_ITEMS: One menu item can appear in many sale records.
7. INVENTORY_ITEMS to STOCK_MOVEMENTS: One inventory item can have many stock movement records.
8. SUPPLIERS to SUPPLIER_ITEMS: One supplier can supply many inventory items.
9. INVENTORY_ITEMS to SUPPLIER_ITEMS: One inventory item can be supplied by many suppliers.
10. SUPPLIERS to PURCHASE_ORDERS: One supplier can receive many purchase orders from the cafe.
11. PURCHASE_ORDERS to PURCHASE_ORDER_LINES: One purchase order can contain many order lines.
12. INVENTORY_ITEMS to PURCHASE_ORDER_LINES: One inventory item can appear in many purchase order lines.
13. INVENTORY_ITEMS to WASTE_RECORDS: One inventory item can have many waste records.

## 4. Important Database Design Rules

1. Every table must have a primary key that uniquely identifies each record.
2. Foreign keys must maintain valid relationships between related tables.
3. A completed sale triggers ingredient consumption based on the recipes defined in RECIPES.
4. Pending or cancelled sales must not reduce inventory quantities.
5. Inventory quantities increase when purchased items are received.
6. Recorded waste must reduce the available inventory quantity.
7. Every inventory change must be recorded in STOCK_MOVEMENTS.
8. The quantity_on_hand attribute stores the current inventory balance and must remain consistent with recorded stock movements.
9. Inventory forecasting will use both seven-day and thirty-day average consumption.
10. Purchase orders must distinguish between pending, partially received, received, and cancelled orders.
11. The original product identifiers and outlet codes from the source dataset must be preserved.
12. Product quantities must be determined by correctly interpreting and validating the original Items and TotalItem fields.
13. Historical item prices must not automatically be assumed from the current product catalogue without verification.
14. The original source CSV files must remain unchanged. Any cleaning or transformation must be performed on separate working copies.

## 5. Dataset Integration Notes

The database design includes an OUTLETS table to preserve the outlet information contained in the original transactions dataset.

The MENU_ITEMS table preserves the original product identifier and product variant from Products.csv. The SALES table preserves the original receipt number, outlet reference, net sales amount, tax amount, and loyalty card information.

The original dataset will remain unchanged. Any necessary data cleaning, formatting, or transformation will be performed on a separate working copy.

Product quantities in SALE_ITEMS must be determined by correctly interpreting and validating the original Items and TotalItem fields. Historical item prices must not be assumed from the current product catalogue without verification.

## 6. Future Physical Design

The logical data dictionary will guide the creation of the physical Oracle database tables. Oracle data types, column sizes, constraints, indexes, and additional implementation details will be defined during the physical database design and implementation phases.
