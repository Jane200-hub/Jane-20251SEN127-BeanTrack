# BeanTrack Streamlit Innovation

## 1. Overview

BeanTrack includes a Python Streamlit application connected to an Oracle Database 21c Pluggable Database (PDB).

The application provides an interactive interface for managing cafe inventory and daily operations.

## 2. Technologies Used

- Python 3.14.2
- Streamlit 1.68.0
- Oracle Database 21c
- Python Oracle Database Driver (oracledb) 26.2.0
- Pandas 3.1.2

## 3. Main Features

The application provides the following features:

1. **Dashboard Overview:** Displays inventory totals, active items, low-stock items and waste records.
2. **Stock Adjustment:** Allows authorized stock adjustments through the Oracle stored procedure `PR_ADJUST_STOCK`.
3. **Waste Recording:** Records wasted inventory through `PR_RECORD_WASTE`.
4. **Purchase Receiving:** Receives supplier deliveries through `PR_RECEIVE_PURCHASE` and updates inventory.
5. **Low-Stock Monitoring:** Retrieves inventory items that have reached or fallen below their reorder levels.
6. **Inventory Records:** Displays and allows users to search inventory records.

## 4. Database Connection

The application connects to the BeanTrack Oracle PDB:

`B_20251SEN127_JANE_BEAN_DB`

Database credentials are stored locally in `.streamlit/secrets.toml` and are not included in the repository.

## 5. Installation

Install Python and the required packages:

```bash
python -m pip install -r requirements.txt
```

Configure the local secrets file:

```toml
[oracle]
user = "JANE_ADMIN"
password = "YOUR_ORACLE_PASSWORD"
dsn = "localhost:1521/b_20251sen127_jane_bean_db"
```

Save this file as:

`.streamlit/secrets.toml`

## 6. Running the Application

Open a terminal inside the innovation folder and execute:

```bash
python -m streamlit run app.py
```

The application opens in a web browser.

## 7. Business Logic and Security

BeanTrack keeps important business rules inside Oracle PL/SQL procedures and database triggers.

The Streamlit application calls the database procedures instead of directly implementing inventory business rules in Python.

Database triggers enforce applicable inventory restrictions and maintain audit records.

Database credentials are not stored in the application source code.

## 8. Testing

The purchase receiving feature was tested using purchase order 104.

The test confirmed that:

- The purchase order status changed to RECEIVED.
- The ordered quantity was 5.
- The received quantity was 5.
- Inventory increased by 5 units.
- A PURCHASE stock movement was recorded.

Low-stock monitoring was also tested against the Oracle inventory records.

## 9. Screenshots

Application screenshots are stored in the `screenshots` folder.

## 10. Limitations and Future Improvements

Future improvements may include:

- Automatic ingredient deduction based on verified recipe quantities.
- Sales recording through the application.
- More detailed purchasing and supplier reports.
- Interactive sales and inventory analytics using Power BI.

Automatic recipe-based ingredient deduction is not currently implemented because the source transaction dataset does not provide reliable individual product quantities for every transaction.

## 11. Conclusion

The Streamlit innovation provides an interactive interface for BeanTrack while relying on Oracle PL/SQL for database operations and business rules.
