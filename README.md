 # E-Commerce Customer Retention, RFM Segmentation & Revenue Leak Analysis

An end-to-end Data Analytics project built with **Python (Pandas, NumPy, Matplotlib, Seaborn)**, **MySQL**, and **Power BI** to analyze customer retention, product return leakage, and revenue performance across 5,000+ customers and 22,000+ orders.

## Project Workflow
1. **Data Generation & Cleaning (Python):** Generated a 3-table Star Schema dataset (`customers`, `products`, `orders`), handled missing `acquisition_channel` values, removed duplicate `order_id` entries, and engineered `order_month` for cohort/trend analysis.
2. **Exploratory Data Analysis (Python):** Built a 4-panel visual (`ecommerce_eda.png`) comparing category revenue, return rates, return reasons, and monthly order trends.
3. **Database & Business Queries (MySQL):** Loaded cleaned CSVs into a relational Star Schema and executed 12 SQL queries covering `JOIN`s, `CTEs`, `CASE WHEN`, `HAVING`, subqueries, and window functions (`NTILE`, `LAG`, `LEAD`, `DENSE_RANK`, `ROW_NUMBER`, running totals) for RFM segmentation and revenue-leak root-cause analysis.
4. **Interactive Dashboard (Power BI):** Created DAX measures (`Total Customers`, `Total Orders`, `Net Revenue`, `Lost Revenue`, `Return Rate %`, `AOV`) with dynamic slicers for city, category, and acquisition channel.

## Key Insights
- **Fashion** drives the highest return rate (~26%), making *Size/Fit Issue* the leading source of revenue leakage.
- **RFM Segmentation** isolates *Champions*, *Loyal*, *At-Risk*, and *Lost* customer tiers to target retention offers effectively.

## Repository Contents
- `E_Commerce.ipynb` — Python data generation, cleaning, and EDA notebook
- `ecommerce_queries.sql` — MySQL schema creation, CSV import, and Q1–Q12 analytical queries
- `Ecommerce_Retention_And_Return_Dashboard.pbix` — Power BI dashboard file
- `ecommerce_eda.png` — Python EDA summary charts
- `dashboard_screenshot.png` — Power BI executive report preview

## Dashboard Preview
## Dashboard Preview
![Power BI Dashboard](Dashboard.png)

## Exploratory Data Analysis (Python)
![Python EDA Charts](Charts.png)

