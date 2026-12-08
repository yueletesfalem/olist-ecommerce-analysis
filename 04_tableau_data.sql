-- Olist E-Commerce Sales & Operational Performance Analysis
-- Prepare four separate Tableau data sources at their appropriate grains.

-- 1. Sales data: one row per order item.
CREATE OR REPLACE VIEW tableau_sales AS
SELECT
    oi.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.price,
    oi.freight_value,
    o.order_purchase_timestamp,
    o.order_status,
    c.customer_city,
    c.customer_state,
    COALESCE(t.product_category_name_english, p.product_category_name, 'Unknown') AS product_category
FROM order_items AS oi
JOIN orders AS o ON oi.order_id = o.order_id
JOIN customers AS c ON o.customer_id = c.customer_id
JOIN products AS p ON oi.product_id = p.product_id
LEFT JOIN product_category_translation AS t
    ON p.product_category_name = t.product_category_name;

-- 2. Order data: one row per order, including all order statuses.
CREATE OR REPLACE VIEW tableau_orders AS
SELECT
    o.order_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,
    o.order_purchase_timestamp,
    o.order_status
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id;

-- 3. Delivery data: completed deliveries with a recorded delivery date.
CREATE OR REPLACE VIEW tableau_delivery AS
SELECT
    o.order_id,
    c.customer_state,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    EXTRACT(EPOCH FROM (o.order_delivered_customer_date - o.order_purchase_timestamp)) / 86400 AS delivery_days,
    CASE
        WHEN o.order_delivered_customer_date::date <= o.order_estimated_delivery_date::date
            THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL;

-- 4. Review data: one row per review; delivery comparison uses calendar dates.
CREATE OR REPLACE VIEW tableau_reviews AS
SELECT
    r.review_id,
    r.order_id,
    r.review_score,
    o.order_purchase_timestamp,
    o.order_status,
    CASE
        WHEN o.order_status <> 'delivered' OR o.order_delivered_customer_date IS NULL
            THEN 'Not Applicable'
        WHEN o.order_delivered_customer_date::date <= o.order_estimated_delivery_date::date
            THEN 'On Time'
        ELSE 'Late'
    END AS delivery_status
FROM order_reviews AS r
JOIN orders AS o ON r.order_id = o.order_id;

-- Validate view row counts before exporting to Tableau.
SELECT 'tableau_sales' AS view_name, COUNT(*) AS row_count FROM tableau_sales
UNION ALL
SELECT 'tableau_orders', COUNT(*) FROM tableau_orders
UNION ALL
SELECT 'tableau_delivery', COUNT(*) FROM tableau_delivery
UNION ALL
SELECT 'tableau_reviews', COUNT(*) FROM tableau_reviews;

-- Expected counts: sales 112650; orders 99441; delivery 96470; reviews 99224.
-- Optional CSV exports: run the following commands in psql (not pgAdmin).
-- \copy (SELECT * FROM tableau_sales) TO 'sales_data.csv' CSV HEADER
-- \copy (SELECT * FROM tableau_orders) TO 'orders_data.csv' CSV HEADER
-- \copy (SELECT * FROM tableau_delivery) TO 'delivery_data.csv' CSV HEADER
-- \copy (SELECT * FROM tableau_reviews) TO 'reviews_data.csv' CSV HEADER
