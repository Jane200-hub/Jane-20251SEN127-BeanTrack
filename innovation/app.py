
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


# ==================================================
# 1. PAGE CONFIGURATION
# ==================================================

st.set_page_config(
    page_title="BeanTrack | Cafe Management",
    page_icon="☕",
    layout="wide",
    initial_sidebar_state="expanded"
)


# ==================================================
# 2. CUSTOM DESIGN
# ==================================================

st.markdown("""
<style>

@import url('https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap');

.stApp {
    background-color: #F7F4EF;
    font-family: 'DM Sans', sans-serif;
}

[data-testid="stSidebar"] {
    background-color: #34231D;
}

[data-testid="stSidebar"] * {
    color: #F7F0E8 !important;
}

[data-testid="stSidebar"] [data-testid="stRadio"] label {
    padding: 8px;
    border-radius: 8px;
}

[data-testid="stSidebar"] [data-testid="stRadio"] label:hover {
    background-color: #594034;
}

h1, h2, h3 {
    color: #3F2B23 !important;
}

p, label {
    color: #59483F;
}

.main-title {
    background: linear-gradient(115deg, #3B2922, #76513C);
    padding: 30px;
    border-radius: 16px;
    margin-bottom: 25px;
    box-shadow: 0 5px 18px rgba(55, 35, 25, 0.10);
}

.main-title h1 {
    font-family: 'Playfair Display', serif;
    color: #FFFFFF !important;
    font-size: 34px;
    margin-bottom: 5px;
}

.main-title p {
    color: #F0E5DA !important;
    font-size: 14px;
    margin-bottom: 0;
}

.section-heading {
    color: #3F2B23;
    font-family: 'Playfair Display', serif;
    font-size: 24px;
    font-weight: 700;
    margin-top: 12px;
    margin-bottom: 14px;
}

.metric-card {
    background-color: #FFFFFF;
    border: 1px solid #E9DED4;
    border-radius: 14px;
    padding: 20px;
    min-height: 125px;
    box-shadow: 0 3px 12px rgba(65, 43, 31, 0.04);
}

.metric-label {
    color: #88766B;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 12px;
}

.metric-value {
    color: #3F2B23;
    font-size: 29px;
    font-weight: 700;
}

.metric-icon {
    font-size: 20px;
    margin-bottom: 8px;
}

.info-panel {
    background-color: #FFFFFF;
    border: 1px solid #E9DED4;
    border-radius: 14px;
    padding: 20px;
    margin-bottom: 16px;
}

.stButton button {
    background-color: #76513C;
    color: white !important;
    border-radius: 9px;
    border: none;
    min-height: 42px;
    font-weight: 600;
}

.stButton button:hover {
    background-color: #4A3025;
    color: white !important;
    border: none;
}

.stTextInput input,
.stNumberInput input,
.stSelectbox div[data-baseweb="select"],
.stTextArea textarea {
    background-color: #FFFFFF;
    border-radius: 8px;
}

[data-testid="stDataFrame"] {
    background-color: #FFFFFF;
    border-radius: 10px;
}

[data-testid="stTabs"] button {
    color: #4A3025 !important;
    font-weight: 600;
}

hr {
    border-color: #E6D9CF;
}

footer {
    visibility: hidden;
}

</style>
""", unsafe_allow_html=True)


# ==================================================
# 3. HEADER
# ==================================================

st.markdown("""
<div class="main-title">
    <h1>☕ BeanTrack</h1>
    <p>SMART CAFE OPERATIONS & INVENTORY MANAGEMENT</p>
    <p style="margin-top:12px;">
        Manage your cafe operations with better visibility and control.
    </p>
</div>
""", unsafe_allow_html=True)


# ==================================================
# 4. DATABASE CONNECTION
# ==================================================

connection_ok, connection_message = test_connection()

if connection_ok:
    st.sidebar.success("Oracle Database Connected")
    st.sidebar.caption(f"PDB: {connection_message}")
else:
    st.sidebar.error("Database connection failed")
    st.error("Unable to connect to the BeanTrack Oracle database.")
    st.code(str(connection_message))
    st.stop()


# ==================================================
# 5. LOAD DATABASE INFORMATION
# ==================================================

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

    pending_columns, pending_rows = get_pending_purchase_orders()

    pending_df = pd.DataFrame(
        pending_rows,
        columns=pending_columns
    )

    waste_count = get_total_waste_records()

except Exception as error:
    st.error("Unable to load information from Oracle.")
    st.exception(error)
    st.stop()


# ==================================================
# 6. CALCULATE SUMMARY INFORMATION
# ==================================================

total_inventory = len(inventory_df)

low_stock_count = len(low_stock_df)

if not inventory_df.empty:
    active_items = (
        inventory_df["STATUS"]
        .astype(str)
        .str.upper()
        .eq("ACTIVE")
        .sum()
    )
else:
    active_items = 0

pending_orders_count = len(pending_df)


# ==================================================
# 7. SIDEBAR NAVIGATION
# ==================================================

st.sidebar.markdown("""
<div style="padding: 15px 5px 25px 5px;">
    <h2 style="color:#F4E8DC !important;
    font-family:Georgia,serif;">☕ BeanTrack</h2>
    <p style="color:#CDB9A9 !important;
    font-size:12px;">CAFE MANAGEMENT SYSTEM</p>
</div>
""", unsafe_allow_html=True)

page = st.sidebar.radio(
    "MAIN MENU",
    [
        "Dashboard",
        "Stock Adjustment",
        "Waste Recording",
        "Purchase Receiving",
        "Inventory Records"
    ],
    label_visibility="visible"
)

st.sidebar.divider()

st.sidebar.markdown("""
<p style="font-size:12px;color:#CDB9A9 !important;">
    Database: Oracle 21c<br>
    Application: BeanTrack<br>
    Version: 1.0
</p>
""", unsafe_allow_html=True)


# ==================================================
# 8. DASHBOARD PAGE
# ==================================================

if page == "Dashboard":

    st.markdown(
        '<div class="section-heading">Dashboard Overview</div>',
        unsafe_allow_html=True
    )

    st.caption(
        "A quick overview of your cafe inventory and operations."
    )

    # SUMMARY CARDS

    col1, col2, col3, col4 = st.columns(4)

    metrics = [
        (col1, "TOTAL INVENTORY", total_inventory, "📦"),
        (col2, "LOW STOCK ITEMS", low_stock_count, "⚠️"),
        (col3, "ACTIVE ITEMS", active_items, "☕"),
        (col4, "WASTE RECORDS", waste_count, "♻️")
    ]

    for column, label, value, icon in metrics:

        with column:

            st.markdown(f"""
            <div class="metric-card">
                <div class="metric-icon">{icon}</div>
                <div class="metric-label">{label}</div>
                <div class="metric-value">{value:,}</div>
            </div>
            """, unsafe_allow_html=True)

    st.write("")

    # INVENTORY CHART AND ALERTS

    left_column, right_column = st.columns([1.6, 1])

    with left_column:

        st.markdown(
            '<div class="section-heading">Inventory Overview</div>',
            unsafe_allow_html=True
        )

        if not inventory_df.empty:

            chart_df = inventory_df[
                ["ITEM_NAME", "QUANTITY_ON_HAND"]
            ].copy()

            chart_df["QUANTITY_ON_HAND"] = pd.to_numeric(
                chart_df["QUANTITY_ON_HAND"],
                errors="coerce"
            )

            chart_df = chart_df.dropna()

            chart_df = chart_df.nlargest(
                10,
                "QUANTITY_ON_HAND"
            )

            chart_df = chart_df.set_index("ITEM_NAME")

            st.bar_chart(
                chart_df,
                height=300,
                color="#8B6248"
            )

            st.caption(
                "Showing up to 10 items with the highest stock quantities."
            )

        else:
            st.info("No inventory information available.")

    with right_column:

        st.markdown(
            '<div class="section-heading">Stock Alerts</div>',
            unsafe_allow_html=True
        )

        if low_stock_df.empty:

            st.success("All inventory items are above their reorder levels.")

            st.markdown("""
            <div class="info-panel">
                <h3 style="color:#4B6B50 !important;">✓ Inventory Healthy</h3>
                <p>No items currently require replenishment.</p>
            </div>
            """, unsafe_allow_html=True)

        else:

            st.warning(
                f"{low_stock_count} item(s) require replenishment."
            )

            st.dataframe(
                low_stock_df,
                use_container_width=True,
                hide_index=True
            )

        st.markdown(
            '<div class="section-heading">Purchase Orders</div>',
            unsafe_allow_html=True
        )

        st.metric(
            "Orders awaiting receipt",
            pending_orders_count
        )

    # RECENT INVENTORY RECORDS

    st.divider()

    st.markdown(
        '<div class="section-heading">Inventory Summary</div>',
        unsafe_allow_html=True
    )

    if not inventory_df.empty:

        st.dataframe(
            inventory_df.head(10),
            use_container_width=True,
            hide_index=True
        )

        st.caption("Showing the first 10 inventory records.")

    else:

        st.info("There are no inventory records to display.")


# ==================================================
# 9. STOCK ADJUSTMENT PAGE
# ==================================================

elif page == "Stock Adjustment":

    st.markdown(
        '<div class="section-heading">Stock Adjustment</div>',
        unsafe_allow_html=True
    )

    st.write(
        "Update available inventory using the Oracle stock adjustment procedure."
    )

    if inventory_df.empty:

        st.info("No inventory items are available.")

    else:

        item_options = {
            f"{row['INVENTORY_ITEM_ID']} - {row['ITEM_NAME']}":
            int(row["INVENTORY_ITEM_ID"])
            for _, row in inventory_df.iterrows()
        }

        st.markdown('<div class="info-panel">', unsafe_allow_html=True)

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
                "Reason for Adjustment",
                placeholder="Example: Stock correction"
            )

            submitted = st.form_submit_button(
                "Save Stock Adjustment",
                use_container_width=True
            )

            if submitted:

                if quantity_change == 0:

                    st.error("Quantity change cannot be zero.")

                elif not reference.strip():

                    st.error("Please provide a reason.")

                else:

                    try:

                        item_id = item_options[selected_item]

                        new_balance = adjust_stock(
                            item_id,
                            quantity_change,
                            reference.strip()
                        )

                        st.success(
                            f"Stock updated successfully. "
                            f"New balance: {new_balance}"
                        )

                        st.rerun()

                    except Exception as error:

                        st.error("Stock adjustment failed.")
                        st.exception(error)

        st.markdown('</div>', unsafe_allow_html=True)


# ==================================================
# 10. WASTE RECORDING PAGE
# ==================================================

elif page == "Waste Recording":

    st.markdown(
        '<div class="section-heading">Waste Management</div>',
        unsafe_allow_html=True
    )

    st.write(
        "Record wasted inventory and update stock through Oracle PL/SQL."
    )

    if inventory_df.empty:

        st.info("No inventory items are available.")

    else:

        item_options = {
            f"{row['INVENTORY_ITEM_ID']} - {row['ITEM_NAME']}":
            int(row["INVENTORY_ITEM_ID"])
            for _, row in inventory_df.iterrows()
        }

        with st.form("waste_recording_form"):

            selected_item = st.selectbox(
                "Select Inventory Item",
                list(item_options.keys())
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
                placeholder="Enter additional details"
            )

            submitted = st.form_submit_button(
                "Record Waste",
                use_container_width=True
            )

            if submitted:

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


# ==================================================
# 11. PURCHASE RECEIVING PAGE
# ==================================================

elif page == "Purchase Receiving":

    st.markdown(
        '<div class="section-heading">Purchase Receiving</div>',
        unsafe_allow_html=True
    )

    st.write(
        "Receive supplier deliveries and update inventory."
    )

    if pending_df.empty:

        st.success("There are currently no pending purchase orders.")

    else:

        st.markdown(
            '<div class="section-heading">Pending Deliveries</div>',
            unsafe_allow_html=True
        )

        st.dataframe(
            pending_df,
            use_container_width=True,
            hide_index=True
        )

        order_options = [
            int(order_id)
            for order_id in pending_df["PURCHASE_ORDER_ID"]
        ]

        with st.form("purchase_receiving_form"):

            selected_order = st.selectbox(
                "Select Purchase Order",
                order_options
            )

            submitted = st.form_submit_button(
                "Receive Purchase Order",
                use_container_width=True
            )

            if submitted:

                try:

                    lines_processed = receive_purchase(
                        selected_order
                    )

                    st.success(
                        f"Purchase order {selected_order} received. "
                        f"Lines processed: {lines_processed}"
                    )

                    st.rerun()

                except Exception as error:

                    st.error("Purchase receiving failed.")
                    st.exception(error)


# ==================================================
# 12. INVENTORY RECORDS PAGE
# ==================================================

elif page == "Inventory Records":

    st.markdown(
        '<div class="section-heading">Inventory Management</div>',
        unsafe_allow_html=True
    )

    st.write(
        "Search and review your available cafe inventory."
    )

    if inventory_df.empty:

        st.info("No inventory records found.")

    else:

        search_text = st.text_input(
            "Search Inventory Items",
            placeholder="Search by item name..."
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
            f"Showing {len(filtered_df)} of {total_inventory} records."
        )


# ==================================================
# 13. FOOTER
# ==================================================

st.divider()

st.markdown("""
<div style="text-align:center;padding:12px;">
    <p style="color:#8A766A;font-size:12px;">
        ☕ BeanTrack | Smart Cafe Operations and Inventory Management
    </p>
    <p style="color:#A18E82;font-size:11px;">
        Powered by Python Streamlit and Oracle Database 21c
    </p>
</div>
""", unsafe_allow_html=True)
