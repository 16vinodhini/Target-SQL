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


# Key Findings

