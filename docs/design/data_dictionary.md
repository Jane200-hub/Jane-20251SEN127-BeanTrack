# BeanTrack – Data Dictionary

## 1. Introduction

This document describes the logical database structure of BeanTrack, a Smart Cafe Operations and Inventory Management System.

The database is designed to manage menu products, ingredients, sales, recipes, suppliers, purchases, stock movements and waste records.

Special attention is given to coffee bean inventory tracking, automatic ingredient consumption and stock forecasting.

The database contains 12 main tables.

## 2. Database Tables

### 2.1 PRODUCT_CATEGORIES

**Purpose:** Stores categories used to organize menu products.

| Attribute | Key | Description |
|---|---|---|
| category_id | PK | Unique identifier for each category |
| category_name | | Name of the category |
| description | | Additional category information |

### 2.2 MENU_ITEMS

**Purpose:** Stores products available for sale in the cafe.

| Attribute | Key | Description |
|---|---|---|
| menu_item_id | PK | Unique menu item identifier |
| category_id | FK | References PRODUCT_CATEGORIES |
| item_name | | Name of the menu product |
| description | | Description of the product |
| selling_price | | Current selling price |
| status | | Indicates whether the product is available |

### 2.3 INVENTORY_ITEMS

**Purpose:** Stores information about ingredients used by the cafe.

**Examples:** Coffee beans, milk, sugar and chocolate powder.

| Attribute | Key | Description |
|---|---|---|
| inventory_item_id | PK | Unique ingredient identifier |
| item_name | | Name of the ingredient |
| unit_of_measure | | Measurement unit, such as grams, millilitres or pieces |
| quantity_on_hand | | Current recorded stock balance |
| reorder_level | | Minimum desired stock quantity |
| status | | Indicates whether the ingredient is active |

Coffee beans will be measured in grams to support accurate consumption calculations.

The current stock balance will be stored and updated whenever a confirmed inventory movement occurs.

### 2.4 RECIPES

**Purpose:** Defines the ingredients and quantities required to prepare each menu item.

| Attribute | Key | Description |
|---|---|---|
| menu_item_id | PK, FK | References MENU_ITEMS |
| inventory_item_id | PK, FK | References INVENTORY_ITEMS |
| quantity_required | | Quantity of the ingredient needed for one menu item |

The combination of menu_item_id and inventory_item_id forms a composite primary key.

Example:

| Menu item | Ingredient | Quantity required |
|---|---|---|
| Cappuccino | Coffee beans | 18 g |
| Cappuccino | Milk | 150 ml |
| Espresso | Coffee beans | 18 g |
| Tea | Tea leaves | 5 g |

These are illustrative recipe quantities and will be configurable.

### 2.5 SALES

**Purpose:** Stores the main information about each customer transaction.

| Attribute | Key | Description |
|---|---|---|
| sale_id | PK | Unique sale identifier |
| sale_date | | Date and time of the sale |
| total_amount | | Total value of the transaction |
| payment_method | | Payment method used |
| sale_status | | Transaction status, such as pending, completed or cancelled |

Only completed sales will trigger automatic inventory reduction.

### 2.6 SALE_ITEMS

**Purpose:** Stores individual products included in each sale.

| Attribute | Key | Description |
|---|---|---|
| sale_item_id | PK | Unique sale line identifier |
| sale_id | FK | References SALES |
| menu_item_id | FK | References MENU_ITEMS |
| quantity | | Number of products sold |
| unit_price | | Price charged per product at the time of sale |
| line_total | | Total value of the sale line |

The line total is calculated using quantity multiplied by unit price. Stored totals must be validated against their underlying values.

### 2.7 STOCK_MOVEMENTS

**Purpose:** Records all increases and decreases in ingredient inventory.

| Attribute | Key | Description |
|---|---|---|
| movement_id | PK | Unique stock movement identifier |
| inventory_item_id | FK | References INVENTORY_ITEMS |
| movement_date | | Date and time of the movement |
| movement_type | | Purchase, sale, waste or adjustment |
| direction | | Indicates IN or OUT |
| quantity | | Quantity moved |
| sale_item_id | Optional FK | References SALE_ITEMS when caused by a sale |
| purchase_order_line_id | Optional FK | References PURCHASE_ORDER_LINES when caused by a purchase |
| waste_record_id | Optional FK | References WASTE_RECORDS when caused by waste |
| reference_description | | Description of manual adjustments or other references |
| notes | | Additional movement information |

Every confirmed inventory change must have a corresponding stock movement record.

Each movement must have an appropriate source or reference. A movement must not be recorded without a valid reason.

### 2.8 SUPPLIERS

**Purpose:** Stores information about suppliers providing ingredients to the cafe.

| Attribute | Key | Description |
|---|---|---|
| supplier_id | PK | Unique supplier identifier |
| supplier_name | | Supplier name |
| phone | | Supplier contact number |
| email | | Supplier email address |
| address | | Supplier address |
| status | | Indicates whether the supplier is active |

### 2.9 SUPPLIER_ITEMS

**Purpose:** Connects suppliers to the ingredients they provide.

| Attribute | Key | Description |
|---|---|---|
| supplier_id | PK, FK | References SUPPLIERS |
| inventory_item_id | PK, FK | References INVENTORY_ITEMS |
| supplier_item_code | | Supplier's product reference |
| purchase_price | | Price offered by the supplier |

The combination of supplier_id and inventory_item_id forms a composite primary key.

This table resolves the many-to-many relationship between suppliers and inventory items.

### 2.10 PURCHASE_ORDERS

**Purpose:** Stores the main details of orders placed with suppliers.

| Attribute | Key | Description |
|---|---|---|
| purchase_order_id | PK | Unique purchase order identifier |
| supplier_id | FK | References SUPPLIERS |
| order_date | | Date the order was placed |
| expected_date | | Expected delivery date |
| received_date | | Actual delivery date |
| order_status | | Pending, partially received, received or cancelled |

The system will support partial deliveries. An order remains partially received when only some of the ordered ingredients have arrived.

### 2.11 PURCHASE_ORDER_LINES

**Purpose:** Stores the individual ingredients and quantities included in each purchase order.

| Attribute | Key | Description |
|---|---|---|
| purchase_order_line_id | PK | Unique purchase order line identifier |
| purchase_order_id | FK | References PURCHASE_ORDERS |
| inventory_item_id | FK | References INVENTORY_ITEMS |
| quantity_ordered | | Total quantity ordered |
| quantity_received | | Quantity actually received |
| unit_cost | | Cost per measurement unit |

Inventory will only increase when received quantities are confirmed.

### 2.12 WASTE_RECORDS

**Purpose:** Records ingredients lost through waste.

| Attribute | Key | Description |
|---|---|---|
| waste_record_id | PK | Unique waste record identifier |
| inventory_item_id | FK | References INVENTORY_ITEMS |
| waste_date | | Date the waste occurred |
| quantity_wasted | | Quantity of ingredient wasted |
| waste_reason | | Reason for the waste |
| notes | | Additional information |

A corresponding stock movement will be recorded when waste is confirmed.

## 3. Primary and Foreign Key Summary

| Table | Primary Key | Foreign Keys |
|---|---|---|
| PRODUCT_CATEGORIES | category_id | None |
| MENU_ITEMS | menu_item_id | category_id |
| INVENTORY_ITEMS | inventory_item_id | None |
| RECIPES | menu_item_id, inventory_item_id | menu_item_id, inventory_item_id |
| SALES | sale_id | None |
| SALE_ITEMS | sale_item_id | sale_id, menu_item_id |
| STOCK_MOVEMENTS | movement_id | inventory_item_id, sale_item_id, purchase_order_line_id, waste_record_id |
| SUPPLIERS | supplier_id | None |
| SUPPLIER_ITEMS | supplier_id, inventory_item_id | supplier_id, inventory_item_id |
| PURCHASE_ORDERS | purchase_order_id | supplier_id |
| PURCHASE_ORDER_LINES | purchase_order_line_id | purchase_order_id, inventory_item_id |
| WASTE_RECORDS | waste_record_id | inventory_item_id |

## 4. Important Database Rules

The following rules will guide the implementation of BeanTrack:

1. Inventory quantities must not become negative.
2. Inventory will be reduced only when a sale is completed.
3. Cancelled and pending sales must not reduce stock.
4. A completed sale must not reduce inventory more than once.
5. Every inventory change must have a corresponding stock movement.
6. Inventory balances and stock movements must be updated in the same database transaction.
7. Purchases will increase inventory only when ingredients are confirmed as received.
8. Partial deliveries must be recorded accurately.
9. Waste records must generate corresponding stock movements when confirmed.
10. Ingredient quantities must use consistent measurement units.
11. Recipe quantities will determine the ingredients consumed by each completed sale.
12. Stock adjustments must have a recorded reason.

## 5. Inventory Forecasting

BeanTrack will use historical ingredient consumption to estimate future stock requirements.

Two consumption averages will be calculated:

- **7-day average:** Average daily ingredient consumption over the previous seven days.
- **30-day average:** Average daily ingredient consumption over the previous thirty days.

The system will compare both averages to estimate month-end stock and identify possible shortages.

The projected closing stock will be calculated as:

Projected Stock = Current Stock + Confirmed Incoming Stock - Projected Consumption

These forecasts are estimates based on recorded consumption and expected deliveries.

## 6. Normalization and Design Notes

The database is designed around the principles of Third Normal Form (3NF).

- Product categories are separated from menu items.
- Ingredients are stored separately from recipes.
- Sales are separated from their individual sale items.
- Supplier information is separated from supplier-item relationships.
- Purchase orders are separated from purchase order lines.
- Stock movements provide a history of inventory changes.
- Waste records are stored separately from ingredient information.

The current inventory balance is deliberately stored in INVENTORY_ITEMS for operational efficiency. It must remain consistent with the stock movement history.

The sale line total and sale total are also stored values that must be validated against the quantities and prices used to calculate them.

## 7. Conclusion

The BeanTrack database structure provides a foundation for managing cafe operations and inventory. It supports sales processing, automatic ingredient consumption, supplier management, purchasing, waste tracking and inventory reporting.

The design places particular emphasis on coffee bean inventory tracking, consumption analysis and month-end stock forecasting while allowing other ingredients to be managed in the same system.
