
/*
Student Name: Kacyeye Igihozo Jane
Student ID: 20251SEN127
Group: B
Project: BeanTrack - Smart Cafe Operations and Inventory Management System
Description: Returns the price of an inventory item from a supplier.
*/

CREATE OR REPLACE FUNCTION FN_GET_SUPPLIER_PRICE (
    P_SUPPLIER_ID IN SUPPLIERS.SUPPLIER_ID%TYPE,
    P_INVENTORY_ITEM_ID IN INVENTORY_ITEMS.INVENTORY_ITEM_ID%TYPE
)
RETURN NUMBER
AS
    V_UNIT_PRICE SUPPLIER_ITEMS.SUPPLIER_UNIT_PRICE%TYPE;
BEGIN
    SELECT SUPPLIER_UNIT_PRICE
    INTO V_UNIT_PRICE
    FROM SUPPLIER_ITEMS
    WHERE SUPPLIER_ID = P_SUPPLIER_ID
      AND INVENTORY_ITEM_ID = P_INVENTORY_ITEM_ID;

    RETURN V_UNIT_PRICE;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'No supplier price was found for this inventory item.'
        );

    WHEN TOO_MANY_ROWS THEN
        RAISE_APPLICATION_ERROR(
            -20052,
            'Multiple supplier prices were found for this item.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20053,
            'Unable to retrieve supplier price: ' || SQLERRM
        );
END;
/
