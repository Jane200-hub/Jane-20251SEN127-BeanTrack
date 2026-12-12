-- BeanTrack Phase VI
-- Restriction: Inventory quantities cannot be negative.

CREATE OR REPLACE TRIGGER TRG_PREVENT_NEGATIVE_STOCK
BEFORE INSERT OR UPDATE OF QUANTITY_ON_HAND
ON INVENTORY_ITEMS
FOR EACH ROW
BEGIN
    IF :NEW.QUANTITY_ON_HAND < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20081,
            'Restriction: Inventory quantity cannot be negative.'
        );
    END IF;
END;
/
