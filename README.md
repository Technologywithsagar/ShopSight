# ShopSight: E-commerce Sales Analysis

An end-to-end analysis of sales, profit and customers for an Indian e-commerce marketplace (2023–2025).

**Note:** the data is synthetic (Kaggle: Indian E-Commerce Sales & Customer Analytics). The findings do not describe any real company or the real Indian market.

## Dashboard
![Dashboard](images/dashboard.png)

## Questions
1. Which states bring the most revenue?
2. How does revenue change month by month?
3. Which product categories are the most profitable?
4. How many customers order more than once?
5. What share of orders are cancelled or returned?

## Tools
Python (pandas, matplotlib), MySQL, Excel (pivot tables), Power BI (DAX)

## Data model
![ER diagram](images/er_diagram.png)

## Steps
1. Checked keys, duplicates and missing values.
2. Cleaned the data in pandas.
3. Explored it with charts.
4. Loaded it into MySQL and wrote analysis queries (joins, CTE, window functions).
5. Cross-checked totals in Excel.
6. Built the Power BI dashboard.

## Findings (delivered orders)
- Revenue ₹208.43 crore from 80,679 orders; average order value ₹25,835.
- Maharashtra is the top state (about 14% of revenue).
- Electronics brings about half of item revenue but only about 4% of profit (0.6% margin).
- Electronics lines with discounts of 15% or more lose money.
- Fashion gives the most profit (about 24% of total).
- About 78% of buying customers have more than one delivered order.
- Of all orders, 8.1% were cancelled and 6.7% returned.

## Suggestion
Limit heavy discounts on Electronics and test the effect on sales volume.

## Notes and limits
- Revenue includes tax and shipping. Category revenue and profit are item level, without them.
- RFM segmentation and cohort analysis are not done yet.

## Folders
- `Notebooks/` Python notebooks
- `Sql/` SQL queries
- `powerbi/` dashboard file
- `images/` screenshots
