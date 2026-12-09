# E-Commerce-Pricing-Strategy
# E-commerce Pricing Strategy & Revenue Optimization

An end-to-end data analytics project using **Python, MySQL, and Power
BI** to analyze e-commerce sales, product profitability, pricing
patterns, and discount performance to support data-driven business
decisions.

## Dataset

The cleaned dataset is available through Google Drive:

**[Download the Dataset][(PASTE_YOUR_GOOGLE_DRIVE_LINK_HERE)**](https://drive.google.com/file/d/1YZ0AE8KsqtysI8BIyXsJtvCmOVD0XCh1/view?usp=sharing)

> Replace the placeholder above with your Google Drive sharing link. Set
> access to **Anyone with the link -- Viewer** so others can access it.

The final cleaned dataset contains approximately **397,569 rows and 21
columns**, combining order-item transaction data with product catalog
details.

## Tools & Technologies

-   **Python:** Data cleaning, exploratory data analysis, calculations,
    and visualizations
-   **Pandas & NumPy:** Data manipulation and numerical analysis
-   **Matplotlib:** Data visualization
-   **MySQL:** Data storage and SQL-based business analysis
-   **Power BI:** Interactive dashboard and KPI reporting

## Project Overview

The objective was to understand what drives e-commerce revenue and
profit, evaluate discount performance, and explore how product pricing
and costs relate to profitability.

### 1. Python --- Data Cleaning & Analysis

-   Loaded and explored the source CSV files.
-   Checked missing values and duplicate records.
-   Combined order-item data with product catalog information.
-   Analyzed product-wise revenue and profit.
-   Evaluated discount impact on sales and profit.
-   Explored pricing and profitability patterns.
-   Created visualizations for discount vs. profit, top products by
    revenue and profit, and product price vs. profit.
-   Exported the cleaned dataset for SQL analysis.

### 2. MySQL --- Data Management & SQL Analysis

-   Created the `ecommerce_pricing_analysis` database.
-   Created and populated the `ecommerce_data` table.
-   Imported the cleaned dataset.
-   Analyzed overall business performance, category-wise sales and
    profit, top- and bottom-performing products, discount impact, profit
    margins, and pricing/cost relationships.

### 3. Power BI --- Interactive Dashboard

Created a two-page report:

**Page 1: Business Overview** - Total Sales - Total Profit - Total
Orders - Total Quantity Sold - Total Products - Average Discount -
Profit Margin %

**Page 2: Pricing Analysis** - Category-wise Sales & Profit - Top 10
Products by Revenue - Top 10 Products by Profit - Discount Category-wise
Sales & Profit - Profit Margin by Discount Category - Product Price
vs. Profit - Product Cost vs. Profit - Top 10 Products by Quantity
Sold - Category-wise Profit Margin

The report also includes page navigation. Monthly sales and profit trend
charts are planned for a future update if a reliable order-date field
becomes available.

## Key Business Questions

-   Which product categories contribute the most to sales and profit?
-   Which products are the strongest and weakest performers?
-   How do discounts relate to sales and profitability?
-   Which discount categories generate better profit margins?
-   How do product prices and costs relate to profit?
-   Which products sell the highest quantities?

## Suggested Repository Structure

``` text
E-commerce-Pricing-Strategy/
│
├── Python/
│   └── notebooks/
├── SQL/
│   └── ecommerce_analysis_queries.sql
├── PowerBI/
│   ├── ecommerce_dashboard.pbix
│   └── screenshots/
└── README.md
```

Update the example folder and file names to match your actual
repository. The large dataset is linked above instead of being uploaded
directly to GitHub.

## Conclusion

This project demonstrates an end-to-end analytics workflow: preparing
and analyzing data with Python, performing business analysis with MySQL,
and presenting insights through a Power BI dashboard. It provides a
foundation for data-driven decisions related to product performance,
pricing, discounts, and profitability.

## Future Improvements

-   Add monthly sales and profit trends when a reliable order-date field
    is available.
-   Enhance dashboard interactivity and formatting.
-   Extend the analysis with additional pricing and profitability
    recommendations.

------------------------------------------------------------------------

**Project:** E-commerce Pricing Strategy & Revenue Optimization\
**Technologies:** Python \| Pandas \| NumPy \| Matplotlib \| MySQL \|
Power BI


