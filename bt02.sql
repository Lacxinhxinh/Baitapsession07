CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    total_amount DECIMAL(10,2),
    order_date DATE
);
CREATE VIEW v_order_summary AS
SELECT
    c.full_name,
    o.total_amount,
    o.order_date
FROM orders o
JOIN customer c
    ON o.customer_id = c.customer_id;

SELECT * FROM v_order_summary;

UPDATE v_order_summary
SET total_amount = 500.00
WHERE full_name = 'Nguyen Van A'
  AND order_date = '2025-01-10';

CREATE VIEW v_monthly_sales AS
SELECT
    date_trunc('month', order_date)::date AS month,
    SUM(total_amount) AS total_sales
FROM orders
GROUP BY date_trunc('month', order_date);



	