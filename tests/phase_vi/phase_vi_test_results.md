# BeanTrack – Phase VI Test Results

## 1. Inventory Audit Trigger Test

**Trigger:** TRG_INVENTORY_AUDIT

- Updated inventory item 2 from 51 to 56 during a temporary test.
- The audit trigger created an audit record.
- The transaction was rolled back.
- Result: PASSED.

## 2. Negative Stock Restriction Test

**Trigger:** TRG_PREVENT_NEGATIVE_STOCK

- Attempted to update inventory quantity to -10.
- Oracle rejected the update with ORA-20081.
- The original stock quantity remained unchanged at 51.
- Result: PASSED.

## 3. Permanent Audit Test

- Updated inventory item 2 from 51 to 54.
- Committed the transaction.
- The audit table recorded the old quantity, new quantity, quantity changed, action type and database user.
- Result: PASSED.

## 4. Final Verification

- Database: B_20251SEN127_JANE_BEAN_DB
- Audit table: INVENTORY_AUDIT_LOG
- Triggers: TRG_INVENTORY_AUDIT and TRG_PREVENT_NEGATIVE_STOCK
- Both triggers were ENABLED.
- One committed audit record was verified.

**Overall Result: All three tests passed.**
