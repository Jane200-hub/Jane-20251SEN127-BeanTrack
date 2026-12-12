
-- ============================================================
-- Student: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory
-- Object: PR_RECORD_WASTE
-- Purpose: Record waste and update inventory balance
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_RECORD_WASTE (
    P_INVENTORY_ITEM_ID IN INVENTORY_ITEMS.INVENTORY_ITEM_ID%TYPE,
    P_QUANTITY_WASTED   IN WASTE_RECORDS.QUANTITY_WASTED%TYPE,
    P_REASON            IN WASTE_RECORDS.REASON%TYPE,
    P_NOTES             IN WASTE_RECORDS.NOTES%TYPE,
    P_NEW_BALANCE       OUT INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE
)
AS
    V_CURRENT_BALANCE INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE;
    V_NEW_BALANCE     INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE;
BEGIN
    SAVEPOINT SP_RECORD_WASTE;

    IF P_QUANTITY_WASTED IS NULL OR P_QUANTITY_WASTED <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Waste quantity must be greater than zero.'
        );
    END IF;

    IF P_REASON IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Waste reason is required.'
        );
    END IF;

    SELECT QUANTITY_ON_HAND
    INTO V_CURRENT_BALANCE
    FROM INVENTORY_ITEMS
    WHERE INVENTORY_ITEM_ID = P_INVENTORY_ITEM_ID
    FOR UPDATE;

    IF P_QUANTITY_WASTED > V_CURRENT_BALANCE THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Waste quantity cannot exceed available stock.'
        );
    END IF;

    V_NEW_BALANCE := V_CURRENT_BALANCE - P_QUANTITY_WASTED;

    INSERT INTO WASTE_RECORDS (
        INVENTORY_ITEM_ID,
        QUANTITY_WASTED,
        REASON,
        NOTES
    )
    VALUES (
        P_INVENTORY_ITEM_ID,
        P_QUANTITY_WASTED,
        P_REASON,
        P_NOTES
    );

    UPDATE INVENTORY_ITEMS
    SET QUANTITY_ON_HAND = V_NEW_BALANCE
    WHERE INVENTORY_ITEM_ID = P_INVENTORY_ITEM_ID;

    INSERT INTO STOCK_MOVEMENTS (
        INVENTORY_ITEM_ID,
        MOVEMENT_TYPE,
        QUANTITY_CHANGED,
        REFERENCE_DESCRIPTION
    )
    VALUES (
        P_INVENTORY_ITEM_ID,
        'WASTE',
        -P_QUANTITY_WASTED,
        'Waste recorded: ' || P_REASON
    );

    P_NEW_BALANCE := V_NEW_BALANCE;

    DBMS_OUTPUT.PUT_LINE(
        'Waste recorded successfully.'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Remaining stock: ' || P_NEW_BALANCE
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO SP_RECORD_WASTE;
        RAISE_APPLICATION_ERROR(
            -20014,
            'Inventory item does not exist.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO SP_RECORD_WASTE;
        RAISE;
END;
/
