-- Business Question:
-- Which months have the highest number of orders?

SELECT
    FORMAT_DATE(
        '%Y-%m',
        DATE(order_purchase_timestamp)
    ) AS order_month,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY order_month
ORDER BY order_month;

-- Business Question:
-- How are orders changing year by year?

SELECT
    EXTRACT(YEAR FROM order_purchase_timestamp) AS order_year,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY order_year
ORDER BY order_year;

-- Business Question:
-- How many orders does each customer place?

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;
