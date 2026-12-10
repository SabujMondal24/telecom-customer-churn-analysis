# Dataset Documentation

This folder contains the raw CSV tables used in the Telecom Customer Churn Analysis project. The tables describe customer attributes, demographics, subscribed services, geographic information, churn outcomes, and population by ZIP code.

## Files at a glance

| File | Grain / purpose | Key field |
|---|---|---|
| `customer_churn.csv` | Main customer-level table containing customer profile, subscription, billing and churn fields | `customer_id` |
| `churn_demographics.csv` | Customer demographic attributes | `customer_id` |
| `churn_location.csv` | Customer geographic information | `customer_id` |
| `churn_services.csv` | Service usage, referrals, offers and revenue details | `customer_id` |
| `churn_status.csv` | Customer status, satisfaction and churn classification details | `customer_id` |
| `churn_population.csv` | Population count for each ZIP code | `zip_code` |

The customer-level tables are related through `customer_id`. `churn_population.csv` is a ZIP-code-level lookup table and can be related to customer records through `zip_code`.

## 1. `customer_churn.csv`

Main customer table. It combines customer identity, demographic indicators, subscribed services, billing values and churn outcome fields.

| Column | Meaning |
|---|---|
| `customer_id` | Unique identifier assigned to a customer. |
| `count` | Record count field; normally 1 for each source record. |
| `country` | Customer's country. |
| `state` | State or province associated with the customer. |
| `city` | Customer's city. |
| `zip_code` | Customer's ZIP / postal code. |
| `lat_long` | Combined latitude and longitude coordinate string. |
| `latitude` | Geographic latitude of the customer location. |
| `longitude` | Geographic longitude of the customer location. |
| `gender` | Customer's recorded gender. |
| `senior_citizen` | Indicates whether the customer is classified as a senior citizen (`Yes` / `No`). |
| `partner` | Indicates whether the customer has a partner (`Yes` / `No`). |
| `dependents` | Indicates whether the customer has dependents (`Yes` / `No`). |
| `tenure_months` | Number of months the customer has been with the company. |
| `phone_service` | Indicates whether the customer subscribes to phone service. |
| `multiple_lines` | Indicates whether the customer has multiple phone lines. |
| `internet_service` | Indicates whether the customer subscribes to internet service. |
| `online_security` | Indicates whether the customer subscribes to online security. |
| `online_backup` | Indicates whether the customer subscribes to online backup. |
| `device_protection` | Indicates whether the customer subscribes to device protection. |
| `tech_support` | Indicates whether the customer subscribes to technical support. |
| `streaming_tv` | Indicates whether the customer subscribes to streaming TV. |
| `streaming_movies` | Indicates whether the customer subscribes to streaming movies. |
| `contract` | Customer's contract type, such as month-to-month or a fixed-term contract. |
| `paperless_billing` | Indicates whether the customer uses paperless billing. |
| `payment_method` | Payment method recorded for the customer. |
| `monthly_charges` | Customer's recurring monthly charge. |
| `total_charges` | Total charges accumulated for the customer. |
| `churn_label` | Text churn outcome (`Yes` / `No`). |
| `churn_value` | Numeric churn outcome indicator (1 / 0). |
| `churn_score` | Source-provided churn score. |
| `cltv` | Customer lifetime value (CLTV) value supplied in the source data. |
| `churn_reason` | Recorded reason associated with churn; may be blank for customers who did not churn. |

## 2. `churn_demographics.csv`

Demographic attributes associated with each customer.

| Column | Meaning |
|---|---|
| `customer_id` | Customer identifier used to join this table to the other customer-level tables. |
| `count` | Record count field; normally 1 for each source record. |
| `gender` | Customer's recorded gender. |
| `age` | Customer's age in years. |
| `under_30` | Indicates whether the customer is under 30 (`Yes` / `No`). |
| `senior_citizen` | Indicates whether the customer is classified as a senior citizen (`Yes` / `No`). |
| `married` | Indicates whether the customer is married (`Yes` / `No`). |
| `dependents` | Indicates whether the customer has dependents (`Yes` / `No`). |
| `number_of_dependents` | Number of dependents associated with the customer. |

## 3. `churn_location.csv`

Geographic attributes for each customer.

| Column | Meaning |
|---|---|
| `customer_id` | Customer identifier used to join this table to the other customer-level tables. |
| `count` | Record count field; normally 1 for each source record. |
| `country` | Customer's country. |
| `state` | State or province associated with the customer. |
| `city` | Customer's city. |
| `zip_code` | Customer's ZIP / postal code. |
| `lat_long` | Combined latitude and longitude coordinate string. |
| `latitude` | Geographic latitude. |
| `longitude` | Geographic longitude. |

## 4. `churn_services.csv`

Service subscriptions, customer engagement, usage, billing components and revenue-related attributes.

| Column | Meaning |
|---|---|
| `customer_id` | Customer identifier used to join this table to the other customer-level tables. |
| `count` | Record count field; normally 1 for each source record. |
| `quarter` | Reporting quarter associated with the record. |
| `referred_friend` | Indicates whether the customer referred a friend. |
| `number_of_referrals` | Number of referrals made by the customer. |
| `tenure_months` | Number of months the customer has been with the company. |
| `offer` | Offer or promotional category associated with the customer. |
| `phone_service` | Indicates whether the customer subscribes to phone service. |
| `avg_monthly_long_distance_charges` | Average monthly long-distance charges. |
| `multiple_lines` | Indicates whether the customer has multiple phone lines. |
| `internet_service` | Indicates whether the customer subscribes to internet service. |
| `internet_type` | Type of internet connection, such as DSL or fiber optic. |
| `avg_monthly_gb_download` | Average monthly data downloaded, measured in gigabytes. |
| `online_security` | Indicates whether the customer subscribes to online security. |
| `online_backup` | Indicates whether the customer subscribes to online backup. |
| `device_protection_plan` | Indicates whether the customer subscribes to a device protection plan. |
| `premium_tech_support` | Indicates whether the customer subscribes to premium technical support. |
| `streaming_tv` | Indicates whether the customer subscribes to streaming TV. |
| `streaming_movies` | Indicates whether the customer subscribes to streaming movies. |
| `streaming_music` | Indicates whether the customer subscribes to streaming music. |
| `unlimited_data` | Indicates whether the customer has an unlimited data plan. |
| `contract` | Customer's contract type. |
| `paperless_billing` | Indicates whether the customer uses paperless billing. |
| `payment_method` | Payment method recorded for the customer. |
| `monthly_charge` | Monthly charge recorded in this service table. |
| `total_charges` | Total charges recorded in this service table. |
| `total_refunds` | Total refunds recorded for the customer. |
| `total_extra_data_charges` | Total charges for extra data usage. |
| `total_long_distance_charges` | Total long-distance charges. |
| `total_revenue` | Total revenue amount attributed to the customer in this source table. |

## 5. `churn_status.csv`

Customer status, satisfaction and churn classification information.

| Column | Meaning |
|---|---|
| `customer_id` | Customer identifier used to join this table to the other customer-level tables. |
| `count` | Record count field; normally 1 for each source record. |
| `quarter` | Reporting quarter associated with the record. |
| `satisfaction_score` | Customer satisfaction score recorded in the source data. |
| `customer_status` | Customer's status, such as Stayed, Joined or Churned. |
| `churn_label` | Text churn outcome (`Yes` / `No`). |
| `churn_value` | Numeric churn outcome indicator (1 / 0). |
| `churn_score` | Source-provided churn score. |
| `cltv` | Customer lifetime value (CLTV) value supplied in the source data. |
| `churn_category` | Broad category assigned to the churn reason. |
| `churn_reason` | Recorded reason associated with churn. |

## 6. `churn_population.csv`

ZIP-code-level population lookup data.

| Column | Meaning |
|---|---|
| `count` | Record count field in the source table. |
| `zip_code` | ZIP / postal code identifying the geographic area. |
| `population` | Population of the ZIP-code area. |

## Important notes

- `customer_id` is the common identifier used to combine the five customer-level tables: `customer_churn`, `churn_demographics`, `churn_location`, `churn_services` and `churn_status`.
- `churn_population.csv` is not customer-level data. Its `zip_code` field can be used to associate population with a customer's ZIP code.
- Several attributes appear in more than one source table (for example, `gender`, `tenure_months`, `contract`, `monthly_charges` / `monthly_charge`, and churn fields). They are retained as provided in the source files; use the SQL joining logic and analysis requirements to decide which source field to use.
- Boolean-style fields commonly use `Yes` and `No`, while some categorical fields may contain values such as `No internet service`, `No phone service` or `None`.
- Monetary fields are represented as numeric values in the source CSVs. The source schema does not explicitly state a currency symbol in the files.
- This dictionary describes the columns present in the supplied CSV files. It does not redefine or transform the source data.
