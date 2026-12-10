# BeanTrack Dataset Card

## 1. Dataset Information

**Dataset Title:** Anonymous Transactional Dataset (Version 2)

**Authors:** Engel, M. M., Gaol, F. L., Kurniawan, A., and Budiharto, W.

**Year:** 2026

**Source:** Mendeley Data

**Dataset Link:** https://data.mendeley.com/datasets/kcgf45y24m/2

**DOI:** https://doi.org/10.17632/kcgf45y24m.2

**Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0)

## 2. Dataset Files

The dataset contains two CSV files:

| File | Records | Description |
|---|---:|---|
| Products.csv | 96 | Contains product information, including product ID, name, variant, category, price and description. |
| Transactions.csv | 53,820 | Contains sales transaction information, including outlet, date, time, sales amounts, receipt number, items and payment method. |

## 3. Data Coverage

The transaction records cover the period from **2 January 2025 to 30 September 2025**.

The dataset contains transactions from three outlets:

- SHOP001
- SHOP002
- SHOP003

It also contains different payment methods, including BCA, Cash and GoFood.

## 4. Purpose of the Dataset

The dataset is used as the starting point for developing BeanTrack, a Smart Cafe Operations and Inventory Management System.

It provides information about products and sales transactions that can help demonstrate how a café database can manage menu items, sales records and operational reporting.

The project will also introduce inventory management, ingredient tracking, recipe-based consumption and stock forecasting.

## 5. Data Quality and Limitations

The initial data quality assessment identified the following observations:

- Both files contain records with no missing values.
- No duplicate rows were identified.
- No duplicate product IDs or receipt numbers were identified.
- Two products have a selling price of zero.
- One product contains a spelling inconsistency in its variant.
- Two products in the product catalogue do not appear in the transaction records.
- Some transactions contain multiple products in one Items field.
- The transaction dataset does not directly provide individual ingredient consumption or historical item-level prices.

These limitations will be considered during database design and implementation.

## 6. Data Preparation

The original CSV files will be preserved in the `data/raw/` directory without modification.

Any future cleaning, transformation or preparation will be documented separately so that the original dataset remains available for reference.

## 7. Licence and Attribution

This dataset is distributed under the Creative Commons Attribution 4.0 International licence (CC BY 4.0).

Attribution:

Engel, M. M., Gaol, F. L., Kurniawan, A., & Budiharto, W. (2026). *Anonymous Transactional Dataset (Version 2)* [Data set]. Mendeley Data. https://doi.org/10.17632/kcgf45y24m.2
