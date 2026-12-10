-- TENURE DISTRIBUTION
SELECT CASE WHEN tenure_months <= 12 THEN "0-12 months (new)" WHEN tenure_months <= 24 THEN "13-24 months" WHEN tenure_months <= 48 THEN "25-48 months" WHEN tenure_months <= 72 THEN "49-72 months (Veteran)" END AS tenure_group,
COUNT(*) AS customer_count, ROUND(COUNT(*)*100/(SELECT COUNT(*) FROM customer_churn_full), 2) AS Percentages
FROM customer_churn_full
GROUP BY tenure_group
ORDER BY customer_count DESC;


-- CUSTOMER REFERRAL ANALYSIS
SELECT CASE WHEN number_of_referrals = 0 THEN '0 Referrals' WHEN number_of_referrals = 1 THEN '1 Referral' WHEN number_of_referrals BETWEEN 2 AND 5 THEN '2-5 Referrals' ELSE '6+ Referrals' END AS referral_group,
COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY referral_group;


-- Avg Monthly GB Download
SELECT MIN(avg_monthly_gb_download), MAX(avg_monthly_gb_download), ROUND(AVG(avg_monthly_gb_download),2)
FROM customer_churn_full;



