
# BeanTrack Phase V Test Results

**Student Name:** Kacyeye Igihozo Jane  
**Student ID:** 20251SEN127  
**Group:** B  
**Project:** BeanTrack - Smart Cafe Operations and Inventory Management System  
**PDB:** B_20251SEN127_JANE_BEAN_DB

---

## 1. Procedure Tests

### Test 1: Stock Adjustment

**Procedure:** PR_ADJUST_STOCK

**Objective:** To verify that the procedure correctly increases an inventory item's quantity and records the stock adjustment.

**Expected Result:** The inventory balance should increase by 5 units.

**Actual Result:**
- Original stock balance: 51
- Quantity added: 5
- New stock balance: 56
- Test changes were rolled back successfully.

**Status:** PASS

**Evidence:** `screenshots/01_stock_adjustment_test.png`


### Test 2: Record Waste

**Procedure:** PR_RECORD_WASTE

**Objective:** To verify that recording waste correctly reduces inventory and records the waste transaction.

**Expected Result:** The inventory balance should decrease by 2 units.

**Actual Result:**
- Original stock balance: 51
- Quantity wasted: 2
- Remaining stock balance: 49
- Test changes were rolled back successfully.

**Status:** PASS

**Evidence:** `screenshots/02_record_waste_test.png`


### Test 3: Receive Purchase

**Procedure:** PR_RECEIVE_PURCHASE

**Objective:** To verify that receiving a purchase order increases inventory and updates its status.

**Expected Result:** The inventory balance should increase by 10 units, and the purchase order should become RECEIVED.

**Actual Result:**
- Purchase Order ID: 103
- Original stock balance: 51
- Quantity received: 10
- New stock balance: 61
- Lines processed: 1
- Purchase status: RECEIVED
- Test changes were rolled back successfully.

**Status:** PASS

**Evidence:** `screenshots/03_receive_purchase_test.png`



### Test 4: Check Reorder Items

**Procedure:** PR_CHECK_REORDER_ITEMS

**Objective:** To verify that the procedure identifies active inventory items that have reached or fallen below their reorder levels.

**Actual Result:**
- Procedure executed successfully.
- No inventory items currently require replenishment.
- Total items requiring reorder: 0.

**Status:** PASSED

**Evidence:** `screenshots/04_reorder_items_test.png`



### Test 5: Get Stock Status

**Function:** FN_GET_STOCK_STATUS

**Objective:** To verify that the function correctly identifies the current stock status of an inventory item.

**Actual Result:**
- Inventory Item ID: 2
- Item: DEMO - Arabica Coffee Beans SKU 001
- Returned Status: IN_STOCK
- Function executed successfully.

**Status:** PASSED

**Evidence:** `screenshots/05_stock_status_test.png`

### Test 6: Get Supplier Price

**Function:** FN_GET_SUPPLIER_PRICE

**Objective:** To verify that the function retrieves the correct price for an inventory item from a supplier.

**Actual Result:**
- Supplier ID: 1
- Inventory Item ID: 2
- Returned Supplier Price: 1100
- Function executed successfully.

**Status:** PASSED

**Evidence:** `screenshots/06_supplier_price_test.png`

### Test 7: Get Outlet Sales

**Function:** FN_GET_OUTLET_SALES

**Objective:** To verify that the function calculates the total sales amount for a selected outlet.

**Actual Result:**
- Outlet ID: 1
- Outlet Name: SHOP001
- Returned Total Sales: 644108000
- Function executed successfully.

**Status:** PASSED

**Evidence:** `screenshots/07_outlet_sales_test.png`

### Test 8: Check Stock Availability

**Function:** FN_CHECK_STOCK_AVAILABILITY

**Objective:** To verify that the function checks whether the available inventory quantity is sufficient for a requested quantity.

**Actual Result:**
- Inventory Item ID: 2
- Item: DEMO - Arabica Coffee Beans SKU 001
- Required Quantity: 5
- Stock Available: YES
- Returned Value: 1
- Function executed successfully.

**Status:** PASSED

**Evidence:** `screenshots/08_stock_availability_test.png`

### Test 9: BeanTrack Operations Package
**Package:** PKG_BEANTRACK_OPERATIONS

**Objective:** To verify that the BeanTrack operations package correctly calls its functions.

**Actual Result:**
- Inventory Item ID: 2
- Package function executed successfully.
- Returned stock status: IN_STOCK.
- Package test completed successfully.

**Status:** PASSED

**Evidence:** `screenshots/09_beantrack_package_test.png`
### Test 10: Invalid Stock Adjustment
**Procedure:** PR_ADJUST_STOCK

**Objective:** To verify that the procedure rejects stock adjustments that would result in a negative inventory balance.

**Actual Result:**
- An invalid stock adjustment was attempted.
- The procedure rejected the adjustment.
- Expected error code: ORA-20002.
- Exception handling worked correctly.

**Status:** PASSED

**Evidence:** `screenshots/10_invalid_stock_adjustment_test.png`

### Test 11: Transaction Rollback
**Procedure:** PR_ADJUST_STOCK

**Objective:** To verify that an unsuccessful stock adjustment does not change the inventory balance.

**Actual Result:**
- Stock balance was recorded before the test.
- An invalid adjustment was rejected.
- Transaction rollback was executed.
- Stock balance remained unchanged.

**Status:** PASSED

**Evidence:** `screenshots/11_transaction_rollback_test.png`

### Test 12: Sales Ranking by Outlet
**Window Function:** RANK()

**Objective:** To rank outlets according to their total sales.

**Actual Result:**
- Three outlets were included in the ranking.
- Total sales were calculated for each outlet.
- Outlets were ranked in descending order of total sales.

**Status:** PASSED

**Evidence:** `screenshots/12_sales_ranking_test.png`
### Test 13: Running Sales Total
**Window Function:** SUM() OVER()

**Objective:** To calculate cumulative sales totals for each outlet.

**Actual Result:**
- Sales records were retrieved successfully.
- Running totals were calculated for each outlet.
- Results were ordered by sale date and sale ID.
- First 20 rows displayed successfully.

**Status:** PASSED

**Evidence:** `screenshots/13_running_sales_total_test.png`
### Test 14: Previous Sale Comparison
**Window Function:** LAG()

**Objective:** To compare each sale with the previous sale from the same outlet.

**Actual Result:**
- Sales records were retrieved successfully.
- Previous sale amounts were identified.
- Differences between current and previous sales were calculated.
- First sales in each outlet had no previous sale.

**Status:** PASSED

**Evidence:** `screenshots/14_previous_sale_comparison_test.png`
### Test 15: Average Sales Comparison
**Window Function:** AVG() OVER()

**Objective:** To compare individual sales with the average sales of their outlet.

**Actual Result:**
- Sales records were retrieved successfully.
- Average sales were calculated for each outlet.
- Individual sales were classified as above, below or equal to the outlet average.

**Status:** PASSED

**Evidence:** `screenshots/15_average_sales_comparison_test.png`
### Test 16: Final Phase V Verification

**Objective:** To verify that all Phase V PL/SQL objects are valid and the database is accessible.

**Actual Result:**
- Correct BeanTrack PDB confirmed.
- Procedures, functions and package objects checked.
- Invalid database objects checked.
- Main database table counts retrieved successfully.

**Status:** PASSED

**Evidence:** `screenshots/16_final_phase_v_verification.png`
