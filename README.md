# Global Layoffs Data Analysis | SQL + Power BI

An end-to-end data analytics project examining global workforce reductions (2020–2023) across companies, industries, and countries. Built using **MySQL** for data cleaning and exploratory analysis, paired with an interactive two-page **Power BI** dashboard for business reporting.

---

## Project Overview

Global companies experienced widespread workforce reductions driven by post-pandemic restructuring, macroeconomic slowdowns, and shifting market conditions. This project transforms raw layoff records into a clean analytical dataset, uncovers key trends through SQL queries, and presents actionable visuals in Power BI.

### Key Findings
* **Overall Scale:** **383,159** (~**384K**) total layoffs analyzed across **~2,000** companies and **51** countries.
* **Peak Monthly Surge:** **January 2023** recorded the highest single-month layoffs at **84,714**, marking the peak of the tech and corporate slowdown.
* **Geographic Concentration:** The **United States** led all countries with **256,559** layoffs, driven heavily by major technology and consumer enterprises.
* **Top Industry & Company:** The **Consumer** sector experienced the highest total layoffs (**45,182**), while **Amazon** recorded the largest company-level reductions (**18,150** employees).
* **Complete Shutdowns:** **115–116** companies underwent **100%** workforce layoffs, reflecting full business closures.

---

## Repository Structure

```text
global-layoffs-sql-powerbi/
├── Data/
│   ├── Raw/
│   │   └── layoffs.csv
│   └── Processed/
│       └── layoffs_cleaned.csv
├── SQL/
│   ├── 01_data_cleaning.sql
│   └── 02_eda_queries.sql
├── PowerBI/
│   ├── Global_Layoffs_Analysis_PowerBI.pbix
│   └── Dashboard_Screenshots/
│       ├── page1_executive_overview.png
│       └── page2_regional_funding.png
└── README.md
```

---

## Dashboard Preview

### Page 1 – Global Layoff Overview (2020–2023)
![Global Layoff Overview](PowerBI/Dashboard_Screenshots/page1_executive_overview.png)

### Page 2 – Regional & Funding Analysis
![Regional and Funding Analysis](PowerBI/Dashboard_Screenshots/page2_regional_funding.png)

---

## Workflow & Methodology

### 1. Data Cleaning (`SQL/01_data_cleaning.sql`)
* Created staging tables (`layoffs_staging`, `layoffs_staging2`) to keep the raw source data intact.
* Removed duplicate records using `ROW_NUMBER()` partitioned across all key attributes.
* Standardized company names (`TRIM`) and unified inconsistent industry labels (e.g., grouping `Crypto Currency` and `CryptoCurrency` under `Crypto`).
* Populated missing industry fields via self-joins on matching company records.
* Converted text dates into SQL `DATE` format (`STR_TO_DATE`) and removed records missing both `total_laid_off` and `percentage_laid_off`.

### 2. Exploratory Data Analysis (`SQL/02_eda_queries.sql`)
* Evaluated peak single-event layoffs and identified companies with **100%** workforce reductions.
* Ranked top companies, industries, and countries by cumulative layoffs.
* Analyzed yearly and monthly layoff trajectories, yearly top-5 company rankings (`DENSE_RANK()`), and cumulative monthly rolling totals using window functions.

### 3. Interactive Power BI Dashboard (`PowerBI/`)
* **Page 1 – Executive Overview:** KPI summary cards, Monthly Layoff Trend line chart, Top 10 Companies bar chart, Industry Share breakdown, and interactive Year/Country slicers.
* **Page 2 – Regional & Funding Analysis:** Top Countries by Total Funds Raised, Top Industries by Total Funds Raised, and a Global Layoff Distribution Map with cross-filtering.

---

## Tools & Skills Demonstrated
* **MySQL & MySQL Workbench:** Data cleaning, staging tables, self-joins, `CASE` aggregations, CTEs, and Window Functions (`ROW_NUMBER`, `DENSE_RANK`, rolling `SUM`).
* **Power BI:** Data modeling, KPI cards, trend analysis, geographic mapping, interactive slicers, and report layout design.
* **GitHub:** Structured project documentation and version control.

---
