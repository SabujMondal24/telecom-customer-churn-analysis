-- TOP 5 CITIES BY CUSTOMER COUNT
SELECT city, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY city
ORDER BY customer_count DESC
LIMIT 5;


-- BOTTOM 5  CITIES BY CUSTOMER COUNT
SELECT city, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY city
ORDER BY customer_count ASC
LIMIT 5;



