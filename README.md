 # E-Commerce SQLite Database & Analytics Lab

A hands-on relational database lab built with **SQLite**, modeling a Kenyan e-commerce store (KES pricing, M-Pesa / Card / Cash on Delivery payments) with enforced data integrity constraints, sample transactions, business analytics queries, and a reusable reporting view.

## Database Schema

All scripts enforce referential integrity with `PRAGMA foreign_keys = ON;`.

| Table | Purpose | Key Constraints |
| :--- | :--- | :--- |
| `users` | Customers and admins across Kenyan cities | `PRIMARY KEY`, `UNIQUE(email)`, `CHECK(role)` |
| `products` | Product catalog with KES pricing and inventory | `PRIMARY KEY`, `UNIQUE(sku)`, `CHECK(price_kes >= 0)`, `CHECK(stock_qty >= 0)` |
| `orders` | Customer orders with status and discounts | `FOREIGN KEY(user_id) ON DELETE RESTRICT`, `CHECK(status)` |
| `order_items` | Line-item junction table (`orders` ↔ `products`) | `FOREIGN KEY(order_id) ON DELETE CASCADE`, `CHECK(quantity > 0)` |
| `payments` | One-to-one order payment records | `UNIQUE(order_id)`, `UNIQUE(transaction_ref)`, `CHECK(method)` |

Performance indexes are configured on all foreign-key lookup columns (`orders.user_id`, `order_items.order_id`, `order_items.product_id`, and `payments.order_id`).

## Project Files

- `01_schema.sql` — Drops/recreates all five tables, constraints, and indexes.
- `02_seed_data.sql` — Populates 8 users, 10 products, 10 multi-item orders (Oct–Dec 2026), 18 order items, and 10 payment records.
- `03_analytics_queries.sql` — Runs 6 business intelligence reports and builds the `vw_order_summary` reporting view.

## How to Build & Run

### PowerShell (Windows)
```powershell
Get-Content 01_schema.sql | sqlite3 ecommerce.db
Get-Content 02_seed_data.sql | sqlite3 ecommerce.db
Get-Content 03_analytics_queries.sql | sqlite3 -box ecommerce.db