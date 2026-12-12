
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Checks whether sufficient inventory is available.
*/

CREATE OR REPLACE FUNCTION FN_CHECK_STOCK_AVAILABILITY (
    P_INVENTORY_ITEM_ID IN INVENTORY_ITEMS.INVENTORY_ITEM_ID%TYPE,
    P_REQUIRED_QUANTITY IN NUMBER
)
RETURN NUMBER
AS
    V_AVAILABLE_QUANTITY INVENTORY_ITEMS.QUANTITY_ON_HAND%TYPE;
BEGIN
    IF P_REQUIRED_QUANTITY IS NULL OR P_REQUIRED_QUANTITY <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20071,
            'Required quantity must be greater than zero.'
        );
    END IF;

    SELECT QUANTITY_ON_HAND
    INTO V_AVAILABLE_QUANTITY
    FROM INVENTORY_ITEMS
    WHERE INVENTORY_ITEM_ID = P_INVENTORY_ITEM_ID;

    IF V_AVAILABLE_QUANTITY >= P_REQUIRED_QUANTITY THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20072,
            'Inventory item was not found.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20073,
            'Unable to check stock availability: ' || SQLERRM
        );
END;
/
