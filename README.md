# Retail Sales Analysis

## Project Overview

Retail Sales Analysis is a data analytics project developed using PostgreSQL and Power BI. The project focuses on analyzing retail sales data to understand business performance, profitability, customer behavior, product performance, and regional sales trends.

The goal is to transform raw retail data into meaningful business insights using SQL queries and interactive Power BI dashboards.

## Tools & Technologies

- **PostgreSQL:** Data exploration, data quality checks, SQL analysis, CTEs, window functions, and views.
- **Power BI:** Interactive dashboards and data visualization.
- **SQL:** Data aggregation, filtering, grouping, ranking, and business KPI calculations.

## Dataset Overview

The project uses the Superstore retail dataset containing information about:

- Orders and shipping details
- Customer information
- Product categories and subcategories
- Sales and profit
- Quantity and discount
- Region, state, and city

## Power BI Dashboard

The report contains three pages:

1. **Executive Sales Dashboard**
2. **Sales Analysis Dashboard**
3. **Customer Analytics Dashboard**

## SQL Analysis Performed

- Dataset exploration and structure analysis
- Missing-value checks
- Duplicate record analysis
- Total sales and total profit analysis
- Total orders and customer analysis
- Average Order Value (AOV)
- Profit margin analysis
- Regional sales and profit analysis
- Category and subcategory analysis
- Top-performing and low-profit product analysis
- Monthly, quarterly, and yearly sales analysis
- Customer and segment analysis
- Product ranking using RANK() and DENSE_RANK()
- CTE-based top-five product analysis

## SQL Views Created

Five PostgreSQL views were created for Power BI reporting:

| View Name | Purpose |
|---|---|
| vw_sales_summary | Overall business KPIs |
| vw_region_performance | Regional sales and profit |
| vw_category_performance | Category performance |
| vw_customer_summary | Customer-level performance |
| vw_monthly_sales | Monthly sales and profit trends |

## Project Structure

```text
Retail-Sales-Analysis/
│
├── PowerBI/
│   └── Retail_Sales_Dashboard.pbix
│
├── SQL/
│   └── retail_sales_analysis.sql
│
├── Screenshots/
│   ├── Executive_Sales_Dashboard.png
│   ├── Sales_Analysis_Dashboard.png
│   └── Customer_Analytics_Dashboard.png
│
├── Documentation/
│   └── Retail_Sales_Analysis_Documentation.pdf
│
├── README.md
└── README.pdf
```

## Key Learning Outcomes

- Practical experience with PostgreSQL.
- Understanding of data quality and data exploration.
- Applying SQL aggregate functions, joins where applicable, CTEs, and window functions.
- Creating analytical SQL views.
- Connecting PostgreSQL with Power BI.
- Developing interactive business dashboards.
- Translating business data into meaningful insights.

## Project Deliverables

- PostgreSQL SQL analysis script
- Power BI dashboard
- Dashboard screenshots
- Project documentation

