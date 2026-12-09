# BeanTrack – Dataset-to-Database Mapping

## 1. Introduction

This document explains how the original dataset fields will be mapped into the BeanTrack relational database.

The project uses the Anonymous Transactional Dataset Version 2, obtained from Mendeley Data.

The dataset contains product information and cafe transaction records. The information will be transformed and organized into the BeanTrack database structure.

## 2. Original Dataset Files

The dataset contains two main CSV files.

### 2.1 Products.csv

| Original field | Description |
|---|---|
| ProductId | Unique product identifier |
| ProductName | Name of the product |
| Variant | Product variation |
| Category | Product category |
| Price | Product price |
| Description | Product description |

### 2.2 Transactions.csv

| Original field | Description |
|---|---|
| Outlet | Business outlet identifier |
| Date | Transaction date |
| Time | Transaction time |
| NetSales | Sales amount before tax |
| Tax | Tax amount |
| TotalAmount | Total transaction amount |
| ReceiptNumber | Transaction receipt identifier |
| Items | Products included in the transaction |
| TotalItem | Total number of items |
| PaymentMethod | Payment method used |
| UseLoyaltyCard | Indicates whether a loyalty card was used |

## 3. Product Data Mapping

The product information will be mapped as follows:

| Source field | Target table | Target attribute |
|---|---|---|
| ProductId | MENU_ITEMS | source_product_id |
| ProductName | MENU_ITEMS | item_name |
| Variant | MENU_ITEMS | variant |
| Category | PRODUCT_CATEGORIES | category_name |
| Price | MENU_ITEMS | selling_price |
| Description | MENU_ITEMS | description |

Product categories will be stored separately to avoid unnecessary duplication.

## 4. Transaction Data Mapping

| Source field | Target table | Target attribute |
|---|---|---|
| Outlet | OUTLETS | outlet_code |
| Date | SALES | sale_date |
| Time | SALES | sale_date |
| NetSales | SALES | net_sales_amount |
| Tax | SALES | tax_amount |
| TotalAmount | SALES | total_amount |
| ReceiptNumber | SALES | source_receipt_number |
| Items | SALE_ITEMS | menu_item_id |
| TotalItem | SALE_ITEMS | quantity, after validation |
| PaymentMethod | SALES | payment_method |
| UseLoyaltyCard | SALES | loyalty_card_used |

The Date and Time fields will be combined into one transaction date-time value.

The Items field may contain several products in one transaction. It will be separated into individual sale item records and matched with the product information in Products.csv.

The TotalItem field represents the total number of items in a transaction. It will be used to validate the parsed sale item records.

## 5. Data Transformations

The following transformations will be applied:

1. Product identifiers will be preserved using source_product_id.
2. Product categories will be stored in PRODUCT_CATEGORIES.
3. Product variations will be stored in MENU_ITEMS.
4. Transaction dates and times will be combined.
5. Receipt numbers will be preserved as source transaction references.
6. Multiple products in the Items field will be separated into individual SALE_ITEMS records.
7. Payment methods and loyalty card information will be stored with the corresponding sale.
8. Original transaction amounts and tax values will be preserved.

Individual product quantities must be checked against the item list. TotalItem alone does not provide the quantity of each individual product.

## 6. Additional Operational Data

The original dataset does not provide all the information needed to operate BeanTrack.

The following information will need to be collected from authorized cafe records or created as clearly labelled test data:

- Ingredient inventory and opening stock balances.
- Ingredient quantities used in each recipe.
- Supplier information.
- Supplier-item relationships.
- Purchase orders and received quantities.
- Ingredient waste records.
- Stock movement records.

These records will not be presented as original dataset information.

## 7. Dataset Limitations

The original dataset mainly provides sales and product information.

It does not provide ingredient consumption, recipes, stock balances, suppliers, purchase orders or waste records.

Therefore, the original data can support sales analysis and product reporting, while additional operational records will be required to demonstrate automatic ingredient tracking and inventory forecasting.

## 8. Conclusion

The mapping process connects the original product and transaction data to the BeanTrack database structure.

It preserves the original information while organizing it into related tables. Additional operational data will be clearly distinguished from the original dataset.

This approach supports data integrity, normalization and future Oracle database implementation.
