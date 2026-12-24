PRAGMA foreign_keys = ON;

DELETE FROM payments;
DELETE FROM order_items;
DELETE FROM orders;
DELETE FROM products;
DELETE FROM users;
DELETE FROM sqlite_sequence;

INSERT INTO users (full_name, email, phone, city, role) VALUES
('Amina Bakari',   'amina.bakari@example.co.ke',   '+254712345001', 'Mombasa', 'customer'),
('Kevin Ochieng',  'kevin.ochieng@example.co.ke',  '+254712345002', 'Nairobi', 'customer'),
('Faith Wanjiku',  'faith.wanjiku@example.co.ke',  '+254712345003', 'Nakuru',  'customer'),
('Brian Kiprop',   'brian.kiprop@example.co.ke',   '+254712345004', 'Eldoret', 'customer'),
('Zainab Omar',    'zainab.omar@example.co.ke',    '+254712345005', 'Mombasa', 'customer'),
('David Mutua',    'david.mutua@example.co.ke',    '+254712345006', 'Nairobi', 'customer'),
('Mercy Atieno',   'mercy.atieno@example.co.ke',   '+254712345007', 'Kisumu',  'customer'),
('Salim Hassan',   'salim.admin@example.co.ke',    '+254712345008', 'Mombasa', 'admin');

INSERT INTO products (sku, name, category, price_kes, stock_qty) VALUES
('SKU-101', 'Mechanical Keyboard (RGB)',   'Peripherals', 6500,  12),
('SKU-102', 'Wireless Ergonomic Mouse',    'Peripherals', 2400,  25),
('SKU-103', '27-inch IPS Monitor',         'Electronics', 28500, 3),
('SKU-104', 'USB-C 7-in-1 Hub',            'Accessories', 3200,  18),
('SKU-105', 'Noise-Cancelling Headphones', 'Audio',       11500, 4),
('SKU-106', 'Laptop Cooling Pad',          'Accessories', 2800,  15),
('SKU-107', '1TB NVMe External SSD',       'Electronics', 14000, 2),
('SKU-108', '1080p HD Webcam',             'Peripherals', 4500,  10),
('SKU-109', 'Bluetooth Desk Speaker',      'Audio',       5200,  9),
('SKU-110', 'Aluminium Laptop Stand',      'Accessories', 3600,  14);

INSERT INTO orders (user_id, order_date, status, discount_kes) VALUES
(1, '2026-10-05 10:15:00', 'Completed', 500),
(2, '2026-10-14 14:30:00', 'Completed', 1000),
(3, '2026-10-22 09:45:00', 'Completed', 0),
(4, '2026-11-03 16:20:00', 'Cancelled', 0),
(1, '2026-11-11 11:05:00', 'Completed', 500),
(5, '2026-11-19 15:40:00', 'Completed', 0),
(6, '2026-11-27 18:10:00', 'Completed', 1500),
(2, '2026-12-04 08:50:00', 'Completed', 0),
(7, '2026-12-12 13:25:00', 'Pending',   0),
(1, '2026-12-18 17:00:00', 'Completed', 300);

INSERT INTO order_items (order_id, product_id, quantity, unit_price_kes) VALUES
(1, 1, 1, 6500),
(1, 2, 1, 2400),
(2, 3, 1, 28500),
(2, 4, 1, 3200),
(3, 5, 1, 11500),
(4, 7, 1, 14000),
(5, 7, 1, 14000),
(5, 6, 1, 2800),
(6, 2, 2, 2400),
(6, 4, 1, 3200),
(7, 3, 1, 28500),
(7, 8, 1, 4500),
(8, 1, 2, 6500),
(8, 5, 1, 11500),
(9, 6, 2, 2800),
(9, 8, 1, 4500),
(10, 4, 2, 3200),
(10, 2, 1, 2400);

INSERT INTO payments (order_id, method, amount_kes, status, transaction_ref, paid_at) VALUES
(1,  'M-Pesa',           8400,  'Paid',    'MPESA-OCT001', '2026-10-05 10:17:00'),
(2,  'Card',             30700, 'Paid',    'CARD-OCT002',  '2026-10-14 14:31:00'),
(3,  'M-Pesa',           11500, 'Paid',    'MPESA-OCT003', '2026-10-22 09:47:00'),
(4,  'Card',             14000, 'Failed',  'CARD-NOV004',  NULL),
(5,  'M-Pesa',           16300, 'Paid',    'MPESA-NOV005', '2026-11-11 11:06:00'),
(6,  'Cash on Delivery', 8000,  'Paid',    'COD-NOV006',   '2026-11-21 13:00:00'),
(7,  'Card',             31500, 'Paid',    'CARD-NOV007',  '2026-11-27 18:12:00'),
(8,  'M-Pesa',           24500, 'Paid',    'MPESA-DEC008', '2026-12-04 08:52:00'),
(9,  'Cash on Delivery', 10100, 'Pending', 'COD-DEC009',   NULL),
(10, 'M-Pesa',           8500,  'Paid',    'MPESA-DEC010', '2026-12-18 17:02:00');