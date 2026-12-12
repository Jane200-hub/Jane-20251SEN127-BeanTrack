
-- ============================================================
-- Student: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory
-- Object: PR_ADJUST_STOCK
-- Purpose: Adjust inventory and record stock movement
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_ADJUST_STOCK (
    P_INVENTORY_ITEM_ID IN INVENTORY_ITEMS.INVENTORY_ITEM_ID%TYPE,
    P_QUANTITY_CHANGE   IN STOCK_MOVEMENTS.QUANTITY_CHANGED%TYPE,
    P_REFERENCE         IN STOCK_MOVEMENTS.REFERENCE_DESCRIPTION%TYPE,
    P_NEW_BALANCE       OUT INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE
)
AS
    V_CURRENT_BALANCE INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE;
    V_NEW_BALANCE     INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE;
BEGIN
    SAVEPOINT SP_ADJUST_STOCK;

    -- Validate the adjustment quantity
    IF P_QUANTITY_CHANGE IS NULL OR P_QUANTITY_CHANGE = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Adjustment quantity must not be zero or NULL.'
        );
    END IF;

    -- Lock and retrieve the inventory item
    SELECT QUANTITY_ON_HAND
    INTO V_CURRENT_BALANCE
    FROM INVENTORY_ITEMS
    WHERE INVENTORY_ITEM_ID = P_INVENTORY_ITEM_ID
    FOR UPDATE;

    -- Calculate the new stock balance
    V_NEW_BALANCE := V_CURRENT_BALANCE + P_QUANTITY_CHANGE;

    -- Prevent negative stock
    IF V_NEW_BALANCE < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Adjustment rejected. Stock cannot become negative.'
        );
    END IF;

    -- Update inventory balance
    UPDATE INVENTORY_ITEMS
    SET QUANTITY_ON_HAND = V_NEW_BALANCE
    WHERE INVENTORY_ITEM_ID = P_INVENTORY_ITEM_ID;

    -- Record the stock movement
    INSERT INTO STOCK_MOVEMENTS (
        INVENTORY_ITEM_ID,
        MOVEMENT_TYPE,
        QUANTITY_CHANGED,
        REFERENCE_DESCRIPTION
    )
    VALUES (
        P_INVENTORY_ITEM_ID,
        'ADJUSTMENT',
        P_QUANTITY_CHANGE,
        P_REFERENCE
    );

    P_NEW_BALANCE := V_NEW_BALANCE;

    DBMS_OUTPUT.PUT_LINE(
        'Stock adjustment completed successfully.'
    );

    DBMS_OUTPUT.PUT_LINE(
        'New stock balance: ' || P_NEW_BALANCE
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO SP_ADJUST_STOCK;
        RAISE_APPLICATION_ERROR(
            -20003,
            'Inventory item does not exist.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO SP_ADJUST_STOCK;
        RAISE;
END;
/
