-- CONTRACT TYPE DISTRIBUTION
SELECT contract, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY contract
ORDER BY customer_count DESC;


-- PAPERLESS BILLING DISTRIBUTION
SELECT paperless_billing, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY paperless_billing
ORDER BY customer_count DESC;


-- TOP PAYMENT METHODS
SELECT payment_method, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY payment_method
ORDER BY customer_count DESC;


-- Monthly Charge
SELECT MIN(monthly_charges) AS min_charge, MAX(monthly_charges) AS max_charge, ROUND(AVG(monthly_charges), 2) AS avg_charge
FROM customer_churn_full;


-- MONTHLY CHARGE DISTRIBUTION BY PRICE RANGE
SELECT CASE WHEN monthly_charges < 50 THEN 'Low (<50)' WHEN monthly_charges BETWEEN 50 AND 100 THEN 'Medium (50-100)' ELSE 'High (>100)' END AS charge_group,
COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY charge_group;


-- TOTAL CHARGES STATISTICS
SELECT MIN(total_charges) AS min_total, MAX(total_charges) AS max_total, ROUND(AVG(total_charges),2) AS avg_total
FROM customer_churn_full;


-- TOTAL CHARGES DISTRIBUTION BY VALUE RANGE
SELECT CASE WHEN total_charges < 1000 THEN 'Low (<1000)' WHEN total_charges BETWEEN 1000 AND 3000 THEN '1000-3000' WHEN total_charges BETWEEN 3001 AND 6000 THEN '3001-6000' ELSE '6000+' END AS charge_group,
COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY charge_group
ORDER BY customer_count DESC;


-- Total Revenue
SELECT MIN(total_revenue), MAX(total_revenue), ROUND(AVG(total_revenue), 2)
FROM customer_churn_full;


