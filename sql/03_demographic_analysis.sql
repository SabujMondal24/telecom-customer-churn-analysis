
-- GENDER DISTRIBUTION OF CUSTOMERS

SELECT gender, COUNT(*) AS customer_count, ROUND( COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentage
FROM customer_churn_full
GROUP BY gender
ORDER BY customer_count DESC;


-- MARITAL STATUS OF THE CUSTOMERS
SELECT married, COUNT(*) AS marital_status, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY married
ORDER BY marital_status DESC;



-- Number of Dependents
SELECT number_of_dependents, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY number_of_dependents
ORDER BY number_of_dependents;


-- DEPENDENTS OF THE CUSTOMERS
SELECT dependents, COUNT(*) AS dependent_status, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY dependents
ORDER BY dependent_status DESC;


-- AGE STATISTICS
SELECT MAX(age) AS max_age, MIN(age) AS min_age, ROUND(AVG(age), 2) AS average_age
FROM customer_churn_full;


-- AGE DISTRIBUTION
SELECT CASe WHEN age<30 THEN "Under 30" WHEN age BETWEEN 30 AND 49 THEN "30-49" WHEN age BETWEEN 50 AND 64 THEN "50-64" ELSE "65+" END AS age_group,
COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY age_group
ORDER BY age_group DESC;


-- SENIOR CITIZEN DISTRIBUTION
SELECT senior_citizen, COUNT(*) AS citizen_type, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) As Percentages
FROM customer_churn_full
GROUP BY senior_citizen
ORDER BY citizen_type DESC;


