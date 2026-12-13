# BeanTrack: Smart Cafe Operations and Inventory Management System

## Project Information

| Item | Details |
|---|---|
| Student Name | Kacyeye Igihozo Jane |
| Student ID | 20251SEN127 |
| Group | B |
| Course | INSY 8311 – Database Development with PL/SQL |
| Project Name | BeanTrack |
| Database | Oracle Database 21c |
| Pluggable Database | `B_20251SEN127_JANE_BEAN_DB` |
| Database User | `JANE_ADMIN` |
| Main Innovation | Python Streamlit |

**GitHub Repository:** [Jane-20251SEN127-BeanTrack](https://github.com/Jane200-hub/Jane-20251SEN127-BeanTrack)

---

## 1. Project Overview

BeanTrack is a Smart Cafe Operations and Inventory Management System developed using Oracle Database 21c, PL/SQL and Python Streamlit.

The project addresses challenges associated with manually managing cafe inventory, purchases, suppliers, stock movements and waste. It provides a centralized database and an interactive application to help cafe operators manage inventory, monitor stock levels, record operational activities and make better decisions.

## 2. Problem Statement

Small cafes need to monitor ingredients, supplies, purchases and stock movements regularly. When these activities are managed manually or through separate records, it becomes difficult to identify shortages, monitor waste, track purchases and maintain accurate inventory information.

BeanTrack provides a centralized database system with PL/SQL business logic and a Streamlit interface to improve inventory monitoring and operational record management.

## 3. Project Objectives

The main objectives are to:

1. Maintain organized records of cafe products and ingredients.
2. Track available inventory quantities and stock movements.
3. Manage suppliers and purchase orders.
4. Record received purchases and update inventory.
5. Record wasted or damaged inventory.
6. Identify items that have reached their reorder levels.
7. Apply database rules and audit important inventory operations.
8. Provide operational information through an interactive dashboard.

## 4. Dataset and Data Source

The project uses the following public dataset:

**Engel, M. M., Gaol, F. L., Kurniawan, A., & Budiharto, W. (2026). Anonymous Transactional Dataset (Version 2).**

- Dataset: https://data.mendeley.com/datasets/kcgf45y24m/2
- DOI: https://doi.org/10.17632/kcgf45y24m.2
- Licence: Creative Commons Attribution 4.0 International (CC BY 4.0).

### Dataset contents

| File | Records | Description |
|---|---:|---|
| Products.csv | 96 | Product information |
| Transactions.csv | 53,820 | Anonymous transaction records |

The transaction data covers January 2 to September 30, 2025, across three outlets.

The dataset does not contain all the operational information required for a complete cafe inventory system. Supplier, inventory, recipe, purchase and waste information was therefore added as clearly identified supplemental operational demonstration data.

The original transaction dataset does not provide reliable individual item quantities and prices for every transaction. For this reason, the project does not fabricate sale-item records or claim that automatic recipe-based ingredient deduction has been implemented.

See [Dataset Card](data/dataset_card.md) for additional information about the dataset, its limitations and data quality.

## 5. Database Design and Implementation

The project uses Oracle Database 21c.

**PDB:** `B_20251SEN127_JANE_BEAN_DB`

**Database administrator:** `JANE_ADMIN`

### Tablespaces

- `BEAN_DATA`
- `BEAN_IDX`
- `BEAN_TEMP`

### Main database tables

BeanTrack contains 13 main relational tables:

| Table | Purpose |
|---|---|
| PRODUCT_CATEGORIES | Stores product categories |
| MENU_ITEMS | Stores cafe menu products |
| INVENTORY_ITEMS | Stores ingredients and stock balances |
| RECIPES | Connects menu items with required ingredients |
| SALES | Stores sales transaction information |
| SALE_ITEMS | Provides the structure for individual sale items |
| STOCK_MOVEMENTS | Records inventory movements |
| SUPPLIERS | Stores supplier information |
| SUPPLIER_ITEMS | Connects suppliers with inventory items |
| PURCHASE_ORDERS | Stores purchase orders |
| PURCHASE_ORDER_LINES | Stores items included in each purchase |
| WASTE_RECORDS | Records inventory waste |
| OUTLETS | Stores outlet information |

**Data limitation:** `SALE_ITEMS` remains empty because the source dataset does not provide reliable individual item quantities and prices needed to populate it accurately.

## 6. PL/SQL Development – Phase V

PL/SQL is responsible for implementing database operations and business logic.

### Stored procedures

- `PR_ADJUST_STOCK`
- `PR_RECORD_WASTE`
- `PR_RECEIVE_PURCHASE`
- `PR_CHECK_REORDER_ITEMS`

### Stored functions

- `FN_GET_STOCK_STATUS`
- `FN_GET_SUPPLIER_PRICE`
- `FN_GET_OUTLET_SALES`
- `FN_CHECK_STOCK_AVAILABILITY`

### Package

`PKG_BEANTRACK_OPERATIONS` groups related BeanTrack procedures and functions.

### Analytical SQL

The project demonstrates analytical functions including:

- `RANK()` for ranking sales.
- Running `SUM()` for cumulative analysis.
- `LAG()` for comparing previous records.
- `AVG() OVER` for analytical averages.

The PL/SQL source files are organized under the [`plsql/`](plsql/) directory.

## 7. Advanced Programming, Security and Auditing – Phase VI

Phase VI extends the database with business rules, auditing and security controls.

### 7.1 Auditing

The project includes:

- `INVENTORY_AUDIT_LOG` for recording inventory quantity changes.
- `BEANTRACK_AUDIT_LOG` for recording allowed and denied operations.
- `HOLIDAYS` for maintaining holiday dates.

### 7.2 Triggers and Business Rules

Database triggers are used to:

- Record inventory quantity changes.
- Prevent negative inventory quantities.
- Restrict inventory INSERT, UPDATE and DELETE operations on weekdays and configured holidays.
- Record denied attempts using an autonomous audit transaction.

A compound trigger is used to record successful operations after the statement completes and denied attempts before the database rejects the operation.

### 7.3 Security

Security demonstrations include:

- A restricted database user named `BEANTRACK_CLERK`.
- Privilege restrictions on inventory modifications.
- SQL injection protection using bind variables.
- Auditing of allowed and denied operations.

### 7.4 Performance Analysis

SQL Trace and TKPROF were used to examine selected database operations.

The trace report and performance analysis are available under [`trace/`](trace/).

The Phase VI report is available at [`docs/phase6_report.md`](docs/phase6_report.md).

## 8. Innovation – Phase VII

The project includes a Python Streamlit application connected to the Oracle PDB.

The application provides an interactive interface for supported inventory operations.

### 8.1 Implemented Features

- Inventory dashboard.
- Inventory record viewing.
- Stock adjustment through `PR_ADJUST_STOCK`.
- Waste recording through `PR_RECORD_WASTE`.
- Purchase receiving through `PR_RECEIVE_PURCHASE`.
- Low-stock monitoring.
- Pending purchase-order monitoring.

The Streamlit application retrieves information from Oracle and calls PL/SQL procedures for supported operations. Database business rules remain in Oracle rather than being implemented only in the interface.

### 8.2 Technologies Used

| Technology | Purpose |
|---|---|
| Python 3.14.2 | Application programming language |
| Streamlit 1.68.0 | Interactive user interface |
| Oracle Database 21c | Database platform |
| python-oracledb 26.2.0 | Oracle database connectivity |
| Pandas 3.1.2 | Data handling |

### 8.3 Application Files

The application source code and instructions are available in [`innovation/`](innovation/).

See [`innovation/README.md`](innovation/README.md) for installation, database connection and execution instructions.

**Important limitation:** Automatic recipe-based ingredient deduction from sales is a future enhancement. It has not been implemented because the source transaction data does not provide reliable individual item quantities.

## 9. Data Pipeline

BeanTrack follows eight main stages from the original data source to the final application results.

| Stage | Phase | Description |
|---|---|---|
| Data source | 0 and II | Obtain and examine the public dataset. |
| Quality checks and design | II | Examine data quality, document limitations, normalize data and prepare the ERD and data dictionary. |
| Database | III | Create the Oracle PDB, administrator environment and tablespaces. |
| Cleaning and loading | IV | Transform and load available data into relational tables. |
| Business logic | V | Implement procedures, functions, packages and analytical queries. |
| Rules, security and auditing | VI | Apply triggers, access restrictions and audit logging. |
| Innovation | VII | Connect the Streamlit application to the Oracle PDB. |
| Final results | VII | Display inventory information, purchase status and low-stock alerts. |

### Pipeline Diagram

The pipeline diagram and editable draw.io source are stored in:

- [Data Pipeline Diagram](docs/pipeline/data_pipeline.png)
- [Editable draw.io Diagram](docs/pipeline/data_pipeline.drawio)

## 10. Project Challenges

Several challenges were encountered during the development of BeanTrack.

### 10.1 Dataset Limitations

The original dataset mainly contained product and transaction information. It did not provide complete supplier, inventory, recipe, purchase and waste records.

**How it was addressed:** Supplemental operational demonstration records were introduced and clearly distinguished from the original dataset.

### 10.2 Database Configuration

Setting up Oracle Database 21c, creating the PDB, configuring users and establishing database connections required troubleshooting.

**How it was addressed:** SQL*Plus and Oracle administration commands were used to configure and verify the database environment.

### 10.3 Data Design and Normalization

Organizing the available information into related tables required identifying relationships and avoiding unnecessary duplication.

**How it was addressed:** The database was structured into 13 relational tables with primary keys, foreign keys and constraints.

### 10.4 PL/SQL Development

Developing procedures, functions, packages and triggers required handling validation, transaction processing and database errors.

**How it was addressed:** The operations were implemented and tested in Oracle using PL/SQL.

### 10.5 Auditing Denied Operations

A denied database operation normally rolls back its transaction. This presented a challenge when trying to preserve records of denied attempts.

**How it was addressed:** An autonomous transaction was used to preserve denied-attempt audit records independently of the rejected operation.

### 10.6 Application Connectivity

Connecting the Streamlit application to Oracle required configuring Python packages, the Oracle driver and database credentials.

**How it was addressed:** The `python-oracledb` driver was used, with credentials stored in a local secrets file rather than in the application source code.

### 10.7 Performance Analysis

Understanding how selected database operations were executed required additional investigation.

**How it was addressed:** SQL Trace and TKPROF were used to inspect execution statistics and analyze selected database operations.

## 11. Project Limitations

Although BeanTrack implements important inventory management functions, some limitations remain.

1. **Limited source data:** The original dataset does not contain all the operational information required for a complete cafe management system.
2. **Empty sale-item records:** Individual product quantities and prices could not reliably be extracted from the original transaction data.
3. **No automatic ingredient deduction:** Recipe-based stock deduction from sales has not yet been implemented.
4. **Limited application functions:** The current Streamlit application focuses on inventory viewing, stock adjustments, waste recording, purchase receiving and low-stock monitoring.
5. **Demonstration records:** Some supplier and operational records are supplemental demonstration data rather than verified historical cafe records.
6. **Limited forecasting:** The current system does not provide a complete predictive inventory forecasting model.
7. **Local database environment:** The application is configured for the project's local Oracle PDB rather than a deployed multi-user production environment.

## 12. Proposed Improvements and Future Work

The following improvements could extend BeanTrack and make it more useful for cafe operations.

| Proposed improvement | Expected benefit |
|---|---|
| Implement complete sales-item recording | Provide more detailed sales information. |
| Add automatic recipe-based ingredient deduction | Update ingredient quantities when sales are recorded. |
| Introduce application user authentication and roles | Improve access control for different employees. |
| Add inventory forecasting | Help estimate future ingredient requirements. |
| Develop supplier performance reports | Support supplier evaluation and purchasing decisions. |
| Add Power BI integration | Provide more advanced management dashboards. |
| Introduce automated reorder recommendations | Help reduce stock shortages. |
| Deploy the application to a hosted environment | Allow authorized users to access the system remotely. |
| Improve waste analysis | Help identify frequently wasted ingredients and possible causes. |

These improvements would help transform BeanTrack into a more comprehensive cafe operations and inventory management solution.

## 13. Project Documentation and Repository Structure

The repository is organized into the following main folders:

| Folder | Contents |
|---|---|
| `data/` | Raw and cleaned datasets and dataset documentation |
| `docs/` | Project documentation, reports, pipeline and presentation |
| `innovation/` | Streamlit source code, instructions and screenshots |
| `plsql/` | Procedures, functions, packages and triggers |
| `queries/` | SQL queries and verification scripts |
| `screenshots/` | Database and project evidence |
| `tests/` | Testing scripts and results |
| `trace/` | SQL Trace and TKPROF reports |
| `streamlit_app/` | Local Streamlit application setup |

## 14. Phase I – Business Process Modeling

**Academic status: Retrospective reference only. This section is not an assessed Phase I submission.**

The selected business process for this reference is Cafe Inventory Management and Replenishment.

It describes how a cafe checks inventory, identifies shortages, prepares purchase requests, receives deliveries and updates stock records.

The process involves a cafe manager, inventory officer, supplier, receiving staff and database system.

**Modeling tool:** 

A retrospective learning reference is available at:

[Phase I – Business Process Modeling Reference](docs/business_process_reference.md)

## 15. Final Presentation

The final project presentation is organized under:

[`docs/presentation/`](docs/presentation/)

The presentation provides an overview of the problem, dataset, database design, PL/SQL development, security, innovation, data pipeline, challenges, limitations and future improvements.

## 16. Conclusion

BeanTrack demonstrates how Oracle Database, PL/SQL and Python Streamlit can be combined to support cafe inventory operations.

The project implements structured database management, inventory procedures, auditing, security controls, performance analysis and an interactive application.

Despite limitations in the source dataset and some application features, the system provides a foundation for improved inventory monitoring and operational decision-making.

The proposed improvements provide opportunities for future development, including automatic ingredient deduction, inventory forecasting, advanced reporting and wider application access.

## 17. References

1. Engel, M. M., Gaol, F. L., Kurniawan, A., & Budiharto, W. (2026). *Anonymous Transactional Dataset (Version 2)* [Data set]. Mendeley Data. https://doi.org/10.17632/kcgf45y24m.2

2. Oracle Corporation. (2024). *Oracle Database PL/SQL Language Reference, 21c*. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/

3. United Nations Environment Programme. (2024). *Food Waste Index Report 2024*. https://wedocs.unep.org/handle/20.500.11822/45230

4. Food and Agriculture Organization of the United Nations. (n.d.). *Food Loss and Waste Database*. https://www.fao.org/datalab/filling-data-gaps/food-loss-and-waste-database/

---

## Project Status

BeanTrack includes the Oracle database implementation, PL/SQL operations, advanced database controls, auditing, performance analysis and a Streamlit application connected to the PDB.

This repository documents the project work, implementation decisions, challenges, limitations and possible future improvements.
