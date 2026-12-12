# BeanTrack — Phase V: PL/SQL Development

**Student:** Kacyeye Igihozo Jane  
**Student ID:** 20251SEN127  
**Group:** B  
**Project:** BeanTrack — Smart Cafe Operations and Inventory Management System  
**Database:** B_20251SEN127_JANE_BEAN_DB

## 1. Project Overview

Phase V focuses on implementing the business logic of BeanTrack using Oracle PL/SQL.

The system will manage cafe inventory, suppliers, purchasing, waste records and sales analysis. PL/SQL procedures, functions, packages, cursors and analytical queries will be used to enforce business rules and reduce repetitive manual database operations.

The original sales dataset will remain unchanged. Additional operational records are demonstration data and will be identified as such.

## 2. Planned Procedures

BeanTrack will use four main procedures:

| Procedure | Business purpose |
|---|---|
| PR_ADJUST_STOCK | Records a stock increase or decrease and updates the inventory balance. |
| PR_RECORD_WASTE | Records wasted inventory and reduces the available stock. |
| PR_RECEIVE_PURCHASE | Records received purchase quantities and updates inventory. |
| PR_CHECK_REORDER_ITEMS | Identifies inventory items whose quantities have reached their reorder levels. |

Procedures are used because these operations change database records or perform business tasks involving multiple records.

Input parameters will identify the affected records and quantities. OUT parameters will return generated IDs, updated balances or processing information where necessary.

## 3. Planned Functions

| Function | Business purpose |
|---|---|
| FN_GET_STOCK_STATUS | Checks whether an inventory item is ACTIVE, LOW STOCK or OUT OF STOCK. |
| FN_GET_SUPPLIER_PRICE | Looks up the price of an inventory item from a particular supplier. |
| FN_GET_OUTLET_SALES | Calculates total sales for an outlet within a selected date range. |
| FN_CHECK_STOCK_AVAILABILITY | Checks whether the available quantity is sufficient for a requested amount. |

Functions will return calculated or looked-up values. They will use the existing database tables rather than duplicating stored information.

## 4. Package Design

The package will be named `PKG_BEANTRACK_OPERATIONS`.

It will group inventory and purchasing operations that belong together.

The public package interface will expose the main procedures and functions needed by other database users. Internal helper procedures and validation logic will remain private in the package body.

This will make the system easier to maintain and reduce repeated code.

## 5. Explicit Cursor

The explicit cursor will process inventory items that have reached or fallen below their reorder levels.

The process will retrieve the item ID, item name, quantity on hand and reorder level.

This will help cafe management identify which ingredients need attention.

For larger datasets, bulk processing using BULK COLLECT and FORALL can reduce repeated communication between the PL/SQL engine and SQL engine. For the current dataset, performance will be evaluated rather than assumed.

## 6. Window Functions

BeanTrack will use four analytical queries:

| Query | Business question |
|---|---|
| Sales ranking by outlet | Which outlets generate the highest sales? |
| Running sales total | How does revenue accumulate over time? |
| Previous-period comparison using LAG | How do sales compare with the previous recorded period? |
| Sales average using AVG OVER | How does each sale compare with the overall average? |

These results can help management compare outlet performance, monitor revenue trends and identify unusual sales patterns.

## 7. Design Questions

### 7.1 Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

The procedures manage inventory adjustments, waste recording, purchase receiving and reorder monitoring. The functions calculate stock status, supplier prices, outlet sales totals and stock availability.

Keeping this logic in the database helps enforce consistent business rules even when different applications or users access the same database.

### 7.2 How will the code keep working if the data type or size of a column changes later?

The code will use Oracle `%TYPE` and `%ROWTYPE` declarations wherever possible. These declarations allow variables to follow the data types and structures of the database columns.

This reduces the need to manually change variable declarations when a column definition changes.

### 7.3 Which values might change in the future, and how will direct values in the code be avoided?

Values such as reorder levels, supplier prices, stock quantities and date ranges may change.

The code will obtain these values from database records or procedure parameters rather than assuming fixed values. Where business rules need configuration, they will be kept separate from the procedure logic.

### 7.4 Which Oracle errors can each subprogram raise, and how will they be explained to users?

Possible errors include:

- ORA-01403: No data found.
- ORA-00001: Duplicate value.
- ORA-02291: Parent record does not exist.
- ORA-02292: Related child records prevent deletion.
- ORA-01400: Required value is missing.
- ORA-06502: Invalid value or numeric conversion.
- ORA-20000 to ORA-20999: Custom business-rule errors.

Each subprogram will use exception handling to return clear messages. Unexpected errors will be recorded or re-raised appropriately instead of being silently ignored.

### 7.5 Where should COMMIT happen, inside the procedure or in the calling program?

The main business procedures will normally avoid committing internally. The calling program or test script will control COMMIT and ROLLBACK.

This allows related operations to succeed or fail as one transaction. Any operation that must be committed independently will be documented separately.

### 7.6 What does each window-function result tell you about the business?

- Sales ranking identifies the strongest-performing outlets.
- Running totals show how revenue accumulates.
- LAG compares current sales with previous recorded sales periods.
- AVG OVER compares individual sales with the overall average.

Management can use these results to evaluate performance and identify trends.

### 7.7 How will you prove that every object compiled without errors?

The project will use Oracle data dictionary views such as USER_OBJECTS and USER_ERRORS.

The compilation status of procedures, functions, packages and other PL/SQL objects will be checked. Objects should show VALID status, and no unexpected compilation errors should remain.

### 7.8 What naming convention will you use?

The following naming conventions will be used:

| Object | Naming convention |
|---|---|
| Procedures | PR_ |
| Functions | FN_ |
| Packages | PKG_ |
| Cursors | CUR_ |
| Exceptions | EX_ |
| Parameters | P_ |
| Local variables | V_ |
| Constants | C_ |

Consistent naming makes the code easier to understand, maintain and troubleshoot.

## 8. Testing Questions

### 8.1 Which normal inputs should succeed?

Valid inventory IDs, existing supplier and purchase order IDs, positive quantities and valid date ranges should succeed when all required business conditions are satisfied.

### 8.2 Which edge cases will be tested?

Tests will include:

- Quantity exactly equal to the reorder level.
- Stock quantity exactly equal to the requested amount.
- Zero quantity.
- An inventory item with no supplier price.
- An outlet with no sales in a selected date range.
- A purchase order with all quantities already received.

### 8.3 Which invalid inputs must be rejected?

Invalid IDs, negative quantities, excessive waste quantities, missing required values and invalid purchase order statuses must be rejected.

Custom errors will be used for business-rule violations where appropriate.

### 8.4 How will each test be recorded?

Each test will include:

- Test number.
- Object being tested.
- Input values.
- Expected result.
- Actual result.
- PASS or FAIL status.
- Screenshot or SQL execution evidence.

### 8.5 How will transaction failure be proven?

A test will record the affected table values before an operation. It will then perform a transaction that deliberately fails part-way through, execute ROLLBACK and check the values again.

The before-and-after results will demonstrate whether the failed transaction left the database unchanged.

## 9. Transaction and Exception Strategy

Operations involving multiple related database changes will be treated as one transaction.

For example, recording waste must insert a waste record, create the related stock movement and update the inventory balance consistently. If any step fails, the calling program must be able to roll back the entire operation.

Every subprogram will include appropriate exception handling, validation and meaningful error messages.

## 10. Phase V Deliverables

- Four stored procedures.
- Four stored functions.
- One PL/SQL package.
- One explicit cursor.
- Four analytical window-function queries.
- Compilation verification script.
- Procedure and function test scripts.
- Test results and screenshots showing the active PDB name.
