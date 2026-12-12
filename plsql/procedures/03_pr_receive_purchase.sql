
-- ============================================================
-- Student: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory
-- Object: PR_RECEIVE_PURCHASE
-- Purpose: Receive outstanding purchase quantities
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_RECEIVE_PURCHASE (
    P_PURCHASE_ORDER_ID IN PURCHASE_ORDERS.PURCHASE_ORDER_ID%TYPE,
    P_LINES_PROCESSED   OUT NUMBER
)
AS
    V_STATUS PURCHASE_ORDERS.STATUS%TYPE;
    V_ORDER_DATE PURCHASE_ORDERS.ORDER_DATE%TYPE;

    CURSOR CUR_OUTSTANDING_LINES IS
        SELECT
            PURCHASE_ORDER_LINE_ID,
            INVENTORY_ITEM_ID,
            QUANTITY_ORDERED,
            QUANTITY_RECEIVED
        FROM PURCHASE_ORDER_LINES
        WHERE PURCHASE_ORDER_ID = P_PURCHASE_ORDER_ID
          AND QUANTITY_RECEIVED < QUANTITY_ORDERED
        FOR UPDATE OF QUANTITY_RECEIVED;

BEGIN
    SAVEPOINT SP_RECEIVE_PURCHASE;

    P_LINES_PROCESSED := 0;

    -- Lock and check the purchase order
    SELECT STATUS, ORDER_DATE
    INTO V_STATUS, V_ORDER_DATE
    FROM PURCHASE_ORDERS
    WHERE PURCHASE_ORDER_ID = P_PURCHASE_ORDER_ID
    FOR UPDATE;

    IF V_STATUS = 'RECEIVED' THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            'This purchase order has already been received.'
        );
    END IF;

    -- Process outstanding purchase order lines
    FOR R IN CUR_OUTSTANDING_LINES LOOP

        -- Add received quantity to inventory
        UPDATE INVENTORY_ITEMS
        SET QUANTITY_ON_HAND =
            QUANTITY_ON_HAND +
            (R.QUANTITY_ORDERED - R.QUANTITY_RECEIVED)
        WHERE INVENTORY_ITEM_ID = R.INVENTORY_ITEM_ID;

        -- Record the stock movement
        INSERT INTO STOCK_MOVEMENTS (
            INVENTORY_ITEM_ID,
            MOVEMENT_TYPE,
            QUANTITY_CHANGED,
            REFERENCE_DESCRIPTION
        )
        VALUES (
            R.INVENTORY_ITEM_ID,
            'PURCHASE',
            R.QUANTITY_ORDERED - R.QUANTITY_RECEIVED,
            'Purchase order received: ' || P_PURCHASE_ORDER_ID
        );

        -- Mark the line as fully received
        UPDATE PURCHASE_ORDER_LINES
        SET QUANTITY_RECEIVED = QUANTITY_ORDERED
        WHERE CURRENT OF CUR_OUTSTANDING_LINES;

        P_LINES_PROCESSED := P_LINES_PROCESSED + 1;

    END LOOP;

    IF P_LINES_PROCESSED = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20022,
            'No outstanding purchase order quantities were found.'
        );
    END IF;

    -- Update purchase order status and delivery date
    UPDATE PURCHASE_ORDERS
    SET STATUS = 'RECEIVED',
        ACTUAL_DELIVERY_DATE = GREATEST(TRUNC(SYSDATE), V_ORDER_DATE)
    WHERE PURCHASE_ORDER_ID = P_PURCHASE_ORDER_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Purchase order received successfully.'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Lines processed: ' || P_LINES_PROCESSED
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO SP_RECEIVE_PURCHASE;
        RAISE_APPLICATION_ERROR(
            -20023,
            'Purchase order does not exist.'
        );

    WHEN OTHERS THEN
        ROLLBACK TO SP_RECEIVE_PURCHASE;
        RAISE;
END;
/
