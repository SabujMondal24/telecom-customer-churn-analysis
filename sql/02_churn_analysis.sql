-- CUSTOMER STATUS DISTRIBUTION
SELECT customer_status, COUNT(*) AS customer_count, ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM customer_churn_full),2) AS percentage
FROM customer_churn_full
GROUP BY customer_status
ORDER BY customer_count DESC;


-- OVERALL CHURN RATE
SELECT churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM customer_churn_full), 2) AS percentage
FROM customer_churn_full
GROUP BY churn_label;


-- CHURN DISTRIBUTION BY GENDER
SELECT gender, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY gender), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY gender, churn_label
ORDER BY gender, churn_label;


-- CHURN DISTRIBUTION BY AGE GROUP
SELECT CASE WHEN age < 30 THEN 'Under 30' WHEN age BETWEEN 30 AND 49 THEN '30-49' WHEN age BETWEEN 50 AND 64 THEN '50-64' ELSE '65+' END AS age_group, 
churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY CASE WHEN age < 30 THEN 'Under 30' WHEN age BETWEEN 30 AND 49 THEN '30-49' WHEN age BETWEEN 50 AND 64 THEN '50-64' ELSE '65+' END), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY age_group, churn_label
ORDER BY age_group;


-- CHURN DISTRIBUTION BY SENIOR CITIZEN STATUS
SELECT senior_citizen, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(PARTITION BY senior_citizen), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY senior_citizen, churn_label
ORDER BY senior_citizen, churn_label;



-- CHURN DISTRIBUTION BY MARITAL STATUS
SELECT married, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY married), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY married, churn_label
ORDER BY married, churn_label;


-- CHURN DISTRIBUTION BY DEPENDENT STATUS
SELECT dependents, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY dependents), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY dependents, churn_label
ORDER BY dependents, churn_label;

-- CHURN DISTRIBUTION BY NB OF REFERRELED FRIEND 
SELECT
    CASE
        WHEN number_of_referrals BETWEEN 0 AND 1 THEN '0-1 Referrals'
        WHEN number_of_referrals BETWEEN 2 AND 5 THEN '2-5 Referrals'
        ELSE '6+ Referrals'
    END AS referral_bucket,

    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN churn_label = 'Yes' THEN 1
            ELSE 0
        END
    ) AS churned_customers,

    ROUND(
        SUM(
            CASE
                WHEN churn_label = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customer_churn_full

GROUP BY referral_bucket

ORDER BY
    CASE referral_bucket
        WHEN '0-1 Referrals' THEN 1
        WHEN '2-5 Referrals' THEN 2
        WHEN '6+ Referrals' THEN 3
    END;



-- SERVICE CHURN ANALYSIS

-- CHURN DISTRIBUTION BY INTERNET SERVICE
SELECT internet_service, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY internet_service), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY internet_service, churn_label
ORDER BY internet_service, churn_label;


-- CHURN DISTRIBUTION BY INTERNET TYPE
SELECT internet_type, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY internet_type), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY internet_type, churn_label
ORDER BY internet_type, churn_label;


-- CHURN DISTRIBUTION BY ONLINE SECURITY SERVICE
SELECT online_security, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY online_security), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY online_security, churn_label
ORDER BY online_security, churn_label;


-- CHURN DISTRIBUTION BY ONLINE BACKUP SERVICE
SELECT online_backup, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY online_backup), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY online_backup, churn_label
ORDER BY online_backup, churn_label;


-- CHURN DISTRIBUTION BY DEVICE PROTECTION PLAN
SELECT device_protection_plan, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY device_protection_plan), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY device_protection_plan, churn_label
ORDER BY device_protection_plan, churn_label;


-- CHURN DISTRIBUTION BY PREMIUM TECH SUPPORT SERVICE
SELECT premium_tech_support, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY premium_tech_support), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY premium_tech_support, churn_label
ORDER BY premium_tech_support, churn_label;


-- CHURN DISTRIBUTION BY STREAMING TV SERVICE
SELECT streaming_tv, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY streaming_tv), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY streaming_tv, churn_label
ORDER BY streaming_tv, churn_label;


-- CHURN DISTRIBUTION BY STREAMING MOVIES SERVICE
SELECT streaming_movies, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY streaming_movies), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY streaming_movies, churn_label
ORDER BY streaming_movies, churn_label;


-- CHURN DISTRIBUTION BY STREAMING MUSIC SERVICE
SELECT streaming_music, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY streaming_music), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY streaming_music, churn_label
ORDER BY streaming_music, churn_label;


-- CHURN DISTRIBUTION BY UNLIMITED DATA PLAN
SELECT unlimited_data, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY unlimited_data), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY unlimited_data, churn_label
ORDER BY unlimited_data, churn_label;



-- BILLING & PAYMENT CHURN ANALYSIS

-- CHURN DISTRIBUTION BY CONTRACT TYPE
SELECT contract, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY contract), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY contract, churn_label
ORDER BY contract, churn_label;


-- CHURN DISTRIBUTION BY PAPERLESS BILLING STATUS
SELECT paperless_billing, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY paperless_billing), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY paperless_billing, churn_label
ORDER BY paperless_billing, churn_label;


-- CHURN DISTRIBUTION BY PAYMENT METHOD
SELECT payment_method, churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY payment_method), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY payment_method, churn_label
ORDER BY payment_method, churn_label;


-- CHURN DISTRIBUTION BY MONTHLY CHARGE GROUP
SELECT CASE WHEN monthly_charges < 50 THEN 'Low (<50)' WHEN monthly_charges BETWEEN 50 AND 100 THEN 'Medium (50-100)' ELSE 'High (>100)' END AS monthly_charge_group,
churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY CASE WHEN monthly_charges < 50 THEN 'Low (<50)' WHEN monthly_charges BETWEEN 50 AND 100 THEN 'Medium (50-100)' ELSE 'High (>100)' END), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY monthly_charge_group, churn_label
ORDER BY monthly_charge_group, churn_label;


-- CHURN DISTRIBUTION BY TOTAL CHARGE GROUP
SELECT CASE WHEN total_charges < 1000 THEN 'Low (<1000)' WHEN total_charges BETWEEN 1000 AND 3000 THEN '1000-3000' WHEN total_charges BETWEEN 3001 AND 6000 THEN '3001-6000' ELSE '6000+' END AS charge_group,
churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(PARTITION BY CASE WHEN total_charges < 1000 THEN 'Low (<1000)' WHEN total_charges BETWEEN 1000 AND 3000 THEN '1000-3000' WHEN total_charges BETWEEN 3001 AND 6000 THEN '3001-6000' ELSE '6000+' END), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY charge_group, churn_label
ORDER BY charge_group, churn_label;



-- CUSTOMER USAGE CHURN ANALYSIS

-- CHURN DISTRIBUTION BY TENURE GROUP
SELECT CASE WHEN tenure_months <= 12 THEN '0-12 months (new)' WHEN tenure_months <= 24 THEN '13-24 months' WHEN tenure_months <= 48 THEN '25-48 months' WHEN tenure_months <= 72 THEN '49-72 months (Veteran)' END AS tenure_group, 
churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER (PARTITION BY CASE WHEN tenure_months <= 12 THEN '0-12 months (new)' WHEN tenure_months <= 24 THEN '13-24 months' WHEN tenure_months <= 48 THEN '25-48 months' WHEN tenure_months <= 72 THEN '49-72 months (Veteran)' END), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY tenure_group, churn_label
ORDER BY tenure_group;



-- CHURN DISTRIBUTION BY REFERRAL GROUP
SELECT CASE WHEN number_of_referrals = 0 THEN '0 Referrals' WHEN number_of_referrals = 1 THEN '1 Referral' WHEN number_of_referrals BETWEEN 2 AND 5 THEN '2-5 Referrals' ELSE '6+ Referrals' END AS referral_group,
churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER (PARTITION BY CASE WHEN number_of_referrals = 0 THEN '0 Referrals' WHEN number_of_referrals = 1 THEN '1 Referral' WHEN number_of_referrals BETWEEN 2 AND 5 THEN '2-5 Referrals' ELSE '6+ Referrals' END), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY referral_group, churn_label
ORDER BY referral_group;



-- CHURN DISTRIBUTION BY AVG MONTHLY GB DOWNLOAD GROUP
SELECT CASE WHEN avg_monthly_gb_download <= 10 THEN '0-10 GB' WHEN avg_monthly_gb_download <= 25 THEN '11-25 GB' WHEN avg_monthly_gb_download <= 50 THEN '26-50 GB' ELSE '50+ GB' END AS download_group,
churn_label, COUNT(*) AS customer_count, ROUND(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER (PARTITION BY CASE WHEN avg_monthly_gb_download <= 10 THEN '0-10 GB' WHEN avg_monthly_gb_download <= 25 THEN '11-25 GB' WHEN avg_monthly_gb_download <= 50 THEN '26-50 GB' ELSE '50+ GB' END), 2) AS churn_percentage
FROM customer_churn_full
GROUP BY download_group, churn_label
ORDER BY download_group;


-- CHURN RATE BY SATISFACTION LEVEL
SELECT CASE WHEN satisfaction_score = 1 THEN 'Very Poor Satisfaction' WHEN satisfaction_score = 2 THEN 'Poor Satisfaction' WHEN satisfaction_score = 3 THEN 'Neutral Satisfaction' WHEN satisfaction_score = 4 THEN 'Satisfied' WHEN satisfaction_score = 5 THEN 'Highly Satisfied' END AS satisfaction_level,
COUNT(*) AS total_customers,
SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers, ROUND(SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) * 100.0/ COUNT(*), 2) AS churn_rate
FROM customer_churn_full
GROUP BY satisfaction_level
ORDER BY CASE WHEN satisfaction_level = 'Very Poor Satisfaction' THEN 1 WHEN satisfaction_level = 'Poor Satisfaction' THEN 2 WHEN satisfaction_level = 'Neutral Satisfaction' THEN 3 WHEN satisfaction_level = 'Satisfied' THEN 4 WHEN satisfaction_level = 'Highly Satisfied' THEN 5 END;


-- TOP 10 CHURN REASONS
SELECT churn_reason, COUNT(*) AS churned_customers, ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM customer_churn_full WHERE churn_label = 'Yes'), 2) AS percentage
FROM customer_churn_full
WHERE churn_label = 'Yes'
GROUP BY churn_reason
ORDER BY churned_customers DESC
LIMIT 10;

