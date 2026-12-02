# Ecommerce Sales Analysis

An end-to-end beginner portfolio project using SQL, Excel and Power BI to analyze 1,500 fictional ecommerce transactions from India (2025).

## Project objective
Analyze revenue, cost, profit, profit margin, product/category performance, monthly trends, city performance, payment methods and order fulfilment status.

## Dataset
- Rows: 1,500
- Columns: 15
- Period: January–December 2025
- Geography: 10 Indian cities
- Note: This is synthetic practice data, not real company/customer data.

## Key business metrics
| Metric | Result |
|---|---:|
| Total Revenue | ₹31,070,428.50 |
| Total Cost | ₹25,692,992.00 |
| Total Profit | ₹5,377,436.50 |
| Profit Margin | 17.31% |
| Total Orders | 1,500 |
| Delivered | 996 (66.40%) |
| Cancelled | 264 (17.60%) |
| Returned | 240 (16.00%) |

## Repository contents
- `ecommerce_sales.csv` — source dataset
- `analysis_queries.sql` — MySQL analysis queries
- `Ecommerce_Sales_Analysis.xlsx` — dashboard and analysis workbook
- `POWER_BI_GUIDE.md` — instructions and DAX measures for Power BI
- `Project_Report.pdf` — written summary and findings

## Tools
MySQL, Microsoft Excel, Power BI Desktop.

## How to use
1. Import `ecommerce_sales.csv` into a MySQL table named `ecommerce_sales` in schema `ecommerce_projects`.
2. Run the queries in `analysis_queries.sql`.
3. Open the Excel workbook and review Dashboard and analysis sheets.
4. Follow `POWER_BI_GUIDE.md` to build and save the interactive Power BI report.

## Important note
The workbook and report are generated from the supplied dataset. SQL query scripts are included for reproducibility. Power BI `.pbix` file is not included; create it in Power BI Desktop using the guide.
