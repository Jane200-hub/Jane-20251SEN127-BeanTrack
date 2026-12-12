SET SERVEROUTPUT ON;

BEGIN
    UPDATE INVENTORY_ITEMS
    SET QUANTITY_ON_HAND = -10
    WHERE INVENTORY_ITEM_ID = 2;

    DBMS_OUTPUT.PUT_LINE('TEST FAILED: Negative stock was accepted.');

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20081 THEN
            DBMS_OUTPUT.PUT_LINE(
                'RESTRICTION TEST PASSED: Negative stock rejected.'
            );
        ELSE
            RAISE;
        END IF;
END;
/
