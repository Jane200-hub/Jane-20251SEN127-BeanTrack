# Phase I – Business Process Modeling

## 1. Selected Business Process

The selected process is **Cafe Inventory Management and Replenishment**.

This process describes how a cafe monitors its inventory, identifies shortages, requests new supplies, receives deliveries and updates stock records.

The purpose is to maintain accurate inventory information, reduce stock shortages and support daily cafe operations.

## 2. Main Actors and Responsibilities

| Actor | Responsibility |
|---|---|
| Cafe Manager | Supervises inventory and approves purchases. |
| Inventory Officer | Checks stock and identifies shortages. |
| Supplier | Provides requested products and ingredients. |
| Receiving Staff | Checks deliveries and confirms quantities. |
| Cashier | Records sales information. |
| Database System | Stores and retrieves operational information. |

## 3. Illustrative Business Process

1. The inventory officer checks available stock.
2. The system provides current inventory quantities.
3. The inventory officer identifies items requiring replenishment.
4. If stock is sufficient, normal operations continue.
5. If stock is insufficient, a purchase request is prepared.
6. The cafe manager reviews and approves the request.
7. The supplier delivers the requested items.
8. Receiving staff verify the delivered quantities.
9. The database records the purchase receipt and updates inventory.
10. Management can review updated inventory information.

## 4. Data-Generating Activities

| Activity | Data operation | Information |
|---|---|---|
| Check inventory | Retrieve | Item names and quantities |
| Prepare purchase request | Create | Requested items and quantities |
| Approve purchase | Update | Purchase status |
| Receive delivery | Create/Update | Receipt and inventory balance |
| Record waste | Create | Quantity and reason |
| Review inventory | Retrieve | Inventory and stock movement history |

## 5. Connection to BeanTrack Database Design

The process relates to the following database tables:

- `INVENTORY_ITEMS` – stores inventory information.
- `SUPPLIERS` – stores supplier details.
- `SUPPLIER_ITEMS` – connects suppliers with supplied items.
- `PURCHASE_ORDERS` – records purchases.
- `PURCHASE_ORDER_LINES` – records items in each purchase.
- `STOCK_MOVEMENTS` – records inventory changes.
- `WASTE_RECORDS` – records wasted inventory.

## 6. Learning Reflection

Business process modeling helps database designers understand how an organization operates before creating database tables. Identifying actors, activities, decisions and information flows helps ensure that the database supports actual operational requirements.

This reference explains the intended relationship between cafe inventory operations and the BeanTrack database structure. It is not evidence of an independently conducted business investigation or an assessed Phase I deliverable.
