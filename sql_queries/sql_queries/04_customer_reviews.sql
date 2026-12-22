-- Business Question: How are customer reviews distributed across different review scores?

SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM `ds-ml-472614.target.order_reviews`
GROUP BY review_score
ORDER BY review_score;
