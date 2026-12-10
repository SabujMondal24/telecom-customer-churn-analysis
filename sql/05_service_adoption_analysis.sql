-- OFFER DISTRIBUTION AMONG CUSTOMERS
SELECT offer, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY offer
ORDER BY customer_count DESC;


-- PHONE SERVICE SUBSCRIPTION DISTRIBUTION
SELECT phone_service, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY phone_service
ORDER BY customer_count DESC;


-- MULTIPLE LINE SERVICE SUBSCRIPTION DISTRIBUTION
SELECT multiple_lines, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY multiple_lines
ORDER BY customer_count DESC;


-- INTERNET TYPE DISTRIBUTION
SELECT internet_type, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY internet_type 
ORDER BY customer_count DESC;


-- ONLINE SECURITY SERVICE DISTRIBUTION
SELECT online_security, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY online_security
ORDER BY customer_count DESC;


-- ONLINE BACKUP SERVICE DISTRIBUTION
SELECT online_backup, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY online_backup
ORDER BY customer_count DESC;


-- DEVICE PROTECTION PLAN DISTRIBUTION
SELECT device_protection_plan, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY device_protection_plan
ORDER BY customer_count DESC;


-- PREMIUM TECH SUPPORT DISTRIBUTION
SELECT premium_tech_support, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full),2) AS percentage
FROM customer_churn_full
GROUP BY premium_tech_support
ORDER BY customer_count DESC;


-- STREAMING TV SERVICE DISTRIBUTION
SELECT streaming_tv, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY streaming_tv
ORDER BY customer_count DESC;


-- STREAMING MOVIES SERVICE DISTRIBUTION
SELECT streaming_movies, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY streaming_movies
ORDER BY customer_count DESC;


-- STREAMING MUSIC SERVICE DISTRIBUTION
SELECT streaming_music, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/ (SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY streaming_music
ORDER BY customer_count DESC;


-- UNLIMITED DATA SERVICE DISTRIBUTION
SELECT unlimited_data, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY unlimited_data
ORDER BY customer_count DESC;


