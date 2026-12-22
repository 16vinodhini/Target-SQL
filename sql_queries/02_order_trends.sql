-- Business Question: Which months have the highest number of orders?

SELECT
    FORMAT_DATE(
        '%Y-%m',
        DATE(order_purchase_timestamp)
    ) AS order_month,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY order_month
ORDER BY order_month;

-- Business Question: How are orders changing year by year?

SELECT
    EXTRACT(YEAR FROM order_purchase_timestamp) AS order_year,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY order_year
ORDER BY order_year;

-- Business Question: How many orders does each customer place?

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;

-- Business Question: Which payment methods are most commonly used?

SELECT
    payment_method,
    COUNT(*) AS total_transactions
FROM `ds-ml-472614.target.orders`
GROUP BY payment_method
ORDER BY total_transactions DESC;


-- Business Question: What is the average order amount for each payment method?

SELECT
    payment_method,
    ROUND(AVG(amount), 2) AS average_order_amount
FROM `ds-ml-472614.target.orders`
GROUP BY payment_method
ORDER BY average_order_amount DESC;

-- Business Question: What is the average delivery time?

SELECT
    ROUND(
        AVG(DATE_DIFF(delivered_date, order_date, DAY)),
        2
    ) AS avg_delivery_days
FROM `ds-ml-472614.target.orders`
WHERE delivered_date IS NOT NULL;

-- Business Question: Are orders delivered on time, early, or late?
SELECT
    CASE
        WHEN delivered_date < estimated_delivery_date
            THEN 'Delivered Early'
        WHEN delivered_date = estimated_delivery_date
            THEN 'Delivered On Time'
        ELSE 'Delivered Late'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM `ds-ml-472614.target.orders`
WHERE delivered_date IS NOT NULL
GROUP BY delivery_status
ORDER BY total_orders DESC;

-- Business Question: Howmany orders are delivered, cancelled,or in other statuses?

SELECT
    status,
    COUNT(*) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY status
ORDER BY total_orders DESC;

-- Business Question: What is the total revenue, average order value, and highest order value?

SELECT
    ROUND(SUM(amount), 2) AS total_revenue,
    ROUND(AVG(amount), 2) AS average_order_value,
    ROUND(MAX(amount), 2) AS highest_order_value
FROM `ds-ml-472614.target.orders`
WHERE status = 'delivered';

-- Business question: Which months generated the highest revenue?

SELECT
    FORMAT_DATE('%Y-%m', DATE(order_date)) AS order_month,
    ROUND(SUM(amount), 2) AS monthly_revenue
FROM `ds-ml-472614.target.orders`
WHERE status = 'delivered'
GROUP BY order_month
ORDER BY monthly_revenue DESC;

-- Business Question: Which payment method contributes the highest total revenue?

SELECT
    payment_method,
    ROUND(SUM(amount), 2) AS total_revenue
FROM `ds-ml-472614.target.orders`
WHERE status = 'delivered'
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- Business Question: Which products generate the highest revenue?
SELECT *
FROM `ds-ml-472614`.target.products`
LIMIT 5;

-- Business Question: What are the columns and sample records available in theorder_items table?
SELECT *
FROM `ds-ml-472614.target.order_items`
LIMIT 5;

-- Business Question: Which product categories generate the highest revenue from successfully delivered orders?
SELECT
    p.category,
    ROUND(SUM(oi.order_amount), 2) AS total_revenue
FROM `ds-ml-472614.target.order_items` oi
JOIN `ds-ml-472614.target.products` p
    ON oi.product_id = p.product_id
JOIN `ds-ml-472614.target.orders` o
    ON oi.order_id = o.order_id
WHERE o.status = 'delivered'
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 5;

--Business Question: Which products have the highest total quantity sold?
SELECT
    p.product_id,
    p.product_type,
    SUM(oi.quantity) AS total_quantity_sold
FROM `ds-ml-472614.target.order_items` oi
JOIN `ds-ml-472614.target.products` p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_type
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- Business Question: Which productcategories have the highest average customer ratings?
SELECT
    category,
    ROUND(AVG(average_rating), 2) AS avg_rating
FROM `ds-ml-472614.target.products`
GROUP BY category
ORDER BY avg_rating DESC;

-- Business Question: Which product categories have the highest average return rate?
SELECT *
FROM `ds-ml-472614.target.sellers`
LIMIT 5;

-- Business Question: How many sellers are operating in each state?
SELECT
    seller_state,
    COUNT(DISTINCT seller_id) AS total_sellers
FROM `ds-ml-472614.target.sellers`
GROUP BY seller_state
ORDER BY total_sellers DESC;

-- Business Question: What is the average customer review score?
SELECT
    ROUND(AVG(review_score), 2) AS average_review_score,
    COUNT(*) AS total_reviews
FROM `ds-ml-472614.target.order_reviews`;

-- Business Question: How many customers gave each review score?
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM `ds-ml-472614.target.order_reviews`
GROUP BY review_score
ORDER BY review_score DESC;



# Key Findings

