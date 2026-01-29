CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    order_amount DECIMAL(10,2),
    order_date DATE,
    status VARCHAR(20)
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category VARCHAR(50)
);

CREATE TABLE order_detail (
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES product(product_id),
    quantity INT
);
--1
CREATE VIEW v_revenue_by_region AS
SELECT
    c.region,
    SUM(o.order_amount) AS total_revenue
FROM orders o
JOIN customer c
    ON o.customer_id = c.customer_id
GROUP BY c.region;

SELECT *
FROM v_revenue_by_region
ORDER BY total_revenue DESC
LIMIT 3;
--2
CREATE VIEW v_monthly_sales AS
SELECT
    o.order_id,
    o.order_date,
    o.order_amount,
    o.status
FROM orders o;

UPDATE v_monthly_sales
SET status = 'Completed'
WHERE order_id = 101;

CREATE OR REPLACE VIEW v_monthly_sales AS
SELECT
    o.order_id,
    o.order_date,
    o.order_amount,
    o.status
FROM orders o
WHERE o.order_date >= date_trunc('month', CURRENT_DATE)
WITH CHECK OPTION;