
import streamlit as st
import oracledb


def get_connection():
    """Connect to the BeanTrack Oracle database."""

    connection = oracledb.connect(
        user=st.secrets["oracle"]["user"],
        password=st.secrets["oracle"]["password"],
        dsn=st.secrets["oracle"]["dsn"]
    )

    return connection


def test_connection():
    """Check whether the Oracle connection works."""

    connection = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        cursor.execute("SELECT SYS_CONTEXT('USERENV', 'CON_NAME') FROM DUAL")
        pdb_name = cursor.fetchone()[0]

        cursor.close()

        return True, pdb_name

    except Exception as error:
        return False, str(error)

    finally:
        if connection:
            connection.close()

def get_inventory():
    """Retrieve inventory records from Oracle."""

    connection = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        cursor.execute("""
            SELECT
                INVENTORY_ITEM_ID,
                ITEM_NAME,
                UNIT_OF_MEASURE,
                QUANTITY_ON_HAND,
                REORDER_LEVEL,
                STATUS
            FROM INVENTORY_ITEMS
            ORDER BY ITEM_NAME
        """)

        columns = [column[0] for column in cursor.description]
        rows = cursor.fetchall()

        cursor.close()

        return columns, rows

    finally:
        if connection:
            connection.close()

def adjust_stock(item_id, quantity_change, reference):
    """Adjust inventory using the Oracle PL/SQL procedure."""

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        new_balance = cursor.var(oracledb.DB_TYPE_NUMBER)

        cursor.callproc(
            "PR_ADJUST_STOCK",
            [
                item_id,
                quantity_change,
                reference,
                new_balance
            ]
        )

        connection.commit()

        return float(new_balance.getvalue())

    except Exception:
        if connection:
            connection.rollback()
        raise

    finally:
        if cursor:
            cursor.close()
        if connection:
            connection.close()

def record_waste(item_id, quantity_wasted, reason, notes):
    """Record inventory waste using the Oracle PL/SQL procedure."""

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        new_balance = cursor.var(oracledb.DB_TYPE_NUMBER)

        cursor.callproc(
            "PR_RECORD_WASTE",
            [
                item_id,
                quantity_wasted,
                reason,
                notes,
                new_balance
            ]
        )

        connection.commit()

        return float(new_balance.getvalue())

    except Exception:
        if connection:
            connection.rollback()
        raise

    finally:
        if cursor:
            cursor.close()

        if connection:
            connection.close()


def get_total_waste_records():
    """Retrieve the total number of recorded waste transactions."""

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        cursor.execute("""
            SELECT COUNT(*)
            FROM WASTE_RECORDS
        """)

        return cursor.fetchone()[0]

    finally:
        if cursor:
            cursor.close()

        if connection:
            connection.close()

def get_pending_purchase_orders():
    """Retrieve purchase orders that are awaiting receipt."""

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        cursor.execute("""
            SELECT
                PURCHASE_ORDER_ID,
                SUPPLIER_NAME_AT_ORDER,
                ORDER_DATE,
                EXPECTED_DELIVERY_DATE,
                TOTAL_COST,
                STATUS
            FROM PURCHASE_ORDERS
            WHERE STATUS <> 'RECEIVED'
            ORDER BY PURCHASE_ORDER_ID
        """)

        columns = [column[0] for column in cursor.description]
        rows = cursor.fetchall()

        return columns, rows

    finally:
        if cursor:
            cursor.close()
        if connection:
            connection.close()


def receive_purchase(purchase_order_id):
    """Receive a purchase order using the Oracle PL/SQL procedure."""

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        lines_processed = cursor.var(oracledb.DB_TYPE_NUMBER)

        cursor.callproc(
            "PR_RECEIVE_PURCHASE",
            [
                purchase_order_id,
                lines_processed
            ]
        )

        connection.commit()

        return int(lines_processed.getvalue())

    except Exception:
        if connection:
            connection.rollback()
        raise

    finally:
        if cursor:
            cursor.close()
        if connection:
            connection.close()
def get_low_stock_items():
    """Retrieve inventory items requiring replenishment."""

    connection = None
    cursor = None

    try:
        connection = get_connection()
        cursor = connection.cursor()

        cursor.execute("""
            SELECT
                INVENTORY_ITEM_ID,
                ITEM_NAME,
                UNIT_OF_MEASURE,
                QUANTITY_ON_HAND,
                REORDER_LEVEL,
                STATUS
            FROM INVENTORY_ITEMS
            WHERE QUANTITY_ON_HAND <= REORDER_LEVEL
            ORDER BY ITEM_NAME
        """)

        columns = [column[0] for column in cursor.description]
        rows = cursor.fetchall()

        return columns, rows

    finally:
        if cursor:
            cursor.close()

        if connection:
            connection.close()
