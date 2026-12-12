# Phase VI – SQL Trace and TKPROF Performance Analysis

**Student:** Kacyeye Igihozo Jane  
**Student ID:** 20251SEN127  
**Group:** B  
**Project:** BeanTrack – Smart Cafe Operations and Inventory Management System

## 1. Transactions Tested

Two database transactions were traced:

1. `PR_ADJUST_STOCK` – adjusts inventory quantity and records the stock movement.
2. `FN_CHECK_STOCK_AVAILABILITY` – checks whether sufficient inventory is available.

## 2. Performance Comparison

| Measurement | Stock Adjustment | Stock Availability |
|---|---:|---:|
| Parse calls | 1 | 1 |
| Execute calls | 1 | 1 |
| Fetch calls | 0 | 2 |
| CPU time | 0.00 sec | 0.00 sec |
| Elapsed time | 0.03 sec | 0.02 sec |
| Physical reads | 0 | 0 |
| Rows processed/returned | 1 | 1 |

## 3. Analysis

The stock adjustment procedure performs more database operations because it updates inventory, records an inventory audit entry and creates a stock movement record.

The stock availability function mainly reads the inventory balance. It therefore requires less database work.

Both transactions completed with very low execution times and no physical disk reads in this trace.

## 4. Performance Improvements

The inventory table uses its primary-key index when locating an inventory item. The execution plan showed an index unique scan.

This helps Oracle locate individual inventory records efficiently. Further optimization should be based on larger workloads and repeated performance measurements.

## 5. Conclusion

SQL Trace and TKPROF successfully captured and analyzed both transactions. The results demonstrate the difference between an inventory update operation and a stock availability check.

**Evidence:** `phase6_trace_report.txt`
