
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Returns the stock status of an inventory item.
*/

CREATE OR REPLACE FUNCTION FN_GET_STOCK_STATUS (
    P_INVENTORY_ITEM_ID IN INVENTORY_ITEMS.INVENTORY_ITEM_ID%TYPE
)
RETURN VARCHAR2
AS
    V_QUANTITY INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE;
    V_REORDER_LEVEL INVENTORY_ITEMS.REORDER_LEVEL%TYPE;
BEGIN
    SELECT QUANTITY_ON_HAND, REORDER_LEVEL
    INTO V_QUANTITY, V_REORDER_LEVEL
    FROM INVENTORY_ITEMS
    WHERE INVENTORY_ITEM_ID = P_INVENTORY_ITEM_ID;

    IF V_QUANTITY <= 0 THEN
        RETURN 'OUT_OF_STOCK';

    ELSIF V_QUANTITY <= V_REORDER_LEVEL THEN
        RETURN 'REORDER';

    ELSE
        RETURN 'IN_STOCK';
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Inventory item was not found.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'Unable to determine stock status: ' || SQLERRM
        );
END;
/
