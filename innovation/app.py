
import streamlit as st
import pandas as pd

from db_connection import (
    test_connection,
    get_inventory,
    adjust_stock,
    record_waste,
    get_total_waste_records,
    get_pending_purchase_orders,
    receive_purchase,
    get_low_stock_items
)


# --------------------------------------------------
# PAGE CONFIGURATION
# --------------------------------------------------

st.set_page_config(
    page_title="BeanTrack | Cafe Management",
    page_icon="☕",
    layout="wide"
)


# --------------------------------------------------
# CUSTOM STYLING
# --------------------------------------------------

st.markdown("""
<style>
    .stApp {
        background-color: #f7f3ef;
    }

    h1, h2, h3, h4 {
        color: #4b2e24 !important;
    }

    p, label, span, div {
        color: inherit;
    }

    .main-title {
        background-color: #4b2e24;
        padding: 28px;
        border-radius: 12px;
        color: white !important;
        margin-bottom: 20px;
    }

    .main-title h1 {
        color: white !important;
        margin-bottom: 8px;
    }

    .main-title p {
        color: #f5e9df !important;
    }

    .metric-card {
        background-color: white;
        padding: 20px;
        border-radius: 12px;
        border: 1px solid #e4d5ca;
        text-align: center;
        min-height: 115px;
    }

    .metric-card h3 {
        color: #795548 !important;
        font-size: 15px;
        margin-bottom: 10px;
    }

    .metric-card h2 {
        color: #4b2e24 !important;
        font-size: 28px;
        margin: 0;
    }

    .stButton button {
        background-color: #6f4e37;
        color: white !important;
        border-radius: 7px;
        border: none;
        font-weight: bold;
    }

    .stButton button:hover {
        background-color: #4b2e24;
        color: white !important;
    }

    [data-testid="stTabs"] button {
        color: #4b2e24 !important;
        font-weight: 600;
    }

    [data-testid="stDataFrame"] {
        background-color: white;
    }

    [data-testid="stAlert"] {
        border-radius: 8px;
    }
</style>
""", unsafe_allow_html=True)


# --------------------------------------------------
# PAGE HEADER
# --------------------------------------------------

st.markdown("""
<div class="main-title">
    <h1>☕ BeanTrack</h1>
    <p>Smart Cafe Operations and Inventory Management System</p>
    <p>Manage stock, monitor waste and receive supplier deliveries.</p>
</div>
""", unsafe_allow_html=True)


# --------------------------------------------------
# DATABASE CONNECTION
# --------------------------------------------------

connection_ok, connection_message = test_connection()

if connection_ok:
    st.success(
        f"Oracle Database Connected | PDB: {connection_message}"
    )
else:
    st.error("Unable to connect to the Oracle database.")
    st.code(str(connection_message))
    st.stop()


# --------------------------------------------------
# LOAD DASHBOARD DATA
# --------------------------------------------------

try:
    inventory_columns, inventory_rows = get_inventory()

    inventory_df = pd.DataFrame(
        inventory_rows,
        columns=inventory_columns
    )

    low_stock_columns, low_stock_rows = get_low_stock_items()

    low_stock_df = pd.DataFrame(
        low_stock_rows,
        columns=low_stock_columns
    )

    low_stock_count = len(low_stock_rows)

    waste_count = get_total_waste_records()

    pending_columns, pending_rows = get_pending_purchase_orders()

    pending_df = pd.DataFrame(
        pending_rows,
        columns=pending_columns
    )

except Exception as error:
    st.error("Could not retrieve dashboard information.")
    st.exception(error)
    st.stop()


# --------------------------------------------------
# INVENTORY SUMMARY
# --------------------------------------------------

total_inventory = len(inventory_rows)

if not inventory_df.empty and "STATUS" in inventory_df.columns:
    active_items = (
        inventory_df["STATUS"].astype(str).str.upper() == "ACTIVE"
    ).sum()
else:
    active_items = 0


st.subheader("Dashboard Overview")

col1, col2, col3, col4 = st.columns(4)

with col1:
    st.markdown(f"""
    <div class="metric-card">
        <h3>Total Inventory Items</h3>
        <h2>{total_inventory}</h2>
    </div>
    """, unsafe_allow_html=True)

with col2:
    st.markdown(f"""
    <div class="metric-card">
        <h3>Low Stock Items</h3>
        <h2>{low_stock_count}</h2>
    </div>
    """, unsafe_allow_html=True)

with col3:
    st.markdown(f"""
    <div class="metric-card">
        <h3>Active Items</h3>
        <h2>{active_items}</h2>
    </div>
    """, unsafe_allow_html=True)

with col4:
    st.markdown(f"""
    <div class="metric-card">
        <h3>Total Waste Records</h3>
        <h2>{waste_count}</h2>
    </div>
    """, unsafe_allow_html=True)


# --------------------------------------------------
# LOW-STOCK MONITORING
# --------------------------------------------------

st.divider()
st.subheader("⚠️ Low-Stock Monitoring")

st.write(
    "Items whose available quantity has reached or fallen "
    "below their reorder levels."
)

if low_stock_df.empty:
    st.success("No items currently require replenishment.")
else:
    st.warning(
        f"{low_stock_count} inventory item(s) require attention."
    )

    st.dataframe(
        low_stock_df,
        use_container_width=True,
        hide_index=True
    )


# --------------------------------------------------
# APPLICATION TABS
# --------------------------------------------------

tab1, tab2, tab3, tab4 = st.tabs([
    "Stock Adjustment",
    "Waste Recording",
    "Purchase Receiving",
    "Inventory Records"
])


# --------------------------------------------------
# TAB 1: STOCK ADJUSTMENT
# --------------------------------------------------

with tab1:

    st.subheader("Stock Adjustment")

    st.write(
        "Increase or decrease inventory through the "
        "Oracle stock adjustment procedure."
    )

    if inventory_df.empty:
        st.info("No inventory records available.")
    else:

        item_options = {
            f"{row['INVENTORY_ITEM_ID']} - {row['ITEM_NAME']}":
            int(row["INVENTORY_ITEM_ID"])
            for _, row in inventory_df.iterrows()
        }

        with st.form("stock_adjustment_form"):

            selected_item = st.selectbox(
                "Select Inventory Item",
                list(item_options.keys())
            )

            quantity_change = st.number_input(
                "Quantity Change",
                value=1.0,
                step=1.0,
                format="%.3f"
            )

            reference = st.text_input(
                "Reason / Reference",
                placeholder="Enter reason for adjustment"
            )

            stock_submit = st.form_submit_button(
                "Adjust Stock",
                use_container_width=True
            )

            if stock_submit:

                if quantity_change == 0:
                    st.error("Quantity change cannot be zero.")

                elif not reference.strip():
                    st.error("Please provide a reason or reference.")

                else:
                    try:
                        item_id = item_options[selected_item]

                        new_balance = adjust_stock(
                            item_id,
                            quantity_change,
                            reference.strip()
                        )

                        st.success(
                            f"Stock adjusted successfully. "
                            f"New balance: {new_balance}"
                        )

                        st.rerun()

                    except Exception as error:
                        st.error("Stock adjustment failed.")
                        st.exception(error)


# --------------------------------------------------
# TAB 2: WASTE RECORDING
# --------------------------------------------------

with tab2:

    st.subheader("Waste Recording")

    st.write(
        "Record damaged, expired or otherwise wasted inventory."
    )

    if inventory_df.empty:
        st.info("No inventory records available.")
    else:

        item_options = {
            f"{row['INVENTORY_ITEM_ID']} - {row['ITEM_NAME']}":
            int(row["INVENTORY_ITEM_ID"])
            for _, row in inventory_df.iterrows()
        }

        with st.form("waste_recording_form"):

            selected_item = st.selectbox(
                "Select Inventory Item",
                list(item_options.keys()),
                key="waste_item"
            )

            quantity_wasted = st.number_input(
                "Quantity Wasted",
                min_value=0.001,
                value=1.0,
                step=1.0,
                format="%.3f"
            )

            reason = st.selectbox(
                "Waste Reason",
                [
                    "Expired",
                    "Damaged",
                    "Spillage",
                    "Preparation Waste",
                    "Other"
                ]
            )

            notes = st.text_area(
                "Additional Notes",
                placeholder="Enter additional details if necessary"
            )

            waste_submit = st.form_submit_button(
                "Record Waste",
                use_container_width=True
            )

            if waste_submit:

                try:
                    item_id = item_options[selected_item]

                    new_balance = record_waste(
                        item_id,
                        quantity_wasted,
                        reason,
                        notes.strip()
                    )

                    st.success(
                        f"Waste recorded successfully. "
                        f"Remaining stock: {new_balance}"
                    )

                    st.rerun()

                except Exception as error:
                    st.error("Waste recording failed.")
                    st.exception(error)


# --------------------------------------------------
# TAB 3: PURCHASE RECEIVING
# --------------------------------------------------

with tab3:

    st.subheader("Purchase Receiving")

    st.write(
        "Receive supplier deliveries and update inventory "
        "through the Oracle purchase receiving procedure."
    )

    if pending_df.empty:

        st.info("There are currently no purchase orders awaiting receipt.")

    else:

        st.write("Purchase Orders Awaiting Receipt")

        st.dataframe(
            pending_df,
            use_container_width=True,
            hide_index=True
        )

        if "PURCHASE_ORDER_ID" in pending_df.columns:

            order_options = [
                int(order_id)
                for order_id in pending_df["PURCHASE_ORDER_ID"]
            ]

            with st.form("purchase_receiving_form"):

                selected_order = st.selectbox(
                    "Select Purchase Order",
                    order_options
                )

                receive_submit = st.form_submit_button(
                    "Receive Purchase Order",
                    use_container_width=True
                )

                if receive_submit:

                    try:
                        lines_processed = receive_purchase(
                            selected_order
                        )

                        st.success(
                            f"Purchase order {selected_order} "
                            f"received successfully. "
                            f"Lines processed: {lines_processed}"
                        )

                        st.rerun()

                    except Exception as error:
                        st.error("Purchase receiving failed.")
                        st.exception(error)


# --------------------------------------------------
# TAB 4: INVENTORY RECORDS
# --------------------------------------------------

with tab4:

    st.subheader("Inventory Records")

    st.write("Search and view available inventory items.")

    if inventory_df.empty:

        st.info("No inventory records found.")

    else:

        search_text = st.text_input(
            "Search Inventory",
            placeholder="Enter an item name"
        )

        filtered_df = inventory_df.copy()

        if search_text.strip():

            filtered_df = filtered_df[
                filtered_df["ITEM_NAME"]
                .astype(str)
                .str.contains(
                    search_text.strip(),
                    case=False,
                    na=False
                )
            ]

        st.dataframe(
            filtered_df,
            use_container_width=True,
            hide_index=True
        )

        st.caption(
            f"Displaying {len(filtered_df)} of "
            f"{total_inventory} inventory items."
        )


# --------------------------------------------------
# FOOTER
# --------------------------------------------------

st.divider()

st.caption(
    "BeanTrack | Smart Cafe Operations and Inventory "
    "Management System | Oracle Database"
)
