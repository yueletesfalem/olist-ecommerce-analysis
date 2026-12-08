# olist-ecommerce-analysis
# Olist E-Commerce Sales & Operational Performance Analysis

## Project Overview

This end-to-end data analytics project analyzes 99,441 Brazilian e-commerce orders from 2016 to 2018 using PostgreSQL and Tableau.

The objective is to evaluate sales performance, geographic trends, delivery efficiency, and customer satisfaction while identifying opportunities for business improvement.

## Interactive Tableau Dashboard

[View the Interactive Tableau Dashboard](https://public.tableau.com/app/profile/yuele.tesfalem/viz/Olist_Ecommerce_Performance_Extracts/OlistE-CommercePerformance)

The dashboard includes six key performance indicators, five visualizations, an interactive sales year filter, and actionable business recommendations.

## Tools & Technologies

- **PostgreSQL:** Database management, data validation, and business analysis
- **SQL:** Joins, aggregate functions, subqueries, conditional logic, date functions, and views
- **pgAdmin 4:** Database development and query execution
- **Tableau Public:** Interactive data visualization and dashboard development
- **GitHub:** Project documentation and version control

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains nine relational tables:

| Table | Records |
|---|---:|
| Customers | 99,441 |
| Orders | 99,441 |
| Order Items | 112,650 |
| Order Payments | 103,886 |
| Order Reviews | 99,224 |
| Products | 32,951 |
| Sellers | 3,095 |
| Geolocation | 1,000,163 |
| Product Category Translation | 71 |

## Business Objectives

- Identify monthly and annual sales trends.
- Determine the highest-performing product categories.
- Evaluate sales performance across Brazilian states.
- Measure delivery efficiency and identify geographic bottlenecks.
- Examine the relationship between delivery performance and customer satisfaction.
- Develop data-driven business recommendations.

## Project Methodology

### 1. Database Setup

Created a PostgreSQL database and imported nine CSV datasets into relational tables.

### 2. Data Cleaning & Validation

Performed data quality checks to identify:

- Duplicate records
- Missing values
- Invalid numerical values
- Inconsistent timestamps
- Unmatched relationships between tables

Identified data quality limitations and applied appropriate exclusions and handling methods during analysis.

### 3. SQL Business Analysis

Developed 36 SQL queries covering sales, orders, product performance, geographic performance, delivery efficiency, and customer reviews.

### 4. Data Preparation

Created four SQL views to prepare structured datasets for Tableau:

- `tableau_sales`
- `tableau_orders`
- `tableau_delivery`
- `tableau_reviews`

Maintained separate levels of data granularity to prevent double-counting across sales, delivery, and review metrics.

### 5. Tableau Dashboard Development

Developed an interactive dashboard containing:

- Six KPI cards
- Monthly merchandise sales trends
- Top 10 product categories by sales
- Top 10 states by sales
- Longest average delivery times by state
- Average review scores by delivery status
- Interactive sales year filtering

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Merchandise Sales | R$13,221,498.11 |
| Delivered Orders | 96,478 |
| Average Order Value | R$137.04 |
| On-Time Delivery Rate | 93.23% |
| Average Delivery Time | 12.56 days |
| Average Customer Rating | 4.09/5 |

Sales metrics are based on delivered orders and exclude freight charges. Delivery metrics exclude orders without valid delivery timestamps. Average customer rating is calculated across all review records.

## Key Findings

### Sales Performance

Health & Beauty was the highest-performing product category, generating approximately R$1.23 million in merchandise sales.

### Geographic Performance

São Paulo generated approximately R$5.07 million in merchandise sales, accounting for 38.3% of total delivered merchandise sales.

### Delivery Performance

Although 93.23% of eligible deliveries arrived on time, significant differences in average delivery times were observed across Brazilian states.

### Customer Satisfaction

On-time deliveries received an average review score of 4.29, compared with 2.27 for late deliveries. This indicates a strong association between delivery reliability and customer satisfaction.

## Business Recommendations

1. **Optimize inventory:** Prioritize inventory availability across high-performing product categories.

2. **Strengthen regional operations:** Maintain strong fulfillment capacity in São Paulo while exploring growth opportunities in other markets.

3. **Improve delivery reliability:** Investigate logistics bottlenecks in states with longer delivery times and lower on-time delivery rates.

4. **Enhance customer experience:** Proactively communicate delivery delays and monitor customer satisfaction to identify opportunities for service improvement.

## Repository Structure

| File | Description |
|---|---|
| `01_database_setup.sql` | PostgreSQL database schema |
| `02_data_validation.sql` | Data quality and validation queries |
| `03_business_analysis.sql` | 36 SQL business analysis queries |
| `04_tableau_data.sql` | Tableau data preparation and export queries |
| `README.md` | Project documentation and findings |

## How to Reproduce This Project

1. Download the original Olist dataset from Kaggle.
2. Create a PostgreSQL database named `olist_ecommerce`.
3. Execute the database setup script.
4. Import the nine CSV files into their corresponding tables.
5. Execute the data validation script.
6. Run the business analysis queries.
7. Create and export the Tableau data preparation views.
8. Explore the results through the published Tableau dashboard.

Adjust local file paths as necessary before importing or exporting data.

## Analysis Limitations

- The dataset covers partial years in 2016 and 2018, limiting direct annual comparisons.
- Orders with missing delivery timestamps are excluded from delivery performance calculations.
- The relationship between delivery performance and customer satisfaction demonstrates association, not causation.

## Author

**Yuele Tesfalem**

Management Information Systems — San José State University

Interested in Data Analytics, Business Intelligence, and Business Analytics.
