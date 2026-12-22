-- Brazilian E-commerce Data Analysis
-- Section 1: Exploratory Data Analysis
-- Objective: Understand the structure and size of the dataset.

-- 1. Check the total number of customers
SELECT COUNT(*) AS total_customers
FROM `your_project_id.your_dataset.customers`;

-- 2. Check the total number of orders
SELECT COUNT(*) AS total_orders
FROM `your_project_id.your_dataset.orders`;

-- 3. Check the total number of products
SELECT COUNT(*) AS total_products
FROM `your_project_id.your_dataset.products`;

-- 4. Check the total number of sellers
SELECT COUNT(*) AS total_sellers
FROM `your_project_id.your_dataset.sellers`;
