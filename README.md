
# Customer Churn Analysis

An end-to-end churn analysis project: raw data cleaned in Python, explored with SQL, and visualized in an interactive Power BI dashboard.

## Overview

This project analyzes customer churn for a subscription-based service, identifying which customer segments are most likely to churn and why — covering contract type, tenure, payment method, tech support access, and geography.

## Pipeline

1. **Raw data** (`data/raw/Churn_Unclean_Project.xlsx`) — original, unprocessed export with missing values, inconsistent labels, and formatting issues.
2. **Cleaning** (`notebooks/Churn_jupyter.ipynb`) — Python/Pandas notebook that handles missing values, fixes inconsistent categorical labels, and outputs a clean dataset.
3. **Clean data** (`data/clean/Clean_Churn_Data.csv`) — the cleaned, analysis-ready dataset.
4. **SQL analysis** (`sql/churn_sql.sql`) — queries answering key business questions: overall churn rate, churn by contract type/state/payment method, average tenure and monthly charges, high-value customers, and more.
5. **Dashboard** (`dashboard/`) — Power BI dashboard with KPI cards, interactive slicers (Contract Type, Subscription Type, State), and charts breaking down churn across every major dimension.

## Key Findings

- **Overall churn rate: 23.6%** (105 of 445 customers)
- Month-to-month contracts churn more than one- or two-year contracts
- Customers without tech support churn at a noticeably higher rate
- Newer customers (0–12 months tenure) are the highest-risk segment

## Tools Used

- **Excel** — raw data source
- **Python (Pandas, Jupyter)** — data cleaning
- **SQL** — exploratory analysis and business-question queries
- **Power BI** — interactive dashboard and visualization

## Repository Structure

```
churn-analysis-project/
├── data/
│   ├── raw/            # original uncleaned data
│   └── clean/          # cleaned dataset
├── notebooks/           # data cleaning notebook
├── sql/                  # SQL analysis queries
├── dashboard/            # Power BI files and screenshots
└── README.md
```

## How to Reproduce

1. Open `notebooks/Churn_jupyter.ipynb` and run all cells to regenerate the cleaned dataset from the raw Excel file.
2. Load `data/clean/Clean_Churn_Data.csv` into a SQL database and run the queries in `sql/churn_sql.sql`.
3. Open the Power BI file in `dashboard/` to explore the interactive visuals.
