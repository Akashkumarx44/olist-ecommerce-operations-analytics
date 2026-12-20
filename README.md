# Olist E-commerce Operations & Seller Performance Intelligence

An end-to-end business analytics project analyzing Brazilian e-commerce delivery performance, seller operations, and customer experience using SQL, Python, Pandas, Tableau, and Power BI.

## 1. Project Overview

This independent analytics project uses the Olist Brazilian E-commerce Public Dataset to investigate delivery delays, regional performance, seller-level delivery reliability, and customer review scores.

The objective is to transform raw e-commerce data into actionable operational insights through data validation, ETL, SQL analysis, and interactive dashboards.

## 2. Business Problem

Delivery delays can affect customer satisfaction and operational performance. However, identifying where delays occur and which sellers require attention requires analysis across orders, sellers, customers, and reviews.

This project addresses the following business questions:

- What percentage of delivered orders arrive late?
- How does delivery performance change over time?
- Which customer states experience the highest late-delivery rates?
- Which sellers have consistently high late-delivery rates?
- How are late deliveries associated with customer review scores?
- Which sellers should be prioritized for further investigation?

## 3. Dataset

**Source:** Olist Brazilian E-commerce Public Dataset

**Period:** 2016–2018

**Dataset:** Approximately 100,000 orders across seven relational CSV files.

The analysis uses these datasets:

- Orders
- Order Items
- Customers
- Sellers
- Products
- Payments
- Reviews

Dataset source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management and SQL analysis |
| Python | Data extraction and transformation |
| Pandas | Data cleaning and validation |
| SQLAlchemy | Database connectivity |
| PyMySQL | MySQL connection |
| Tableau Public | Interactive dashboards |
| Power BI Desktop | Interactive business intelligence dashboards |
| DAX | Measures and calculations |
| Power Query | Data transformation |
| GitHub | Project documentation and version control |

## 5. Data Preparation & ETL

### Database Preparation

- Created a MySQL database and seven relational tables.
- Imported the Olist CSV datasets.
- Used staging and NULL handling for date fields during data import.
- Validated table row counts and investigated missing values.
- Corrected incorrectly imported missing product attributes.

### Python ETL

Developed a Python ETL pipeline using Pandas and SQLAlchemy.

The delivery dataset transformation included:

1. Extracting order information from MySQL.
2. Filtering delivered orders with valid actual and estimated delivery dates.
3. Calculating delivery duration in days.
4. Identifying late and on-time deliveries.
5. Validating missing values, duplicate order IDs, and negative delivery durations.
6. Exporting the transformed dataset for analysis.

## 6. Key Performance Indicators

| KPI | Result |
|---|---:|
| Eligible delivered orders | 96,470 |
| Late deliveries | 7,826 |
| On-time deliveries | 88,644 |
| Late delivery rate | 8.11% |
| On-time delivery rate | 91.89% |
| Average delivery duration | 12.56 days |

**Late delivery definition:** An order is classified as late when its actual customer delivery date is later than its estimated delivery date.

Orders without valid actual or estimated delivery dates are excluded from the eligible delivered-order analysis.

## 7. Seller Performance Analysis

Seller performance was evaluated using seller-attributed delivered orders.

To avoid counting multiple items from the same seller within one order multiple times, seller-order combinations were deduplicated.

Sellers were classified using the following project-defined rules:

| Category | Classification rule | Sellers |
|---|---|---:|
| High Priority | At least 100 orders and late rate above 8.11% | 82 |
| Maintain | At least 100 orders and late rate at or below 8.11% | 128 |
| Low Volume | Fewer than 100 orders | 2,760 |

### Seller Performance Summary

| Category | Seller-attributed orders | Late orders |
|---|---:|---:|
| High Priority | 25,628 | 2,885 |
| Maintain | 33,316 | 1,837 |
| Low Volume | 38,867 | 3,122 |
| **Total** | **97,811** | **7,844** |

**Important:** Seller-attributed order counts are not unique platform order counts. An order involving multiple sellers is counted once for each associated seller.

The 8.11% platform late-delivery rate is used as the benchmark for seller classification. The 100-order minimum is a project-defined volume threshold, not an official Olist or Amazon standard.

## 8. Customer Experience Analysis

Review scores were aggregated at order level before being joined with delivery information.

| Delivery status | Reviewed orders | Average review score |
|---|---:|---:|
| On Time | 88,162 | 4.29 |
| Late | 7,661 | 2.57 |

Late deliveries were associated with an average review score 1.72 points lower than on-time deliveries.

This indicates a strong association between delivery performance and customer satisfaction; it does not establish causation.

## 9. Tableau Dashboards

**Explore the interactive dashboards:** [View on Tableau Public](https://public.tableau.com/app/profile/akash.kumar.a6688/viz/ExecutiveDeliveryPerformance/SellerPerformanceCustomerExperience)

### Dashboard 1 — Executive Delivery Performance

Focuses on overall delivery performance and regional trends.

Key components:

- Total delivered orders
- Late delivery rate
- On-time delivery rate
- Average delivery days
- Monthly late-delivery trend
- Regional delivery performance by customer state
- Key insights

Key findings:

- Overall late-delivery rate was 8.11%.
- March 2018 recorded the highest monthly late-delivery rate at 21.36%.
- Alagoas (AL) recorded the highest state-level late-delivery rate at 23.93%.

![Executive Delivery Performance](tableau/screenshots/executive_delivery_performance.png)

### Dashboard 2 — Seller Performance & Customer Experience

Focuses on seller-level delivery reliability and customer reviews.

Key components:

- Seller counts by priority category
- Seller late rate versus order volume scatter plot
- Platform benchmark reference line at 8.11%
- Customer review score comparison by delivery status
- Top sellers to investigate

![Seller Performance & Customer Experience](tableau/screenshots/seller_performance_customer_experience.png)

## 10. Power BI Dashboard — Delivery Performance & Seller Intelligence

Developed an interactive Power BI dashboard to monitor e-commerce delivery performance, identify high-risk customer states, and evaluate seller-level delivery performance.

### Key KPIs

| KPI | Result |
|---|---:|
| Total delivered orders | 96,470 |
| Late deliveries | 7,826 |
| On-time deliveries | 88,644 |
| Overall late delivery rate | 8.11% |

### Dashboard Components

- Overall delivery performance KPI cards.
- Monthly late-delivery rate trend.
- Late delivery counts by customer state.
- Late delivery rates by customer state.
- Top 10 sellers by late delivery orders.
- Seller late delivery rates, considering sellers with at least 50 delivered orders.

The September 2016 data point was excluded from the monthly trend visualization because it contained only one eligible delivered order, which was late. This avoids presenting a low-volume 100% rate as a representative monthly trend. Overall KPI calculations remain unchanged.

### Tools & Technologies

Power BI Desktop, DAX, Power Query, MySQL.

### Dashboard File

`powerbi/Olist_Ecommerce_Delivery_Performance_Dashboard.pbix`

Download the PBIX file from the `powerbi` folder in this repository to explore the interactive dashboard in Power BI Desktop.

![Power BI Dashboard](powerbi/powerbi_dashboard.png)

## 11. Business Recommendations

Based on the analysis:

1. **Prioritize seller investigations:** Review high-volume sellers with late-delivery rates above the platform benchmark.
2. **Monitor delivery trends:** Investigate months with unusually high late-delivery rates to identify operational patterns.
3. **Focus on regional performance:** Examine regions with elevated late-delivery rates to identify potential logistics or operational challenges.
4. **Include customer experience metrics:** Review seller delivery performance alongside customer review scores.
5. **Avoid overreacting to small samples:** Treat low-volume sellers separately because their delivery rates may be based on limited order counts.

These are analytical recommendations for further investigation, not confirmed explanations of the causes of delays.

## 12. Project Limitations

- The dataset represents historical e-commerce transactions from 2016–2018.
- The analysis identifies associations and patterns, not causal relationships.
- Seller-level counts are attributed to each seller and may include the same platform order under multiple sellers.
- The seller classification thresholds are analytical assumptions defined for this project.
- Revenue associated with late orders was not treated as actual financial loss.

## 13. Repository Structure

```text
olist-ecommerce-operations-analytics/
│
├── README.md
├── requirements.txt
├── .gitignore
│
├── data/
│   └── README.md
│
├── python/
│   └── etl_pipeline.py
│
├── sql/
│   ├── 01_delivery_performance.sql
│   ├── 02_monthly_delivery_trend.sql
│   ├── 03_seller_performance.sql
│   ├── 04_seller_priority_summary.sql
│   └── 05_customer_experience.sql
│
├── tableau/
│   ├── olist_analytics_portfolio.twbx
│   └── screenshots/
│       ├── executive_delivery_performance.png
│       └── seller_performance_customer_experience.png
│
└── powerbi/
    └── Olist_Ecommerce_Delivery_Performance_Dashboard.pbix
```

## 14. Project Outcome

This project demonstrates practical experience in:

- Relational data analysis using SQL.
- Data extraction, cleaning, and transformation using Python and Pandas.
- KPI definition and operational performance measurement.
- Seller segmentation and performance analysis.
- Customer review analysis.
- Business-focused dashboard development using Tableau and Power BI.
- Translating analytical findings into operational recommendations.

**Project Type:** Independent Portfolio Project

**Domain:** E-commerce Operations & Business Analytics
