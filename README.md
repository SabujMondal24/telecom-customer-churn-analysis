# Telecom Customer Churn Analysis

An end-to-end churn project: **MySQL** for data preparation and analysis, an 8-page **Power BI** dashboard for reporting, and **Python machine learning** to score every customer's churn risk.

![Executive Overview page of the Power BI dashboard](docs/images/dashboard-executive-overview.png)

## Business problem

Churn is expensive. In this dataset, **26.6% of customers left**, taking **about $139K of monthly recurring charges (30.5% of the total $456K)** with them. The goals of this project are to:

1. Find out **who** churns and **why**.
2. Estimate **which current customers are most at risk**.
3. Turn the findings into **specific retention actions**.

## Key findings

| Finding | Number |
|---|---|
| Customers analysed | 7,032 (11 records with blank `total_charges` excluded from 7,043) |
| Customers churned | 1,869 (**26.6%**) |
| Monthly charges lost to churn | ~$139K of ~$456K (**30.5%**) |

**Churn drivers (churn rate by segment)**

| Driver | Highest-risk segment | Lowest-risk segment |
|---|---|---|
| Contract | Month-to-month: **42.7%** | Two-year: **2.8%** (one-year: 11.3%) |
| Tenure | First 12 months: **47.7%** | 49+ months: **9.5%** |
| Payment method | Electronic check: **45.3%** | Credit card (auto): 15.3% |
| Internet type | Fiber optic: **40.7%** | DSL: 18.6% |
| Online security | No add-on: **41.8%** | With add-on: 14.6% |
| Tech support | No add-on: **41.6%** | With add-on: 15.2% |
| Dependents | No dependents: 32.6% | Dependents: **6.5%** |
| Senior citizen | Senior: **41.7%** | Non-senior: 23.7% |
| Promotional offer | Offer E: **53.1%** | Offer A: 6.7% |

**Why customers say they left** (1,869 churned customers)

- **45%** left for a **competitor**, mostly because of faster speeds, more data or a better offer.
- **17%** cited the **attitude** of support staff or the provider.
- **16%** cited **dissatisfaction** with the service.
- Only **11%** cited **price**.

The takeaway is that this is mostly a **competitiveness and service-experience problem**, not a pricing problem.

## Recommendations

1. **Move month-to-month customers onto longer contracts.** Month-to-month customers churn at 42.7%, against 11.3% on one-year and 2.8% on two-year contracts. Offer a loyalty discount or a free add-on for committing to 12+ months, aimed first at customers in their first year.

2. **Put an onboarding programme around the first 12 months.** Nearly half (47.7%) of customers who are under a year old churn. Schedule welcome calls, check-ins at months 3 and 6, and a speed or usage review before the first anniversary.

3. **Bundle security and tech support with fiber plans.** Customers without online security or tech support churn at about 42%, versus about 15% with them. Fiber customers churn at 40.7%. Include these add-ons free for the first 6 months on fiber plans, then measure whether churn drops.

4. **Move electronic-check payers to automatic payment.** They churn at 45.3%, roughly three times the rate of automatic-payment customers (15–17%). Offer a small bill credit for switching to bank transfer or card. Payment friction may be part of the cause, and the method is also a cheap, visible flag for risk.

5. **Respond to competitor offers.** Competitors account for 45% of churn, mainly on speed and data. Benchmark fiber speeds and data allowances against local competitors, and give the retention team a counter-offer (speed upgrade or more data) for customers who say they are thinking of leaving.

6. **Invest in support quality.** Staff attitude is the single most common churn reason (192 customers). Add support coaching, track first-contact resolution, and route high-risk customers to experienced agents.

7. **Review Offer E.** Customers on Offer E churn at 53.1%, while Offer A churns at 6.7%. Find out whether Offer E is attracting short-term bargain hunters and either redesign it or stop it.

8. **Target the high-risk list first.** The model scores every customer into a Low, Medium or High risk tier (`outputs/churn_scored.csv`). Of 7,032 customers, **1,622 are High risk, and they hold about $123K of monthly charges**. Start retention outreach there.

## Tools and technologies

| Area | Tools |
|---|---|
| Data preparation and analysis | MySQL (joins, views, aggregate and window queries) |
| Business intelligence | Power BI, DAX |
| Machine learning | Python, pandas, scikit-learn, XGBoost |
| Environment | Jupyter Notebook |

## Project structure

```text
telecom-churn-analysis/
├── data/
│   ├── raw/                  # Original CSV source tables
│   └── README.md             # Dataset and column dictionary
├── sql/                      # Import, joining and analysis scripts (run in order)
├── powerbi/                  # .pbix report, PDF export, DAX measures, column reference
├── notebooks/                # Churn prediction notebook
├── outputs/                  # Customer risk scores, evaluation, feature importance
├── docs/images/              # Dashboard preview images
└── README.md
```

## Project workflow

### 1. Data preparation and SQL analysis

The source CSV tables are loaded into MySQL. `sql/01_import_and_joining.sql` creates the `customer_churn_db` database and builds the `customer_churn_full` view by joining customer, location, demographic, service and churn-status data on `customer_id`. The remaining scripts cover churn patterns, demographics, location, service adoption, usage, and billing and payment behaviour.

### 2. Power BI dashboard

Eight pages: Executive Overview, Customer Profile, Services & Usage, Billing & Payment, Churn Analysis, Root Cause Analysis, Predictive Analysis, and Insights & Recommendations. The `.pbix`, a PDF export, DAX measures and a column reference are in `powerbi/`.

![Predictive Analysis page of the Power BI dashboard](docs/images/dashboard-predictive-analysis.png)

### 3. Machine learning

`notebooks/churn_prediction.ipynb` prepares the data, then trains and compares Logistic Regression, Naive Bayes, KNN, Decision Tree, SVM, Random Forest and XGBoost. The tuned models use GridSearchCV with F1 scoring, and the train/test split is stratified (80/20). Leakage columns (`churn_value`, `churn_score`, `cltv`, `churn_reason`, `churn_category`, `customer_status`), identifiers, and highly redundant features were removed before modelling.

**Final model results (test set, 1,407 customers)**

| Metric | Value |
|---|---|
| Accuracy | 95.9% |
| Precision | 91.4% |
| Recall | 93.3% |
| F1 score | 92.3% |
| ROC-AUC | 0.990 |
| Confusion matrix | 1,000 TN · 33 FP · 25 FN · 349 TP |

In plain terms, the model catches 349 of the 374 customers who actually churned.

> **Important limitation: `satisfaction_score`.** This feature accounts for about 49% of the model's feature importance. In this dataset every customer who scored 1 or 2 churned and every customer who scored 4 or 5 stayed. That pattern suggests the survey was collected close to, or after, the churn decision, so the score above is probably inflated compared with real-world performance. A model meant to *predict* churn in advance should be retrained without the satisfaction score, and its metrics should be treated as the realistic benchmark. Besides satisfaction, the next most important features are `number_of_referrals`, `tenure_months`, `contract` and `total_charges`.

## Data overview

7,043 customer records across six related CSV tables (customer master, demographics, location, services, churn status, and ZIP-code population). 11 records have blank `total_charges` and are excluded, leaving 7,032 customers. See [`data/README.md`](data/README.md) for every table and column.

## How to reproduce

1. Create the MySQL database and import the CSVs from `data/raw/`.
2. Update the file paths in the SQL import script and the Power BI data source.
3. Run the SQL scripts in `sql/` in numerical order.
4. Open `powerbi/churn_analysis.pbix` in Power BI Desktop and refresh the data.
5. Open `notebooks/churn_prediction.ipynb`. Set your MySQL credentials as environment variables (`DB_USER`, `DB_PASSWORD`, `DB_HOST`) rather than typing them into the notebook.

## Limitations and next steps

- Remove `satisfaction_score` and report the realistic, pre-churn model alongside the current one.
- Choose the final model using cross-validation, and use the test set only once at the end.
- Add a Streamlit app so a retention team can score a customer interactively.
- Measure retention actions with an A/B test (for example, a free security add-on for new fiber customers), since this dataset shows correlation rather than causation.
