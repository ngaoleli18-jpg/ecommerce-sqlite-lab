-- ============================================================
-- E-Commerce SQLite Lab - Business Analytics & Reporting View
-- ============================================================

SELECT
method,
COUNT(*) AS paid_transactions,
SUM(amount_kes) AS total_revenue_kes,
ROUND(AVG(amount_kes), 2) AS avg_payment_kes
FROM payments
WHERE status = 'Paid'
GROUP BY method
ORDER BY total_revenue_kes DESC;

SELECT
p.sku,
p.name,
p.category,
SUM(oi.quantity) AS units_sold,
SUM(oi.quantity * oi.unit_price_kes) AS gross_revenue_kes
FROM order_items oi
JOIN orders o   ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY p.product_id, p.sku, p.name, p.category
ORDER BY gross_revenue_kes DESC;

SELECT
u.full_name,
u.city,
COUNT(o.order_id) AS completed_orders,
SUM(p.amount_kes) AS lifetime_spend_kes,
ROUND(AVG(p.amount_kes), 2) AS avg_order_value_kes
FROM users u
JOIN orders o   ON u.user_id = o.user_id
JOIN payments p ON o.order_id = p.order_id
WHERE o.status = 'Completed' AND p.status = 'Paid'
GROUP BY u.user_id, u.full_name, u.city
ORDER BY lifetime_spend_kes DESC;

SELECT
strftime('%Y-%m', o.order_date) AS sales_month,
COUNT(o.order_id) AS paid_orders, 
SUM(p.amount_kes) AS monthly_revenue_kes
FROM orders o
JOIN payments p ON o.order_id = p.order_id
WHERE p.status = 'Paid'
GROUP BY sales_month
ORDER BY sales_month ASC;

SELECT
sku,
name,
category,
stock_qty,
price_kes
FROM products
WHERE stock_qty < 5
ORDER BY stock_qty ASC;

SELECT
p.sku,
p.name,
p.category,
p.stock_qty,
p.price_kes
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL
ORDER BY p.sku;

DROP VIEW IF EXISTS vw_order_summary;

CREATE VIEW vw_order_summary AS
SELECT
o.order_id,
o.order_date,
u.full_name AS customer,
u.city,
o.status AS order_status,
SUM(oi.quantity) AS total_items,
SUM(oi.quantity * oi.unit_price_kes) AS gross_kes,
o.discount_kes,
p.amount_kes AS net_paid_kes,
p.method AS payment_method,
p.status AS payment_status
FROM orders o
JOIN users u         ON o.user_id = u.user_id
JOIN order_items oi   ON o.order_id = oi.order_id
LEFT JOIN payments p ON o.order_id = p.order_id
GROUP BY
o.order_id, o.order_date, u.full_name, u.city,
o.status, o.discount_kes, p.amount_kes, p.method, p.status;

SELECT * FROM vw_order_summary ORDER BY order_id;