
-- ============================================================
-- Student: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory
-- Object: PR_CHECK_REORDER_ITEMS
-- Purpose: Identify inventory items requiring replenishment
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_CHECK_REORDER_ITEMS (
    P_ITEMS_FOUND OUT NUMBER
)
AS
    -- Explicit cursor for inventory items requiring reorder
    CURSOR CUR_REORDER_ITEMS IS
        SELECT
            INVENTORY_ITEM_ID,
            ITEM_NAME,
            QUANTITY_ON_HAND,
            REORDER_LEVEL,
            UNIT_OF_MEASURE
        FROM INVENTORY_ITEMS
        WHERE QUANTITY_ON_HAND <= REORDER_LEVEL
          AND STATUS = 'ACTIVE'
        ORDER BY ITEM_NAME;

BEGIN
    P_ITEMS_FOUND := 0;

    DBMS_OUTPUT.PUT_LINE('======================================');
    DBMS_OUTPUT.PUT_LINE('BEANTRACK INVENTORY REORDER REPORT');
    DBMS_OUTPUT.PUT_LINE('======================================');

    -- Process each item using the explicit cursor
    FOR V_ITEM IN CUR_REORDER_ITEMS LOOP

        P_ITEMS_FOUND := P_ITEMS_FOUND + 1;

        DBMS_OUTPUT.PUT_LINE(
            'Item: ' || V_ITEM.ITEM_NAME
        );

        DBMS_OUTPUT.PUT_LINE(
            'Available: ' || V_ITEM.QUANTITY_ON_HAND ||
            ' ' || V_ITEM.UNIT_OF_MEASURE
        );

        DBMS_OUTPUT.PUT_LINE(
            'Reorder level: ' || V_ITEM.REORDER_LEVEL ||
            ' ' || V_ITEM.UNIT_OF_MEASURE
        );

        DBMS_OUTPUT.PUT_LINE('--------------------------------------');

    END LOOP;

    IF P_ITEMS_FOUND = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'No inventory items currently require replenishment.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Total items requiring reorder: ' || P_ITEMS_FOUND
    );

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20031,
            'Unable to generate reorder report: ' || SQLERRM
        );
END;
/
