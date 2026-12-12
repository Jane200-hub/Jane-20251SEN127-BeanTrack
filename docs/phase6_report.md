# PHASE VI REPORT – ADVANCED PL/SQL PROGRAMMING AND AUDITING

**Student:** Kacyeye Igihozo Jane  
**Student ID:** 20251SEN127  
**Group:** B  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Project:** BeanTrack – Smart Cafe Operations and Inventory Management System

## 1. Introduction

Phase VI focused on advanced PL/SQL programming, database auditing, transaction restrictions, performance analysis and database security.

The main objective was to control inventory operations based on weekdays, weekends and public holidays while keeping a record of both successful and denied attempts.

## 2. Holiday Management

A table named `HOLIDAYS` was created to store public holidays.

It contains:
- Holiday ID
- Holiday date
- Holiday name
- Country
- Creation date

A function named `FN_CHECK_EMPLOYEE_RESTRICTION` checks whether an operation should be allowed.

The function identifies the beginning of the upcoming month using:

`ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1)`

It then checks whether the requested date falls within that month and matches a recorded holiday.

Oracle automatically handles the change of year. For example, when the current month is December, the upcoming month is January of the following year.

The function returns one of three results:
- `DENIED_HOLIDAY`
- `DENIED_WEEKDAY`
- `ALLOWED_WEEKEND`

## 3. Triggers and Restrictions

A compound trigger named `TRG_INVENTORY_COMPOUND_RESTRICTION` was created on `INVENTORY_ITEMS`.

It checks INSERT, UPDATE and DELETE operations.

The trigger uses:
- `BEFORE STATEMENT` to check the date and reject restricted operations.
- `AFTER STATEMENT` to record successful operations.

A compound trigger is useful because it shares information across different timing sections of the same trigger. It also allows the restriction check and successful audit logging to be handled in one trigger.

A simple row-level trigger handles a different rule: preventing inventory quantities from becoming negative.

## 4. Audit Logging

The table `BEANTRACK_AUDIT_LOG` records:
- Database username
- Date and time
- Table name
- Operation
- Result
- Error message

The procedure `PR_LOG_AUDIT_ATTEMPT` uses an autonomous transaction.

This is important because a denied inventory operation is cancelled using `RAISE_APPLICATION_ERROR`, but its audit record must remain saved.

The autonomous transaction commits the audit record independently of the main transaction.

Successful operations are logged after the statement completes. Denied operations are logged before the error is raised.

## 5. Testing Results

The following tests were performed:

| Test | Expected result | Actual result |
|---|---|---|
| Weekday UPDATE | Denied | Passed |
| Weekday INSERT | Denied | Passed |
| Weekday DELETE | Denied | Passed |
| Weekend UPDATE | Allowed | Passed |
| Public holiday UPDATE | Denied | Passed |
| Negative stock update | Denied | Passed |
| Audit of denied operations | Recorded | Passed |
| Audit of successful operations | Recorded | Passed |
| Restricted user SELECT | Allowed | Passed |
| Restricted user UPDATE | Denied | Passed |
| SQL injection input using bind variable | Treated as data | Passed |

A temporary test-date mechanism was used to test different calendar conditions without waiting for those dates to occur. The test date was cleared after testing, restoring normal system-date behaviour.

## 6. SQL Trace and TKPROF Performance Analysis

SQL Trace was enabled to capture two operations:

1. `PR_ADJUST_STOCK`
2. `FN_CHECK_STOCK_AVAILABILITY`

The trace file was processed using TKPROF.

### Performance comparison

| Measurement | Stock Adjustment | Stock Availability |
|---|---:|---:|
| Parse calls | 1 | 1 |
| Execute calls | 1 | 1 |
| Fetch calls | 0 | 2 |
| CPU time | 0.00 sec | 0.00 sec |
| Elapsed time | 0.03 sec | 0.02 sec |
| Physical reads | 0 | 0 |
| Rows processed/returned | 1 | 1 |

The stock adjustment operation performs an inventory update and records related stock and audit information. The availability function mainly reads the inventory balance.

The execution plan showed that Oracle used a primary-key index unique scan to locate the inventory item.

This supports efficient record lookup. Further performance improvements should be evaluated using larger workloads and additional measurements.

## 7. Database Security

A restricted database user named `BEANTRACK_CLERK` was created.

The user received:
- `CREATE SESSION` system privilege.
- `SELECT` object privilege on `JANE_ADMIN.INVENTORY_ITEMS`.

The user was able to read inventory records but could not update them.

The attempted UPDATE returned:

`ORA-01031: insufficient privileges`

This demonstrated the use of least privilege: users should receive only the permissions required for their responsibilities.

## 8. SQL Injection Protection

A bind variable was used in an inventory search query.

The test supplied a string that resembled an SQL injection attempt.

Oracle treated the supplied string as a search value rather than executable SQL. The query returned no rows.

Bind variables help prevent SQL injection because they keep user-supplied values separate from SQL instructions.

## 9. Answers to the Phase VI Questions

### 9.1 How does the function determine holidays in the upcoming month?

It calculates the first day of the next month using `ADD_MONTHS` and checks the holiday records within that month's date range. Oracle automatically handles December-to-January year changes.

### 9.2 Why is a compound trigger needed?

A compound trigger allows multiple timing sections to share information. It handles the restriction check before the statement and successful audit logging after the statement. Simple triggers are more limited when information must be shared across timing sections.

### 9.3 How is a denied action cancelled but still audited?

The trigger calls the audit procedure, which uses an autonomous transaction to save the denied attempt. It then raises an application error to cancel the main operation. The audit record remains committed.

### 9.4 What did TKPROF show?

The stock adjustment took 0.03 seconds, while the stock availability check took 0.02 seconds. Both showed zero physical reads. The execution plan also showed primary-key index usage.

### 9.5 How was database access controlled?

A restricted user was given only login and inventory-reading permissions. An UPDATE attempt was rejected with `ORA-01031`.

### 9.6 How was SQL injection prevented?

Bind variables were used to pass search values separately from SQL instructions. The test input was treated as ordinary data.

### 9.7 How was weekend and holiday behaviour tested?

A temporary test date was used to simulate a weekday, weekend and public holiday. Weekday and holiday operations were denied, while the weekend operation was allowed. The temporary test date was cleared after testing.

## 10. Conclusion

Phase VI implemented calendar-based inventory restrictions, compound triggers, audit logging, performance analysis and database security.

The tests confirmed that restricted operations were blocked, successful and denied attempts were recorded, and database permissions were enforced.

SQL Trace and TKPROF provided information about the performance of two important BeanTrack operations.

Overall, Phase VI improved the control, security and reliability of the BeanTrack database.
