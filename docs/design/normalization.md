# BeanTrack – Database Normalization

## 1. Introduction

Normalization is the process of organizing database tables to reduce unnecessary data repetition, improve data consistency, and prevent insertion, update, and deletion anomalies.

For BeanTrack, normalization is applied to the original Products.csv and Transactions.csv datasets.

The process follows three stages:

- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

The examples below use actual records from the original dataset. Internal identifiers such as S001 and M011 are proposed identifiers for the logical database design, not original values from the CSV files.

## 2. Unnormalized Form (UNF)

In the original Transactions.csv file, a transaction is stored in one row. The Items column can contain multiple products separated by commas.

This means that one transaction may contain several products in the same field.

### Example: Original Unnormalized Records

| ReceiptNumber | Outlet | Date | Items | TotalItem | TotalAmount |
|---|---|---|---|---:|---:|
| SHOP001JAN2500002 | SHOP001 | 2025-01-02 | BLACK (Houseblend) | 1 | 20000 |
| SHOP002JAN2500001 | SHOP002 | 2025-01-02 | Friendly Coffee (Hot), Shakencano | 2 | 44000 |
| SHOP002JAN2500002 | SHOP002 | 2025-01-02 | BLACK (Arabica), Americano (Hot Arabica) | 2 | 40000 |

### Problems Identified in UNF

1. The Items column can contain multiple product descriptions in one field.
2. Individual products cannot be managed independently within a transaction.
3. Searching for a particular product inside a transaction is more difficult.
4. Repeated product and transaction information can make data maintenance difficult.

Therefore, the original transaction structure needs to be reorganized.

## 3. First Normal Form (1NF)

A table satisfies First Normal Form when each field contains a single value and each record can be uniquely identified.

To achieve 1NF, the multiple products inside the Items column are separated into individual rows.

A proposed ItemSequence is introduced to identify each item within its receipt.

### Example: Transaction Data in 1NF

| ReceiptNumber | ItemSequence | Outlet | Date | ProductDescription | TotalAmount |
|---|---:|---|---|---|---:|
| SHOP001JAN2500002 | 1 | SHOP001 | 2025-01-02 | BLACK (Houseblend) | 20000 |
| SHOP002JAN2500001 | 1 | SHOP002 | 2025-01-02 | Friendly Coffee (Hot) | 44000 |
| SHOP002JAN2500001 | 2 | SHOP002 | 2025-01-02 | Shakencano | 44000 |
| SHOP002JAN2500002 | 1 | SHOP002 | 2025-01-02 | BLACK (Arabica) | 40000 |
| SHOP002JAN2500002 | 2 | SHOP002 | 2025-01-02 | Americano (Hot Arabica) | 40000 |

### Improvements in 1NF

1. Each row represents one product within a transaction.
2. Each product description is stored separately.
3. Each item can be identified using the receipt number and item sequence.
4. Transactions containing multiple products can now be analyzed at item level.

### Remaining Problems

Although the data now satisfies 1NF, receipt information is repeated for every product in the same transaction.

For example, SHOP002JAN2500001 repeats its outlet and total amount for both products.

This repetition should be removed in the next stage.

## 4. Second Normal Form (2NF)

A table satisfies Second Normal Form when it is already in 1NF and every non-key attribute depends on the whole candidate key rather than only part of a composite key.

In the 1NF example, the proposed composite key is:

**(ReceiptNumber, ItemSequence)**

The receipt-level attributes depend only on ReceiptNumber, not on the entire composite key.

Product catalogue attributes depend on the product identifier rather than the receipt and item sequence together.

To remove these partial dependencies, the data is separated into SALES, SALE_ITEMS, and MENU_ITEMS.

### 4.1 SALES Table

This table stores information about each transaction.

| SaleID | ReceiptNumber | Outlet | Date | TotalAmount |
|---|---|---|---|---:|
| S001 | SHOP001JAN2500002 | SHOP001 | 2025-01-02 | 20000 |
| S002 | SHOP002JAN2500001 | SHOP002 | 2025-01-02 | 44000 |
| S003 | SHOP002JAN2500002 | SHOP002 | 2025-01-02 | 40000 |

### 4.2 SALE_ITEMS Table

This table stores the individual products belonging to each sale.

| SaleID | ItemSequence | ProductID | Quantity |
|---|---:|---:|---:|
| S001 | 1 | 11 | 1 |
| S002 | 1 | 49 | 1 |
| S002 | 2 | 79 | 1 |
| S003 | 1 | 12 | 1 |
| S003 | 2 | 6 | 1 |

The product identifiers refer to the corresponding records in Products.csv.

The quantities shown are one per distinct product entry in these example transactions. The source dataset does not provide a separate quantity for each product description, so repeated-product quantities must be validated during data preparation.

### 4.3 MENU_ITEMS Table

Product information is separated from transaction information.

| ProductID | ProductName | Variant | Category | Price |
|---|---|---|---|---:|
| 11 | BLACK | Houseblend | Menu Gedhe | 20000 |
| 49 | Friendly Coffee | Hot | Coffee | 23000 |
| 79 | Shakencano | - | Coffee | 21000 |
| 12 | BLACK | Arabica | Menu Gedhe | 20000 |
| 6 | Americano | Hot | Coffee | 20000 |

### Improvements in 2NF

1. Transaction information is stored separately from individual sale items.
2. Product information is stored separately from sales.
3. Each sale can contain multiple sale items without repeating all receipt information.
4. Product descriptions and catalogue details no longer need to be repeated in every transaction record.

## 5. Third Normal Form (3NF)

A table satisfies Third Normal Form when it is already in 2NF and has no transitive dependencies between non-key attributes.

In the 2NF design, the category name is stored with the menu item. However, category information can be maintained independently.

Outlet information can also be separated from sales.

To achieve 3NF, the design introduces PRODUCT_CATEGORIES and OUTLETS as independent tables.

### 5.1 PRODUCT_CATEGORIES Table

| CategoryID | CategoryName |
|---|---|
| C01 | Menu Gedhe |
| C02 | Coffee |

### 5.2 MENU_ITEMS Table

| MenuItemID | SourceProductID | ItemName | Variant | CategoryID | SellingPrice |
|---|---:|---|---|---|---:|
| M011 | 11 | BLACK | Houseblend | C01 | 20000 |
| M049 | 49 | Friendly Coffee | Hot | C02 | 23000 |
| M079 | 79 | Shakencano | - | C02 | 21000 |
| M012 | 12 | BLACK | Arabica | C01 | 20000 |
| M006 | 6 | Americano | Hot | C02 | 20000 |

### 5.3 OUTLETS Table

| OutletID | OutletCode |
|---|---|
| O001 | SHOP001 |
| O002 | SHOP002 |

### 5.4 SALES Table

| SaleID | ReceiptNumber | OutletID | Date | TotalAmount |
|---|---|---|---|---:|
| S001 | SHOP001JAN2500002 | O001 | 2025-01-02 | 20000 |
| S002 | SHOP002JAN2500001 | O002 | 2025-01-02 | 44000 |
| S003 | SHOP002JAN2500002 | O002 | 2025-01-02 | 40000 |

### 5.5 SALE_ITEMS Table

| SaleID | MenuItemID | Quantity |
|---|---|---:|
| S001 | M011 | 1 |
| S002 | M049 | 1 |
| S002 | M079 | 1 |
| S003 | M012 | 1 |
| S003 | M006 | 1 |

### Improvements in 3NF

1. Product categories are stored independently in PRODUCT_CATEGORIES.
2. Menu items reference their categories through category_id.
3. Outlet information is stored independently in OUTLETS.
4. Sales reference outlets through outlet_id.
5. Product and outlet information does not need to be repeatedly stored in every transaction record.

The resulting structure reduces unnecessary duplication and improves data consistency.

## 6. Functional Dependencies

Functional dependencies describe how one attribute or group of attributes determines other attributes.

The main dependencies identified from the source data are:

### Products Dataset

- ProductId → ProductName, Variant, Category, Price, Description
- CategoryID → CategoryName

### Transactions Dataset

- ReceiptNumber → Outlet, Date, Time, NetSales, Tax, TotalAmount, PaymentMethod, UseLoyaltyCard
- (ReceiptNumber, ItemSequence) → ProductID

### BeanTrack Logical Design

- category_id → category_name
- menu_item_id → source_product_id, item_name, variant, selling_price, category_id
- outlet_id → outlet_code, outlet_name
- sale_id → receipt_number, outlet_id, sale_date, total_amount
- (sale_id, menu_item_id) → quantity, where each menu item appears at most once per sale in the normalized sale-item design.

## 7. Summary of Normalization

| Normal Form | Main Change | Result |
|---|---|---|
| UNF | Multiple products stored in one Items field | Repeating groups identified |
| 1NF | Separated products into individual rows | Atomic values achieved |
| 2NF | Separated sales, sale items, and menu items | Partial dependencies removed |
| 3NF | Separated product categories and outlets | Transitive dependencies removed |

## 8. Conclusion

The normalization process reorganizes the original sales and product data into related tables.

The final structure separates transaction details, individual sale items, menu products, product categories, and outlets.

This design provides a stronger foundation for the BeanTrack database and supports accurate sales recording, ingredient consumption, inventory tracking, and reporting.

The examples use actual source records. Proposed internal identifiers are used to demonstrate the logical relationships. Historical item-level selling prices are not inferred from the current product catalogue because the transaction dataset does not provide individual line prices.
