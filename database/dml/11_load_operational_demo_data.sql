
-- Student Name: Kacyeye Igihozo Jane
-- Student ID: 20251SEN127
-- Group: B
-- Project: BeanTrack - Smart Cafe Operations and Inventory Management System
-- Purpose: Load operational demonstration data.
-- Note: Additional records are clearly identified as demonstration data.
-- Original SALES and MENU_ITEMS records are not modified.

SET SERVEROUTPUT ON
SET DEFINE OFF
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK

-- 1. Confirm the correct PDB.
DECLARE
    v_con_name VARCHAR2(128);
BEGIN
    v_con_name := SYS_CONTEXT('USERENV', 'CON_NAME');

    IF v_con_name <> 'B_20251SEN127_JANE_BEAN_DB' THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Wrong PDB: ' || v_con_name
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE('Correct PDB confirmed: ' || v_con_name);
END;
/

-- 2. Create 100 demonstration inventory items.
DECLARE
    v_name VARCHAR2(150);
    v_unit VARCHAR2(30);
BEGIN
    FOR i IN 1..100 LOOP
        v_name :=
            'DEMO - ' ||
            CASE MOD(i - 1, 10)
                WHEN 0 THEN 'Arabica Coffee Beans'
                WHEN 1 THEN 'Houseblend Coffee Beans'
                WHEN 2 THEN 'Fresh Milk'
                WHEN 3 THEN 'Oat Milk'
                WHEN 4 THEN 'Black Tea'
                WHEN 5 THEN 'Green Tea'
                WHEN 6 THEN 'Chocolate Powder'
                WHEN 7 THEN 'Vanilla Syrup'
                WHEN 8 THEN 'Sugar'
                ELSE 'Wheat Flour'
            END ||
            ' SKU ' || LPAD(i, 3, '0');

        v_unit :=
            CASE MOD(i - 1, 10)
                WHEN 0 THEN 'KG'
                WHEN 1 THEN 'KG'
                WHEN 2 THEN 'LITRE'
                WHEN 3 THEN 'LITRE'
                WHEN 4 THEN 'KG'
                WHEN 5 THEN 'KG'
                WHEN 6 THEN 'KG'
                WHEN 7 THEN 'LITRE'
                WHEN 8 THEN 'KG'
                ELSE 'KG'
            END;

        INSERT INTO INVENTORY_ITEMS (
            ITEM_NAME,
            UNIT_OF_MEASURE,
            QUANTITY_ON_HAND,
            REORDER_LEVEL,
            STATUS
        )
        SELECT
            v_name,
            v_unit,
            50 + MOD(i, 50),
            10,
            'ACTIVE'
        FROM DUAL
        WHERE NOT EXISTS (
            SELECT 1
            FROM INVENTORY_ITEMS
            WHERE ITEM_NAME = v_name
        );
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('100 inventory items processed.');
END;
/

-- 3. Create 100 demonstration suppliers.
BEGIN
    FOR i IN 1..100 LOOP
        INSERT INTO SUPPLIERS (
            SUPPLIER_NAME,
            CONTACT_PERSON,
            PHONE_NUMBER,
            EMAIL,
            ADDRESS,
            STATUS
        )
        SELECT
            'DEMO - BeanTrack Supplier ' || LPAD(i, 3, '0'),
            'Demo Contact ' || LPAD(i, 3, '0'),
            NULL,
            'supplier' || LPAD(i, 3, '0') ||
                '@beantrack-demo.invalid',
            'Demonstration Address ' || LPAD(i, 3, '0'),
            'ACTIVE'
        FROM DUAL
        WHERE NOT EXISTS (
            SELECT 1
            FROM SUPPLIERS
            WHERE SUPPLIER_NAME =
                'DEMO - BeanTrack Supplier ' || LPAD(i, 3, '0')
        );
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('100 suppliers processed.');
END;
/

-- 4. Create 200 supplier-item relationships.
-- Each demonstration supplier is associated with two inventory items.
INSERT INTO SUPPLIER_ITEMS (
    SUPPLIER_ID,
    INVENTORY_ITEM_ID,
    SUPPLIER_PRICE,
    LEAD_TIME_DAYS
)
WITH S AS (
    SELECT SUPPLIER_ID,
           ROW_NUMBER() OVER (ORDER BY SUPPLIER_ID) AS RN
    FROM SUPPLIERS
    WHERE SUPPLIER_NAME LIKE 'DEMO - BeanTrack Supplier %'
),
I AS (
    SELECT INVENTORY_ITEM_ID,
           ROW_NUMBER() OVER (ORDER BY INVENTORY_ITEM_ID) AS RN
    FROM INVENTORY_ITEMS
    WHERE ITEM_NAME LIKE 'DEMO - %'
),
SLOTS AS (
    SELECT LEVEL AS SLOT_NO
    FROM DUAL
    CONNECT BY LEVEL <= 2
)
SELECT
    S.SUPPLIER_ID,
    I.INVENTORY_ITEM_ID,
    1000 + (I.RN * 100),
    2 + MOD(S.RN + I.RN, 10)
FROM S
CROSS JOIN SLOTS
JOIN I
    ON I.RN = MOD((S.RN - 1) * 2 + SLOTS.SLOT_NO - 1, 100) + 1
WHERE NOT EXISTS (
    SELECT 1
    FROM SUPPLIER_ITEMS X
    WHERE X.SUPPLIER_ID = S.SUPPLIER_ID
      AND X.INVENTORY_ITEM_ID = I.INVENTORY_ITEM_ID
);

-- 5. Create 200 recipe ingredient relationships.
-- Every menu item receives two ingredients.
-- The first eight menu items receive a third ingredient.
INSERT INTO RECIPES (
    MENU_ITEM_ID,
    INVENTORY_ITEM_ID,
    QUANTITY_REQUIRED,
    UNIT_OF_MEASURE
)
WITH M AS (
    SELECT MENU_ITEM_ID,
           ROW_NUMBER() OVER (ORDER BY MENU_ITEM_ID) AS RN
    FROM MENU_ITEMS
),
I AS (
    SELECT INVENTORY_ITEM_ID,
           UNIT_OF_MEASURE,
           ROW_NUMBER() OVER (ORDER BY INVENTORY_ITEM_ID) AS RN
    FROM INVENTORY_ITEMS
    WHERE ITEM_NAME LIKE 'DEMO - %'
),
SLOTS AS (
    SELECT LEVEL AS SLOT_NO
    FROM DUAL
    CONNECT BY LEVEL <= 3
)
SELECT
    M.MENU_ITEM_ID,
    I.INVENTORY_ITEM_ID,
    CASE SLOTS.SLOT_NO
        WHEN 1 THEN 0.018
        WHEN 2 THEN 0.025
        ELSE 0.010
    END,
    I.UNIT_OF_MEASURE
FROM M
CROSS JOIN SLOTS
JOIN I
    ON I.RN = MOD((M.RN - 1) * 3 + SLOTS.SLOT_NO - 1, 100) + 1
WHERE SLOTS.SLOT_NO <=
    CASE WHEN M.RN <= 8 THEN 3 ELSE 2 END
AND NOT EXISTS (
    SELECT 1
    FROM RECIPES R
    WHERE R.MENU_ITEM_ID = M.MENU_ITEM_ID
      AND R.INVENTORY_ITEM_ID = I.INVENTORY_ITEM_ID
);

-- 6. Create 100 demonstration purchase orders.
BEGIN
    FOR i IN 1..100 LOOP
        INSERT INTO PURCHASE_ORDERS (
            SUPPLIER_ID,
            SUPPLIER_NAME_AT_ORDER,
            ORDER_DATE,
            EXPECTED_DELIVERY_DATE,
            ACTUAL_DELIVERY_DATE,
            STATUS,
            TOTAL_COST
        )
        SELECT
            S.SUPPLIER_ID,
            S.SUPPLIER_NAME,
            DATE '2026-01-01' + (i - 1),
            DATE '2026-01-01' + (i - 1) + 5,
            DATE '2026-01-01' + (i - 1) + 6,
            'RECEIVED',
            0
        FROM SUPPLIERS S
        WHERE S.SUPPLIER_NAME =
            'DEMO - BeanTrack Supplier ' ||
            LPAD(i, 3, '0')
        AND NOT EXISTS (
            SELECT 1
            FROM PURCHASE_ORDERS P
            WHERE P.SUPPLIER_NAME_AT_ORDER = S.SUPPLIER_NAME
              AND P.ORDER_DATE = DATE '2026-01-01' + (i - 1)
        );
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('100 purchase orders processed.');
END;
/

-- 7. Create 200 purchase order lines.
INSERT INTO PURCHASE_ORDER_LINES (
    PURCHASE_ORDER_ID,
    INVENTORY_ITEM_ID,
    QUANTITY_ORDERED,
    QUANTITY_RECEIVED,
    UNIT_COST,
    LINE_TOTAL
)
WITH P AS (
    SELECT PURCHASE_ORDER_ID,
           ROW_NUMBER() OVER (ORDER BY PURCHASE_ORDER_ID) AS RN
    FROM PURCHASE_ORDERS
    WHERE SUPPLIER_NAME_AT_ORDER LIKE 'DEMO - BeanTrack Supplier %'
),
I AS (
    SELECT INVENTORY_ITEM_ID,
           ROW_NUMBER() OVER (ORDER BY INVENTORY_ITEM_ID) AS RN
    FROM INVENTORY_ITEMS
    WHERE ITEM_NAME LIKE 'DEMO - %'
),
SLOTS AS (
    SELECT LEVEL AS SLOT_NO
    FROM DUAL
    CONNECT BY LEVEL <= 2
)
SELECT
    P.PURCHASE_ORDER_ID,
    I.INVENTORY_ITEM_ID,
    5 + MOD(P.RN + SLOTS.SLOT_NO, 10),
    5 + MOD(P.RN + SLOTS.SLOT_NO, 10),
    1000 + (I.RN * 100),
    ROUND(
        (5 + MOD(P.RN + SLOTS.SLOT_NO, 10)) *
        (1000 + (I.RN * 100)),
        2
    )
FROM P
CROSS JOIN SLOTS
JOIN I
    ON I.RN = MOD((P.RN - 1) * 2 + SLOTS.SLOT_NO - 1, 100) + 1
WHERE NOT EXISTS (
    SELECT 1
    FROM PURCHASE_ORDER_LINES L
    WHERE L.PURCHASE_ORDER_ID = P.PURCHASE_ORDER_ID
      AND L.INVENTORY_ITEM_ID = I.INVENTORY_ITEM_ID
);

-- Update purchase order totals from their order lines.
UPDATE PURCHASE_ORDERS P
SET TOTAL_COST = (
    SELECT NVL(SUM(L.LINE_TOTAL), 0)
    FROM PURCHASE_ORDER_LINES L
    WHERE L.PURCHASE_ORDER_ID = P.PURCHASE_ORDER_ID
)
WHERE P.SUPPLIER_NAME_AT_ORDER LIKE 'DEMO - BeanTrack Supplier %';

-- 8. Create 300 demonstration stock movements.
INSERT INTO STOCK_MOVEMENTS (
    INVENTORY_ITEM_ID,
    MOVEMENT_TYPE,
    QUANTITY_CHANGED,
    MOVEMENT_DATE,
    REFERENCE_DESCRIPTION
)
WITH I AS (
    SELECT INVENTORY_ITEM_ID,
           ROW_NUMBER() OVER (ORDER BY INVENTORY_ITEM_ID) AS RN
    FROM INVENTORY_ITEMS
    WHERE ITEM_NAME LIKE 'DEMO - %'
),
N AS (
    SELECT LEVEL AS RN
    FROM DUAL
    CONNECT BY LEVEL <= 300
)
SELECT
    I.INVENTORY_ITEM_ID,
    CASE MOD(N.RN, 3)
        WHEN 0 THEN 'PURCHASE'
        WHEN 1 THEN 'SALE'
        ELSE 'ADJUSTMENT'
    END,
    CASE
        WHEN MOD(N.RN, 2) = 0 THEN 2.500
        ELSE -1.250
    END,
    DATE '2026-02-01' + MOD(N.RN, 180),
    'DEMO-BEANTRACK-STOCK-' || LPAD(N.RN, 3, '0')
FROM N
JOIN I
    ON I.RN = MOD(N.RN - 1, 100) + 1
WHERE NOT EXISTS (
    SELECT 1
    FROM STOCK_MOVEMENTS X
    WHERE X.REFERENCE_DESCRIPTION =
        'DEMO-BEANTRACK-STOCK-' || LPAD(N.RN, 3, '0')
);

-- 9. Create 100 demonstration waste records.
INSERT INTO WASTE_RECORDS (
    INVENTORY_ITEM_ID,
    QUANTITY_WASTED,
    WASTE_DATE,
    REASON,
    NOTES
)
WITH I AS (
    SELECT INVENTORY_ITEM_ID,
           ROW_NUMBER() OVER (ORDER BY INVENTORY_ITEM_ID) AS RN
    FROM INVENTORY_ITEMS
    WHERE ITEM_NAME LIKE 'DEMO - %'
),
N AS (
    SELECT LEVEL AS RN
    FROM DUAL
    CONNECT BY LEVEL <= 100
)
SELECT
    I.INVENTORY_ITEM_ID,
    0.250 + MOD(N.RN, 10) * 0.100,
    DATE '2026-03-01' + MOD(N.RN, 90),
    CASE MOD(N.RN, 4)
        WHEN 0 THEN 'Expired'
        WHEN 1 THEN 'Preparation loss'
        WHEN 2 THEN 'Spillage'
        ELSE 'Damaged packaging'
    END,
    'DEMO-BEANTRACK-WASTE-' || LPAD(N.RN, 3, '0')
FROM N
JOIN I
    ON I.RN = MOD(N.RN - 1, 100) + 1
WHERE NOT EXISTS (
    SELECT 1
    FROM WASTE_RECORDS X
    WHERE X.NOTES =
        'DEMO-BEANTRACK-WASTE-' || LPAD(N.RN, 3, '0')
);

COMMIT;

-- 10. Display demonstration data counts.
BEGIN
    DBMS_OUTPUT.PUT_LINE('-----------------------------------');
    DBMS_OUTPUT.PUT_LINE('BEANTRACK DEMONSTRATION DATA COUNTS');
    DBMS_OUTPUT.PUT_LINE('-----------------------------------');

    FOR R IN (
        SELECT 'INVENTORY_ITEMS' AS TABLE_NAME,
               COUNT(*) AS TOTAL
        FROM INVENTORY_ITEMS
        WHERE ITEM_NAME LIKE 'DEMO - %'

        UNION ALL

        SELECT 'SUPPLIERS', COUNT(*)
        FROM SUPPLIERS
        WHERE SUPPLIER_NAME LIKE 'DEMO - BeanTrack Supplier %'

        UNION ALL

        SELECT 'SUPPLIER_ITEMS', COUNT(*)
        FROM SUPPLIER_ITEMS X
        JOIN SUPPLIERS S ON S.SUPPLIER_ID = X.SUPPLIER_ID
        WHERE S.SUPPLIER_NAME LIKE 'DEMO - BeanTrack Supplier %'

        UNION ALL

        SELECT 'RECIPES', COUNT(*)
        FROM RECIPES R
        JOIN INVENTORY_ITEMS I
            ON I.INVENTORY_ITEM_ID = R.INVENTORY_ITEM_ID
        WHERE I.ITEM_NAME LIKE 'DEMO - %'

        UNION ALL

        SELECT 'PURCHASE_ORDERS', COUNT(*)
        FROM PURCHASE_ORDERS
        WHERE SUPPLIER_NAME_AT_ORDER LIKE 'DEMO - BeanTrack Supplier %'

        UNION ALL

        SELECT 'PURCHASE_ORDER_LINES', COUNT(*)
        FROM PURCHASE_ORDER_LINES L
        JOIN PURCHASE_ORDERS P
            ON P.PURCHASE_ORDER_ID = L.PURCHASE_ORDER_ID
        WHERE P.SUPPLIER_NAME_AT_ORDER LIKE 'DEMO - BeanTrack Supplier %'

        UNION ALL

        SELECT 'STOCK_MOVEMENTS', COUNT(*)
        FROM STOCK_MOVEMENTS
        WHERE REFERENCE_DESCRIPTION LIKE 'DEMO-BEANTRACK-STOCK-%'

        UNION ALL

        SELECT 'WASTE_RECORDS', COUNT(*)
        FROM WASTE_RECORDS
        WHERE NOTES LIKE 'DEMO-BEANTRACK-WASTE-%'
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(R.TABLE_NAME || ': ' || R.TOTAL);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('-----------------------------------');
    DBMS_OUTPUT.PUT_LINE('Demonstration data load completed.');
END;
/
