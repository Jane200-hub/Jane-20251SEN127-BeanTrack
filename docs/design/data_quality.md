# BeanTrack – Data Quality Analysis

## 1. Introduction

This document presents the data quality analysis performed on the original BeanTrack dataset.

The analysis covers two source files:

- Products.csv
- Transactions.csv

The purpose is to identify missing values, duplicate records, inconsistent values, formatting problems, and other issues that may affect the database design.

The original CSV files were not modified during this analysis.

## 2. Dataset Overview

| Dataset | Number of Records | Number of Columns |
|---|---:|---:|
| Products.csv | 96 | 6 |
| Transactions.csv | 53,820 | 11 |

The transactions cover the period from 2 January 2025 to 30 September 2025.

The dataset contains transactions from three outlets: SHOP001, SHOP002, and SHOP003.

## 3. Missing Values Analysis

All columns in both datasets were checked for missing values.

| Dataset | Total Records | Missing Values |
|---|---:|---:|
| Products.csv | 96 | 0 |
| Transactions.csv | 53,820 | 0 |

**Finding:** No missing values were identified in either dataset.

## 4. Duplicate Records Analysis

The datasets were checked for duplicate records and duplicate identifiers.

| Check | Result |
|---|---:|
| Duplicate product records | 0 |
| Duplicate ProductId values | 0 |
| Duplicate transaction records | 0 |
| Duplicate ReceiptNumber values | 0 |

**Finding:** No duplicate records or duplicate identifiers were identified.

## 5. Products Dataset Analysis

The Products.csv file contains 96 menu products grouped into six categories.

| Category | Number of Products |
|---|---:|
| Coffee | 34 |
| Menu Gedhe | 19 |
| Other | 15 |
| Tea | 13 |
| Snacks | 9 |
| Add on | 6 |
| **Total** | **96** |

The recorded product prices range from 0 to 30,000.

Two products have a price of zero:

- Add on Aren
- Add on Simple Syrup

These products do not appear in the transaction records. Their zero prices should be investigated before using them in sales calculations.

One spelling inconsistency was also identified in the product variants: "Ice Houesblend" appears instead of the spelling "Ice Houseblend".

The original spelling will be preserved in the raw dataset. Any correction will be handled in a separate working copy if required.

## 6. Transactions Dataset Analysis

The Transactions.csv file contains 53,820 sales records.

### 6.1 Transactions by Outlet

| Outlet | Number of Transactions |
|---|---:|
| SHOP001 | 26,250 |
| SHOP002 | 10,817 |
| SHOP003 | 16,753 |
| **Total** | **53,820** |

### 6.2 Payment Methods

| Payment Method | Number of Transactions |
|---|---:|
| BCA | 42,805 |
| Cash | 10,913 |
| GoFood | 102 |
| **Total** | **53,820** |

### 6.3 Loyalty Card Usage

| Loyalty Card Value | Number of Transactions |
|---|---:|
| 0 – Not used | 52,087 |
| 1 – Used | 1,733 |
| **Total** | **53,820** |

No unexpected loyalty card values were identified.

## 7. Transaction Consistency Checks

The following checks were performed:

| Check | Result |
|---|---|
| Invalid transaction dates | 0 |
| Invalid transaction times | 0 |
| Negative net sales values | 0 |
| Negative tax values | 0 |
| Negative total amounts | 0 |
| Transactions with invalid item counts | 0 |
| Transactions with missing item descriptions | 0 |
| Records where NetSales + Tax differs from TotalAmount by more than 0.02 | 0 |

The transaction amounts were consistent with the relationship:

**NetSales + Tax = TotalAmount**

The Items field was also checked against TotalItem. All 53,820 transaction records had matching item counts when the comma-separated item descriptions were separated into individual items.

This produced a total of 61,973 item entries.

## 8. Product and Transaction Matching

The product descriptions recorded in Transactions.csv were compared with the product names and variants in Products.csv.

The analysis identified:

- 94 distinct product descriptions appearing in transactions.
- All 94 descriptions matched products in the product catalogue.
- Two catalogue products did not appear in the transaction records.

This indicates that the transaction product descriptions can be matched to the menu catalogue without identifying unmatched descriptions.

## 9. Issues Identified

| Issue | Observation | Proposed Action |
|---|---|---|
| Zero-price products | Two products have a price of zero | Investigate their intended use before sales calculations |
| Product spelling | "Ice Houesblend" contains a spelling inconsistency | Preserve the original value and correct only in a separate working copy if necessary |
| Unused catalogue products | Two products do not appear in transactions | Retain them in the catalogue and investigate their status |
| Zero-value transactions | 1,733 transactions have a total amount of zero; all have loyalty card value 1 | Investigate the loyalty transaction rules before treating these as ordinary paid sales |

## 10. Data Quality Conclusion

The analysis found that both source files are complete, with no missing values or duplicate records.

The transaction dates, times, item counts, and sales amount calculations were consistent in the checks performed. Product descriptions in the transactions were also successfully matched to the product catalogue.

However, zero-price products, unused catalogue entries, one product spelling inconsistency, and zero-value loyalty transactions require further investigation.

The original dataset will remain unchanged. Any required corrections or transformations will be performed on separate working copies during the data preparation and implementation stages.

These findings will guide the normalization process and the design of the BeanTrack database tables.
