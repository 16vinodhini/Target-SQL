-- TARGET SQL CASE STUDY
-- Order Trends and Delivery Analysis

-- Business Question 1:
-- How many orders were placed each month?

SELECT
    FORMAT_DATE('%Y-%m', DATE(order_date)) AS order_month,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY order_month
ORDER BY order_month;


-- Business Question 2:
-- How many orders were placed each year?

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    COUNT(order_id) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY order_year
ORDER BY order_year;


-- Business Question 3:
-- What is the distribution of orders by status?

SELECT
    status,
    COUNT(*) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY status
ORDER BY total_orders DESC;


-- Business Question 4:
-- What is the average delivery time?

SELECT
    ROUND(
        AVG(DATE_DIFF(delivered_date, order_date, DAY)), 2
    ) AS avg_delivery_days
FROM `ds-ml-472614.target.orders`
WHERE delivered_date IS NOT NULL;


-- Business Question 5:
-- How many orders were delivered early, on time, or late?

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





   
