TRUNCATE TABLE payments, orders, customers RESTART IDENTITY CASCADE;

INSERT INTO customers (customer_id, full_name, email) VALUES
  (1, 'Ana Lopez', 'ana.lopez@example.com'),
  (2, 'Bruno Diaz', 'bruno.diaz@example.com'),
  (3, 'Carla Mena', 'carla.mena@example.com');

INSERT INTO orders (order_id, customer_id, order_status, total_amount, ordered_at) VALUES
  (1001, 1, 'pending', 1299.00, '2026-06-16 09:10:00'),
  (1002, 2, 'paid', 799.00, '2026-06-16 10:20:00'),
  (1003, 3, 'completed', 459.00, '2026-06-16 11:35:00');

INSERT INTO payments (payment_id, order_id, payment_status, amount, paid_at) VALUES
  (501, 1001, 'pending', 1299.00, NULL),
  (502, 1002, 'confirmed', 799.00, '2026-06-16 10:25:00'),
  (503, 1003, 'confirmed', 459.00, '2026-06-16 11:40:00');
