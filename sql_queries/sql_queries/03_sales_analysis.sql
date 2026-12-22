-- TARGET SQL CASE STUDY
-- Sales and Revenue Analysis

-- Business Question 1: What is the total revenue, average order value and highest order value?

SELECT
    ROUND(SUM(amount), 2) AS total_revenue,
    ROUND(AVG(amount), 2) AS average_order_value,
    ROUND(MAX(amount), 2) AS highest_order_value
FROM `ds-ml-472614.target.orders`
WHERE status = 'delivered';


-- Business Question 2: Which payment methods generate the highest revenue?

SELECT
    payment_method,
    ROUND(SUM(amount), 2) AS total_revenue
FROM `ds-ml-472614.target.orders`
WHERE status = 'delivered'
GROUP BY payment_method
ORDER BY total_revenue DESC;


-- Business Question 3: Which months generate the highest revenue?

SELECT
    FORMAT_DATE('%Y-%m', DATE(order_date)) AS order_month,
    ROUND(SUM(amount), 2) AS monthly_revenue
FROM `ds-ml-472614.target.orders`
WHERE status = 'delivered'
GROUP BY order_month
ORDER BY monthly_revenue DESC;


-- Business Question 4: Which product categories generate the highest revenue?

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
ORDER BY total_revenue DESC;
