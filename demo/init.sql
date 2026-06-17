CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(160)
);

CREATE TABLE orders (
  order_id INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
  order_status VARCHAR(30) NOT NULL CHECK (order_status IN ('pending', 'paid', 'completed', 'cancelled')),
  total_amount NUMERIC(10,2) NOT NULL CHECK (total_amount >= 0),
  ordered_at TIMESTAMP NOT NULL
);

CREATE TABLE payments (
  payment_id INTEGER PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(order_id),
  payment_status VARCHAR(30) NOT NULL CHECK (payment_status IN ('pending', 'confirmed', 'failed', 'refunded')),
  amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
  paid_at TIMESTAMP
);
