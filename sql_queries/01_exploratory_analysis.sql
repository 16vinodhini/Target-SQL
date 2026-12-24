# Target E-Commerce Data Analysis
-- 01. Exploratory Data Analysis

# Q1. Total customers
SELECT COUNT(*) AS total_customers
FROM `ds-ml-472614.target.customers`;

# Q2. Total orders
SELECT COUNT(*) AS total_orders
FROM `ds-ml-472614.target.orders`;

# Q3. Customer distribution by state
SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM `ds-ml-472614.target.customers`
GROUP BY customer_state
ORDER BY total_customers DESC;

# Q4. Order status distribution
SELECT
    status,
    COUNT(*) AS total_orders
FROM `ds-ml-472614.target.orders`
GROUP BY status
ORDER BY total_orders DESC;

# Q5. Payment method distribution
SELECT
    payment_method,
    COUNT(*) AS total_transactions
FROM `ds-ml-472614.target.orders`
GROUP BY payment_method
ORDER BY total_transactions DESC;
