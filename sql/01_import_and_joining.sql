CREATE DATABASE customer_churn_db;
select count(*) from churn_services;
select count(*) from churn_status;
select count(*) from customer_churn;
select count(*) from churn_location;
select count(*) from churn_demographics;



CREATE OR REPLACE VIEW customer_churn_full AS
SELECT
    -- customer_churn (MASTER TABLE)
    cc.customer_id,
    cc.gender,
    cc.senior_citizen,
    cc.partner,
    cc.dependents,
    cc.tenure_months,
    cc.phone_service,
    cc.multiple_lines,
    cc.internet_service,
    cc.online_security,
    cc.online_backup,
    cc.device_protection,
    cc.tech_support,
    cc.streaming_tv,
    cc.streaming_movies,
    cc.contract,
    cc.paperless_billing,
    cc.payment_method,
    cc.monthly_charges,
    cc.total_charges,
    cc.churn_label,
    cc.churn_value,
    cc.churn_score,
    cc.cltv,
    cc.churn_reason,

    -- churn_location
    cl.country,
    cl.state,
    cl.city,
    cl.zip_code,
    cl.lat_long,
    cl.latitude,
    cl.longitude,

    -- churn_demographics
    cd.age,
    cd.under_30,
    cd.married,
    cd.number_of_dependents,

    -- churn_services
    cs.quarter,
    cs.referred_friend,
    cs.number_of_referrals,
    cs.offer,
    cs.internet_type,
    cs.avg_monthly_gb_download,
    cs.avg_monthly_long_distance_charges,
    cs.device_protection_plan,
    cs.premium_tech_support,
    cs.streaming_music,
    cs.unlimited_data,
    cs.total_refunds,
    cs.total_extra_data_charges,
    cs.total_long_distance_charges,
    cs.total_revenue,

    -- churn_status
    cst.satisfaction_score,
    cst.customer_status,
    cst.churn_category

FROM customer_churn cc
LEFT JOIN churn_location     cl  ON cc.customer_id = cl.customer_id
LEFT JOIN churn_demographics cd  ON cc.customer_id = cd.customer_id
LEFT JOIN churn_services     cs  ON cc.customer_id = cs.customer_id
LEFT JOIN churn_status       cst ON cc.customer_id = cst.customer_id;


SELECT
    -- customer_churn (master)
    SUM(CASE WHEN cc.customer_id IS NULL THEN 1 ELSE 0 END)                          AS customer_id_nulls,
    SUM(CASE WHEN cc.gender IS NULL THEN 1 ELSE 0 END)                               AS gender_nulls,
    SUM(CASE WHEN cc.senior_citizen IS NULL THEN 1 ELSE 0 END)                       AS senior_citizen_nulls,
    SUM(CASE WHEN cc.partner IS NULL THEN 1 ELSE 0 END)                              AS partner_nulls,
    SUM(CASE WHEN cc.dependents IS NULL THEN 1 ELSE 0 END)                           AS dependents_nulls,
    SUM(CASE WHEN cc.tenure_months IS NULL THEN 1 ELSE 0 END)                        AS tenure_months_nulls,
    SUM(CASE WHEN cc.phone_service IS NULL THEN 1 ELSE 0 END)                        AS phone_service_nulls,
    SUM(CASE WHEN cc.multiple_lines IS NULL THEN 1 ELSE 0 END)                       AS multiple_lines_nulls,
    SUM(CASE WHEN cc.internet_service IS NULL THEN 1 ELSE 0 END)                     AS internet_service_nulls,
    SUM(CASE WHEN cc.online_security IS NULL THEN 1 ELSE 0 END)                      AS online_security_nulls,
    SUM(CASE WHEN cc.online_backup IS NULL THEN 1 ELSE 0 END)                        AS online_backup_nulls,
    SUM(CASE WHEN cc.device_protection IS NULL THEN 1 ELSE 0 END)                    AS device_protection_nulls,
    SUM(CASE WHEN cc.tech_support IS NULL THEN 1 ELSE 0 END)                         AS tech_support_nulls,
    SUM(CASE WHEN cc.streaming_tv IS NULL THEN 1 ELSE 0 END)                         AS streaming_tv_nulls,
    SUM(CASE WHEN cc.streaming_movies IS NULL THEN 1 ELSE 0 END)                     AS streaming_movies_nulls,
    SUM(CASE WHEN cc.contract IS NULL THEN 1 ELSE 0 END)                             AS contract_nulls,
    SUM(CASE WHEN cc.paperless_billing IS NULL THEN 1 ELSE 0 END)                    AS paperless_billing_nulls,
    SUM(CASE WHEN cc.payment_method IS NULL THEN 1 ELSE 0 END)                       AS payment_method_nulls,
    SUM(CASE WHEN cc.monthly_charges IS NULL THEN 1 ELSE 0 END)                      AS monthly_charges_nulls,
    SUM(CASE WHEN cc.total_charges IS NULL THEN 1 ELSE 0 END)                        AS total_charges_nulls,
    SUM(CASE WHEN cc.churn_label IS NULL THEN 1 ELSE 0 END)                          AS churn_label_nulls,
    SUM(CASE WHEN cc.churn_value IS NULL THEN 1 ELSE 0 END)                          AS churn_value_nulls,
    SUM(CASE WHEN cc.churn_score IS NULL THEN 1 ELSE 0 END)                          AS churn_score_nulls,
    SUM(CASE WHEN cc.cltv IS NULL THEN 1 ELSE 0 END)                                 AS cltv_nulls,
    SUM(CASE WHEN cc.churn_reason IS NULL THEN 1 ELSE 0 END)                         AS churn_reason_nulls,

    -- churn_location
    SUM(CASE WHEN cl.country IS NULL THEN 1 ELSE 0 END)                              AS country_nulls,
    SUM(CASE WHEN cl.state IS NULL THEN 1 ELSE 0 END)                                AS state_nulls,
    SUM(CASE WHEN cl.city IS NULL THEN 1 ELSE 0 END)                                 AS city_nulls,
    SUM(CASE WHEN cl.zip_code IS NULL THEN 1 ELSE 0 END)                             AS zip_code_nulls,
    SUM(CASE WHEN cl.lat_long IS NULL THEN 1 ELSE 0 END)                             AS lat_long_nulls,
    SUM(CASE WHEN cl.latitude IS NULL THEN 1 ELSE 0 END)                             AS latitude_nulls,
    SUM(CASE WHEN cl.longitude IS NULL THEN 1 ELSE 0 END)                            AS longitude_nulls,

    -- churn_demographics
    SUM(CASE WHEN cd.age IS NULL THEN 1 ELSE 0 END)                                  AS age_nulls,
    SUM(CASE WHEN cd.under_30 IS NULL THEN 1 ELSE 0 END)                             AS under_30_nulls,
    SUM(CASE WHEN cd.married IS NULL THEN 1 ELSE 0 END)                              AS married_nulls,
    SUM(CASE WHEN cd.number_of_dependents IS NULL THEN 1 ELSE 0 END)                 AS number_of_dependents_nulls,

    -- churn_services
    SUM(CASE WHEN cs.quarter IS NULL THEN 1 ELSE 0 END)                              AS quarter_nulls,
    SUM(CASE WHEN cs.referred_friend IS NULL THEN 1 ELSE 0 END)                      AS referred_friend_nulls,
    SUM(CASE WHEN cs.number_of_referrals IS NULL THEN 1 ELSE 0 END)                  AS number_of_referrals_nulls,
    SUM(CASE WHEN cs.offer IS NULL THEN 1 ELSE 0 END)                                AS offer_nulls,
    SUM(CASE WHEN cs.internet_type IS NULL THEN 1 ELSE 0 END)                        AS internet_type_nulls,
    SUM(CASE WHEN cs.avg_monthly_gb_download IS NULL THEN 1 ELSE 0 END)              AS avg_monthly_gb_download_nulls,
    SUM(CASE WHEN cs.avg_monthly_long_distance_charges IS NULL THEN 1 ELSE 0 END)    AS avg_monthly_long_distance_nulls,
    SUM(CASE WHEN cs.device_protection_plan IS NULL THEN 1 ELSE 0 END)               AS device_protection_plan_nulls,
    SUM(CASE WHEN cs.premium_tech_support IS NULL THEN 1 ELSE 0 END)                 AS premium_tech_support_nulls,
    SUM(CASE WHEN cs.streaming_music IS NULL THEN 1 ELSE 0 END)                      AS streaming_music_nulls,
    SUM(CASE WHEN cs.unlimited_data IS NULL THEN 1 ELSE 0 END)                       AS unlimited_data_nulls,
    SUM(CASE WHEN cs.total_refunds IS NULL THEN 1 ELSE 0 END)                        AS total_refunds_nulls,
    SUM(CASE WHEN cs.total_extra_data_charges IS NULL THEN 1 ELSE 0 END)             AS total_extra_data_charges_nulls,
    SUM(CASE WHEN cs.total_long_distance_charges IS NULL THEN 1 ELSE 0 END)          AS total_long_distance_charges_nulls,
    SUM(CASE WHEN cs.total_revenue IS NULL THEN 1 ELSE 0 END)                        AS total_revenue_nulls,

    -- churn_status
    SUM(CASE WHEN cst.satisfaction_score IS NULL THEN 1 ELSE 0 END)                  AS satisfaction_score_nulls,
    SUM(CASE WHEN cst.customer_status IS NULL THEN 1 ELSE 0 END)                     AS customer_status_nulls,
    SUM(CASE WHEN cst.churn_category IS NULL THEN 1 ELSE 0 END)                      AS churn_category_nulls

FROM customer_churn cc
LEFT JOIN churn_location     cl  ON cc.customer_id = cl.customer_id
LEFT JOIN churn_demographics cd  ON cc.customer_id = cd.customer_id
LEFT JOIN churn_services     cs  ON cc.customer_id = cs.customer_id
LEFT JOIN churn_status       cst ON cc.customer_id = cst.customer_id;