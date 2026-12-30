# AI-Powered Revenue Engine: Integrating Marketing Mix Modeling with Churn Prediction

**Author:** A. Sri Varshini  
**Tech Stack:** Python (Pandas, NumPy, Statsmodels, Scikit-Learn, Matplotlib), MySQL, Microsoft Excel (PivotTables, Slicers, What-If Modeling)

## Overview
Marketing teams often scale ad channels with low upfront Customer Acquisition Cost (CAC) without checking whether those cohorts stay active. This project links macro-level **Marketing Mix Modeling (MMM)** with micro-level **Churn & Lifetime Value (LTV) Prediction** to allocate ad spend toward net long-term profit.

![Executive Summary](revenue_engine_executive_summary.png)

## Interactive Excel Dashboard
![Excel Executive Dashboard](excel_dashboard_preview.png)

## Methodology
1. **Relational Data Engineering (`weekly_marketing_mmm.csv`):** 104 weeks of multi-channel ad spend linked to 5,000 customer CRM records with channel-specific retention and purchase dynamics.
2. **Econometric MMM (`mmm_channel_summary.csv`):** Applied geometric adstock carryover and log saturation curves in OLS regression (**Adj. R² = 0.983**, **Durbin-Watson = 1.930**) to estimate incremental conversions, blended CAC, and marginal CAC.
3. **Churn & CLV Prediction (`scored_customers_crm.csv`):** Engineered RFM quintile scores and monthly revenue velocity metrics to train a Random Forest Classifier (**0.910 ROC-AUC**, **85% accuracy**), scoring churn probability and predicted 12-month LTV per customer.
4. **MySQL & Excel Revenue Engine (`analytics_queries.sql`, `AI_Revenue_Engine_BI.xlsx`):** Loaded scored tables into MySQL for VIP retention views and built an interactive Excel dashboard with PivotTables, slicers, and a live What-If budget reallocation simulator.

## Key Results (104-Week Steady State)

| Channel | Blended CAC | Churn Rate | Predicted 12M LTV | LTV : CAC | Reallocation Profit Delta |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Search Ads** | $47.10 | 5.4% | $1,668.34 | **35.4x** | +$3.25M |
| **Email** | $28.44 | 3.4% | $1,740.72 | **61.2x** | +$2.65M |
| **Display Ads** | $39.41 | 40.6% | $397.36 | **10.1x** | $0.00 (Held Constant) |
| **Paid Social** | $38.83 | 54.9% | $230.85 | **5.9x** | -$0.47M (30% Spend Cut) |

* **Key Insight:** Shifting 30% of Paid Social's weekly spend into Search Ads (about 22% of Paid Social's spend) and Email (about 8%) yields **+$5.43M in projected 104-week net profit** at **$0.00 extra ad spend** (`$5,429,867.26` in Python; `$5,429,876.23` in Excel due to 4-decimal OLS coefficient rounding).

## Files in This Repository
* `01_Data_Generation_and_MMM.ipynb` — End-to-end Python pipeline (data simulation, OLS MMM, Random Forest churn model, budget simulator)
* `AI_Revenue_Engine_BI.xlsx` — Interactive Excel executive dashboard, PivotTable, slicers, and live What-If simulator
* `load_ai_revenue_engine.sql` & `analytics_queries.sql` — MySQL database loader, High-Risk VIP retention query, and BI view
* `weekly_marketing_mmm.csv`, `mmm_channel_summary.csv`, `scored_customers_crm.csv`, `churn_ltv_summary.csv`, `revenue_engine_master.csv`, `budget_reallocation_sim.csv` — Raw, summary, and model-scored datasets powering the dashboard
