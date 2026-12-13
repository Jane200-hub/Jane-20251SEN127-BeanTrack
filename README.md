# BeanTrack: Smart Cafe Operations and Inventory Management System

## 1. Student Information

- **Student:** Kacyeye Igihozo Jane
- **Student ID:** 20251SEN127
- **Group:** B
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Project:** BeanTrack
- **Database:** Oracle 21c
- **PDB:** `B_20251SEN127_JANE_BEAN_DB`

## 2. Project Overview

BeanTrack is a cafe operations and inventory management system developed using Oracle Database and PL/SQL. It supports the management of menu products, ingredient inventory, suppliers, purchase orders, stock movements and waste records.

The project addresses challenges that cafes experience when managing stock and operational records manually. It provides a centralized database, programmed business rules, auditing and an interactive Streamlit application.

## 3. Objectives

- Organize cafe products and ingredient records.
- Monitor available inventory and reorder levels.
- Manage suppliers and purchase orders.
- Record stock adjustments and waste.
- Support sales and inventory analysis.
- Apply database controls and auditing.
- Provide an interactive application connected to Oracle.

## 4. Dataset and Data Preparation

**Primary dataset:** Anonymous Transactional Dataset (Version 2).

- Authors: Engel, Gaol, Kurniawan and Budiharto (2026).
- Source: [Mendeley Data](https://data.mendeley.com/datasets/kcgf45y24m/2)
- DOI: https://doi.org/10.17632/kcgf45y24m.2
- Licence: CC BY 4.0.
- Products file: 96 rows and 6 columns.
- Transactions file: 53,820 rows and 11 columns.

The dataset contains product and transaction information from three outlets. Additional supplier, inventory, recipe, purchase and waste records were created as clearly labelled supplemental demonstration data.

The source data does not provide reliable individual item quantities for every sale. Therefore, the `SALE_ITEMS` table remains empty. Automatic recipe-based ingredient deduction from sales is a future enhancement.

See `data/dataset_card.md` for dataset documentation.

## 5. Business Process and Database Design

The project includes business process modelling, relational database design and normalization.

- Business process modelling: Phase I diagrams and documentation.
- Database design: Entity relationships and data dictionary.
- Database: Oracle 21c Pluggable Database.
- Tables: 13 main operational tables.

The database includes product categories, menu items, inventory, recipes, sales, sale items, stock movements, suppliers, supplier items, purchase orders, purchase order lines, waste records and outlets.

See the database design and documentation folders for supporting materials.

## 6. Database Setup and Execution

**Database environment**

- Oracle Database 21c
- PDB: `B_20251SEN127_JANE_BEAN_DB`
- Service: `b_20251sen127_jane_bean_db`
- Main schema: `JANE_ADMIN`

Connect using SQL*Plus:

```sql
CONNECT JANE_ADMIN@//localhost:1521/b_20251sen127_jane_bean_db
```

Enter the database password when prompted. Do not store passwords in the repository.

**Execution order**

1. Create and configure the Pluggable Database.
2. Create tablespaces and the project database user.
3. Create the relational tables and constraints.
4. Load the prepared dataset and supplemental demonstration records.
5. Create and execute PL/SQL procedures and functions.
6. Create packages and analytical queries.
7. Create auditing, security and restriction objects.
8. Run the phase tests and verification scripts.

The SQL scripts are organized in `database/`, `plsql/`, `queries/` and `tests/`. Execute scripts from the appropriate folders in dependency order.

## 7. PL/SQL Development

BeanTrack includes:

**Procedures**
- `PR_ADJUST_STOCK`
- `PR_RECORD_WASTE`
- `PR_RECEIVE_PURCHASE`
- `PR_CHECK_REORDER_ITEMS`

**Functions**
- `FN_GET_STOCK_STATUS`
- `FN_GET_SUPPLIER_PRICE`
- `FN_GET_OUTLET_SALES`
- `FN_CHECK_STOCK_AVAILABILITY`

**Package**
- `PKG_BEANTRACK_OPERATIONS`

Analytical SQL includes ranking, running totals, previous-period comparisons and moving averages.

## 8. Auditing and Database Security

The project implements database auditing and operational restrictions.

- Inventory changes are recorded in `INVENTORY_AUDIT_LOG`.
- Restricted operations are recorded in `BEANTRACK_AUDIT_LOG`.
- The holiday table supports holiday-based restrictions.
- A function checks whether an operation is permitted.
- A compound trigger blocks restricted INSERT, UPDATE and DELETE operations on weekdays and holidays.
- Autonomous audit logging preserves denied attempts.
- A restricted database user demonstrates access control.
- Bind variables are used to protect queries against SQL injection.

Tests confirmed that restricted weekday and holiday operations were denied, permitted weekend operations succeeded, and denied attempts were audited.

## 9. Performance Analysis

SQL Trace and TKPROF were used to examine database operations.

The analysis covers procedure execution, function execution, SQL parsing, execution, fetching and resource statistics.

See:
- `trace/phase6_trace_report.txt`
- `trace/phase6_performance_analysis.md`

## 10. Streamlit Innovation

The project includes a Python Streamlit application connected to the Oracle PDB.

**Implemented application features:**
- Inventory dashboard and stock overview.
- Stock adjustment through `PR_ADJUST_STOCK`.
- Waste recording through `PR_RECORD_WASTE`.
- Purchase receiving through `PR_RECEIVE_PURCHASE`.
- Low-stock monitoring.
- Inventory records.

The application uses Python, Streamlit, the Oracle `oracledb` driver and Pandas.

The application calls Oracle PL/SQL procedures rather than implementing database business rules only in Python.

**Run instructions**

Install dependencies:

```bash
python -m pip install -r requirements.txt
```

Configure the local `.streamlit/secrets.toml` file with your Oracle connection details. Never commit this file or share database passwords.

Start the application from the `streamlit_app` directory:

```bash
python -m streamlit run app.py
```

See `innovation/README.md` for further instructions and screenshots.

## 11. Data Pipeline

The pipeline diagram shows the movement of data from the public dataset through data preparation, Oracle storage, PL/SQL processing and the Streamlit application to final reports.

Diagram: `docs/pipeline/data_pipeline.png`

## 12. Challenges and Limitations

- The original dataset does not contain all operational records needed for inventory and supplier management.
- Individual sale-item quantities are not reliably available for all transactions.
- Supplemental demonstration records are distinguished from source data.
- Automatic recipe-based ingredient deduction from sales is not yet implemented.
- The application currently focuses on inventory, stock adjustment, waste and purchase receiving.

## 13. Future Improvements

- Implement sales recording through the application.
- Implement automatic ingredient deduction using validated recipe quantities.
- Add more detailed sales and purchasing dashboards.
- Add user roles for different cafe employees.
- Improve forecasting and inventory replenishment recommendations.
- Add Power BI reporting.

## 14. Project Evidence and Documentation

- `data/` – Dataset and data documentation.
- `database/` – Database setup and structure.
- `plsql/` – Procedures, functions, packages and triggers.
- `queries/` – SQL queries and verification.
- `tests/` – Testing scripts and results.
- `trace/` – Performance analysis.
- `innovation/` – Streamlit application and screenshots.
- `docs/` – Project reports, pipeline and presentation.
- `screenshots/` – Project evidence.

## 15. References

Engel, M. M., Gaol, F. L., Kurniawan, A., & Budiharto, W. (2026). *Anonymous Transactional Dataset (Version 2)* [Data set]. Mendeley Data. https://doi.org/10.17632/kcgf45y24m.2

Oracle Corporation. (2024). *Oracle Database PL/SQL Language Reference, 21c*. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/

United Nations Environment Programme. (2024). *Food Waste Index Report 2024*. https://wedocs.unep.org/handle/20.500.11822/45230

Food and Agriculture Organization of the United Nations. (n.d.). *Food Loss and Waste Database*. https://www.fao.org/datalab/filling-data-gaps/food-loss-and-waste-database/

---

**Project:** BeanTrack – Smart Cafe Operations and Inventory Management System  
**Student ID:** 20251SEN127  
**Course:** INSY 8311 – Database Development with PL/SQL
