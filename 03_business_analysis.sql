-- Task 1: Sales and revenue analysis

SELECT SUM(price)
FROM order_items;

SELECT SUM(freight_value)
FROM order_items;

SELECT COUNT(*)
FROM orders;

SELECT AVG(price)
FROM order_items;

SELECT AVG(freight_value)
FROM order_items;

SELECT MAX(price), MIN(price)
FROM order_items;

SELECT SUM(price) / COUNT(DISTINCT order_id)
FROM order_items;

SELECT COUNT(DISTINCT customer_unique_id)
FROM customers;

SELECT AVG(review_score)
FROM order_reviews;

SELECT SUM(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
WHERE order_status = 'delivered';

SELECT order_status, SUM(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
GROUP BY order_status;

SELECT order_status, COUNT(*)
FROM orders
GROUP BY order_status;

SELECT COUNT(*) FILTER (WHERE order_status = 'delivered')
       * 100.0 / COUNT(*)
FROM orders;

SELECT COUNT(*) FILTER (WHERE order_status = 'canceled')
       * 100.0 / COUNT(*)
FROM orders;

SELECT SUM(price) / COUNT(DISTINCT order_items.order_id)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
WHERE order_status = 'delivered';

SELECT COUNT(*) * 1.0 / COUNT(DISTINCT order_items.order_id)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
WHERE order_status = 'delivered';

SELECT SUM(freight_value) / COUNT(DISTINCT order_items.order_id)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
WHERE order_status = 'delivered';

SELECT EXTRACT(YEAR FROM order_purchase_timestamp), SUM(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
WHERE order_status = 'delivered'
GROUP BY EXTRACT(YEAR FROM order_purchase_timestamp)
ORDER BY EXTRACT(YEAR FROM order_purchase_timestamp);

SELECT DATE_TRUNC('month', order_purchase_timestamp), SUM(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
WHERE order_status = 'delivered'
GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
ORDER BY DATE_TRUNC('month', order_purchase_timestamp);

SELECT DATE_TRUNC('month', order_purchase_timestamp), COUNT(*)
FROM orders
WHERE order_status = 'delivered'
GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
ORDER BY DATE_TRUNC('month', order_purchase_timestamp);

SELECT product_category_name, SUM(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
LEFT JOIN products
ON order_items.product_id = products.product_id
WHERE order_status = 'delivered'
GROUP BY product_category_name
ORDER BY SUM(price) DESC
LIMIT 10;

SELECT COALESCE(product_category_name_english,
                products.product_category_name,
                'Unknown'), SUM(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
LEFT JOIN products
ON order_items.product_id = products.product_id
LEFT JOIN product_category_translation
ON products.product_category_name = product_category_translation.product_category_name
WHERE order_status = 'delivered'
GROUP BY COALESCE(product_category_name_english,
                  products.product_category_name,
                  'Unknown')
ORDER BY SUM(price) DESC
LIMIT 10;

SELECT COALESCE(product_category_name_english,
                products.product_category_name,
                'Unknown'), COUNT(*)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
LEFT JOIN products
ON order_items.product_id = products.product_id
LEFT JOIN product_category_translation
ON products.product_category_name = product_category_translation.product_category_name
WHERE order_status = 'delivered'
GROUP BY COALESCE(product_category_name_english,
                  products.product_category_name,
                  'Unknown')
ORDER BY COUNT(*) DESC
LIMIT 10;

SELECT COALESCE(product_category_name_english,
                products.product_category_name,
                'Unknown'), avg(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
LEFT JOIN products
ON order_items.product_id = products.product_id
LEFT JOIN product_category_translation
ON products.product_category_name = product_category_translation.product_category_name
WHERE order_status = 'delivered'
GROUP BY COALESCE(product_category_name_english,
                  products.product_category_name,
                  'Unknown')
ORDER BY AVG(price) DESC
LIMIT 10;

SELECT customer_state, COUNT(*)
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
GROUP BY customer_state
ORDER BY COUNT(*) DESC
LIMIT 10;

SELECT customer_state, SUM(price)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
GROUP BY customer_state
ORDER BY SUM(price) DESC
LIMIT 10;

SELECT customer_state, SUM(price) / COUNT(DISTINCT order_items.order_id)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
GROUP BY customer_state
ORDER BY SUM(price) / COUNT(DISTINCT order_items.order_id) DESC
LIMIT 10;

SELECT customer_city, customer_state, COUNT(*)
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
GROUP BY customer_city, customer_state
ORDER BY COUNT(*) DESC
LIMIT 10;

SELECT AVG(EXTRACT(EPOCH FROM
    (order_delivered_customer_date - order_purchase_timestamp)) / 86400)
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;

SELECT COUNT(*) FILTER (WHERE order_delivered_customer_date <= order_estimated_delivery_date)
       * 100.0 / COUNT(*)
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;

SELECT customer_state, AVG(EXTRACT(EPOCH FROM
    (order_delivered_customer_date - order_purchase_timestamp)) / 86400)
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
GROUP BY customer_state
ORDER BY AVG(EXTRACT(EPOCH FROM
    (order_delivered_customer_date - order_purchase_timestamp)) / 86400) DESC
LIMIT 10;

SELECT customer_state,
       COUNT(*) FILTER (WHERE order_delivered_customer_date::date <= order_estimated_delivery_date::date)
       * 100.0 / COUNT(*)
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
GROUP BY customer_state
ORDER BY 2 ASC
LIMIT 10;

SELECT review_score, COUNT(*)
FROM order_reviews
GROUP BY review_score
ORDER BY review_score DESC;

SELECT COUNT(*) FILTER (WHERE review_score >= 4)
       * 100.0 / COUNT(*)
FROM order_reviews;

SELECT CASE
           WHEN order_delivered_customer_date::date <= order_estimated_delivery_date::date
           THEN 'On Time'
           ELSE 'Late'
       END AS delivery_status,
       AVG(review_score),
       COUNT(*)
FROM orders
LEFT JOIN order_reviews
ON orders.order_id = order_reviews.order_id
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
AND review_score IS NOT NULL
GROUP BY 1;

SELECT COUNT(*) FILTER (WHERE order_delivered_customer_date::date <= order_estimated_delivery_date::date)
       * 100.0 / COUNT(*)
FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL;