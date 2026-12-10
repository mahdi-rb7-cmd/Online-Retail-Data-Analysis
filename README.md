# Online Retail Data Analysis

## Project Overview

This project analyzes transactional data from a UK-based online retailer between December 2009 and December 2011.

The objective is to investigate sales performance, product and geographic trends, and customer purchasing behavior using SQL and Python, and to derive actionable business insights from the data.

The project covers data preparation, exploratory data analysis, sales analysis, customer retention, and RFM-based customer segmentation.

## Business Questions

The analysis aims to answer the following questions:

- How do sales vary over time, and are there observable monthly trends?
- Which countries contribute the most to revenue?
- Which products generate the highest revenue and sales volume?
- How concentrated is revenue among customers?
- What proportion of identified customers make repeat purchases?
- How does customer retention vary across acquisition cohorts?
- Can RFM analysis identify distinct customer segments based on purchasing behavior?

## Dataset

The dataset used in this project is **Online Retail II**, obtained from the UCI Machine Learning Repository.

- **Source:** [UCI Machine Learning Repository – Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
- **Period:** December 2009 – December 2011
- **Description:** Transactional records from a UK-based online retailer, including invoice details, product information, quantities, prices, customer identifiers, and countries.

The dataset is publicly available and can be downloaded from the original source.

## Tools & Technologies

- **SQL Server:** Data preparation, filtering, aggregation, and analytical views.
- **Python:** Data analysis, exploratory data analysis, visualization, cohort retention analysis, and RFM segmentation.
- **Pandas & NumPy:** Data manipulation and numerical analysis.
- **Matplotlib & Seaborn:** Data visualization.
- **Git & GitHub:** Version control and project hosting.

## Project Workflow

1. **Data Preparation (SQL Server)**
   - Combined the two dataset periods.
   - Filtered cancellations and invalid sales records for the analytical sales dataset.
   - Created an analytical sales view excluding cancellation invoices and records with non-positive quantities or    prices, while preserving the original tables.
   - Created aggregated views for monthly, country, product, customer, and order-level analysis.

2. **Exploratory Data Analysis (Python)**
   - Examined data types, missing values, distributions, and outliers.
   - Investigated sales trends, geographic distribution, and product performance.

3. **Customer Analysis (Python)**
   - Analyzed repeat purchasing behavior.
   - Evaluated cohort-based customer retention.
   - Applied RFM analysis to segment identified customers.

4. **Business Interpretation**
   - Summarized findings and developed recommendations based on observed patterns.

## Key Findings

- **Sales Trends:** November was the highest-revenue month in both 2010 and 2011.
- **Geographic Concentration:** The United Kingdom accounted for approximately 85.2% of total revenue.
- **Customer Concentration:** The top 10 identified customers contributed approximately 15.9% of identified-customer revenue.
- **Repeat Purchasing:** Approximately 72.4% of identified customers made more than one purchase during the observation period.
- **Customer Segmentation:** RFM analysis classified approximately 29.8% of identified customers as Champions, accounting for 75.3% of identified-customer revenue.

## Repository Structure

- `Data/` – Locally stored analytical CSV exports.
- `SQL/` – SQL scripts used for data preparation and analytical views.
- `Python/` – Jupyter notebooks and shared data-loading code.
- `README.md` – Project overview and summary.
- `Business_Findings.md` – Detailed findings, interpretations, and recommendations.

## Limitations

- December 2011 contains incomplete monthly data, with transaction data available only until December 9, 2011.
- Customer-level analysis excludes transactions without an identified CustomerID.
- Revenue represents gross line-item sales value, not profit (Revenue = Quantity × Unit Price).
- The dataset covers a limited observation period (around two years) and does not establish long-term trends or causality.
- RFM segments are based on relative customer rankings and manually defined rules; they are descriptive rather than predictive.
- The dataset contains operational records and anomalies that require careful interpretation.