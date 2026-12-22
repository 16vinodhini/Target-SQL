-- TARGET SQL CASE STUDY
-- Customer Review Analysis

-- Business Question 1: What is the average customer review score and total number of reviews?

SELECT
    ROUND(AVG(review_score), 2) AS average_review_score,
    COUNT(*) AS total_reviews
FROM `ds-ml-472614.target.order_reviews`;


-- Business Question 2: How are customer reviews distributed across different review scores?

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM `ds-ml-472614.target.order_reviews`
GROUP BY review_score
ORDER BY review_score;
