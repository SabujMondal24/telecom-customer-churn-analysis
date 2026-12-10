# Telecom Customer Churn Analysis

An end-to-end customer churn analysis project using **MySQL** for data preparation and analysis, **Power BI** for an 8-page reporting dashboard, and **Python machine learning** to estimate customer churn risk.

![Executive Overview page of the Power BI dashboard](docs/images/dashboard-executive-overview.png)

## Key findings

- **1,869 of 7,032 customers churned (26.6%).**
- **Month-to-month contracts churn at 42.7%**, and **fiber optic customers at 40.7%**.
- **Electronic check payers churn at 45.3%**, compared with 15% to 19% for the other payment methods.
- Customers with a satisfaction score of 1 or 2 all churned in this dataset.

## Tools and technologies

| Area | Tools |
|---|---|
| Data preparation and analysis | MySQL, SQL joins, views, aggregate queries |
| Business intelligence | Power BI, DAX |
| Machine learning | Python, pandas, scikit-learn, XGBoost |
| Development environment | Jupyter Notebook |

## Project structure

```text
telecom-churn-analysis/
├── data/
│   ├── raw/                  # Original CSV source tables
│   └── README.md             # Dataset and column dictionary
├── sql/                      # SQL import, joining and analysis scripts
├── powerbi/                  # Power BI report, PDF export and supporting files
├── notebooks/                # Churn prediction notebook
├── outputs/                  # Model scores, evaluation and feature importance
├── docs/
│   └── images/               # Dashboard preview images
└── README.md
```

## Project workflow

### 1. Data preparation and SQL analysis

The source CSV tables are loaded into MySQL. The script `sql/01_import_and_joining.sql` creates the `customer_churn_db` database and builds the `customer_churn_full` view by joining the customer master table with location, demographic, service and churn-status data using `customer_id`.

The remaining SQL scripts explore churn patterns, demographics, location, service adoption, customer usage, and billing and payment behaviour. Run the scripts in numerical order.

### 2. Power BI reporting

The Power BI report contains eight pages:

1. Executive Overview
2. Customer Profile
3. Services & Usage
4. Billing & Payment
5. Churn Analysis
6. Root Cause Analysis
7. Predictive Analysis
8. Insights & Recommendations

The `.pbix` file, PDF export, DAX measures and column-name reference are available in `powerbi/`.

![Predictive Analysis page of the Power BI dashboard](docs/images/dashboard-predictive-analysis.png)

### 3. Machine learning

The notebook `notebooks/churn_prediction.ipynb` prepares the modelling data, trains and tunes Logistic Regression, Decision Tree, Random Forest and XGBoost models using GridSearchCV, evaluates model performance, and generates customer churn-risk scores.

The generated customer scores, model evaluation summary and feature-importance results are stored in `outputs/`.

## Data overview

The raw data contains **7,043 customer records** across multiple related CSV files. The analysis described in this project excludes 11 records with blank `total_charges`, resulting in **7,032 customers** for the reported churn analysis.

See [`data/README.md`](data/README.md) for a description of every source file and its columns.

## How to reproduce

1. Create the MySQL database and import the CSV files from `data/raw/`.
2. Update local file paths in the SQL import script and Power BI data source as needed.
3. Run the SQL scripts in `sql/` in numerical order.
4. Open `powerbi/churn_analysis.pbix` in Power BI Desktop and refresh the data source.
5. Open `notebooks/churn_prediction.ipynb` in Jupyter Notebook and update the input file paths in the first cells before running the notebook.

## Repository contents

This repository includes the source CSV files, SQL scripts, Power BI report and exports, machine-learning notebook, model output files, and dashboard preview images.
