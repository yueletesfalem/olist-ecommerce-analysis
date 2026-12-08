-- Task 1: Validate record counts

SELECT COUNT(*)
FROM customers;

SELECT COUNT(*)
FROM orders;

SELECT COUNT(*)
FROM order_items;

SELECT COUNT(*)
FROM order_payments;

SELECT COUNT(*)
FROM order_reviews;

SELECT COUNT(*)
FROM products;

SELECT COUNT(*)
FROM sellers;

SELECT COUNT(*)
FROM geolocation;

SELECT COUNT(*)
FROM product_category_translation;

-- Task 2: Identify duplicates

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*)
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT seller_id, COUNT(*)
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;

SELECT order_id, order_item_id, COUNT(*)
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

SELECT order_id, payment_sequential, COUNT(*)
FROM order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

SELECT review_id, COUNT(*)
FROM order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1;

SELECT review_id, order_id, COUNT(*)
FROM order_reviews
GROUP BY review_id, order_id
HAVING COUNT(*) > 1;

SELECT product_category_name, COUNT(*)
FROM product_category_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;

SELECT geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city, geolocation_state, COUNT(*)
FROM geolocation
GROUP BY geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city, geolocation_state
HAVING COUNT(*) > 1;

SELECT DISTINCT *
FROM geolocation;

-- Task 3: Identify missing values

SELECT COUNT(*)
FROM products
WHERE product_category_name IS NULL;

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;

SELECT order_status, COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status;

SELECT COUNT(*)
FROM order_items
WHERE price IS NULL;

SELECT COUNT(*)
FROM order_items
WHERE freight_value IS NULL;

SELECT COUNT(*)
FROM order_payments
WHERE payment_value IS NULL;

SELECT COUNT(*)
FROM order_reviews
WHERE review_score IS NULL;

SELECT COUNT(*)
FROM orders
WHERE order_purchase_timestamp IS NULL;

SELECT COUNT(*)
FROM orders
WHERE order_estimated_delivery_date IS NULL;

-- Task 4: Check invalid values

SELECT COUNT(*)
FROM order_items
WHERE price < 0;

SELECT COUNT(*)
FROM order_items
WHERE freight_value < 0;

SELECT COUNT(*)
FROM order_reviews
WHERE review_score < 1 OR review_score > 5;

SELECT COUNT(*)
FROM order_payments
WHERE payment_value < 0;

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;

-- Task 5: Validate table relationships

SELECT COUNT(*)
FROM order_items
LEFT JOIN orders
ON order_items.order_id = orders.order_id
WHERE orders.order_id IS NULL;

SELECT COUNT(*)
FROM order_items
LEFT JOIN products
ON order_items.product_id = products.product_id
WHERE products.product_id IS NULL;

SELECT COUNT(*)
FROM order_items
LEFT JOIN sellers
ON order_items.seller_id = sellers.seller_id
WHERE sellers.seller_id IS NULL;

SELECT COUNT(*)
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
WHERE customers.customer_id IS NULL;

SELECT COUNT(*)
FROM order_payments
LEFT JOIN orders
ON order_payments.order_id = orders.order_id
WHERE orders.order_id IS NULL;

SELECT COUNT(*)
FROM order_reviews
LEFT JOIN orders
ON order_reviews.order_id = orders.order_id
WHERE orders.order_id IS NULL;

SELECT COUNT(*)
FROM products
LEFT JOIN product_category_translation
ON products.product_category_name = product_category_translation.product_category_name
WHERE product_category_translation.product_category_name IS NULL
AND products.product_category_name IS NOT NULL;