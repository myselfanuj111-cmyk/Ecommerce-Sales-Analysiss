# Power BI Dashboard Guide

A ready-made `.pbix` cannot be reliably generated outside Power BI Desktop. Use this guide to build the interactive report from the included CSV.

## Load data
1. Open Power BI Desktop.
2. Select **Get data → Text/CSV**.
3. Choose `ecommerce_sales.csv` and select **Load**.
4. In Power Query, confirm `order_date` is Date; `quantity`, `unit_price`, `discount_pct` are Whole Number; `sales`, `cost`, `profit` are Decimal Number.

## Create measures (Modeling → New measure)
```DAX
Total Revenue = SUM(ecommerce_sales[sales])
Total Cost = SUM(ecommerce_sales[cost])
Total Profit = SUM(ecommerce_sales[profit])
Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)
Total Orders = DISTINCTCOUNT(ecommerce_sales[order_id])
Units Sold = SUM(ecommerce_sales[quantity])
Delivered Orders = CALCULATE([Total Orders], ecommerce_sales[order_status] = "Delivered")
Cancelled Orders = CALCULATE([Total Orders], ecommerce_sales[order_status] = "Cancelled")
Returned Orders = CALCULATE([Total Orders], ecommerce_sales[order_status] = "Returned")
```
Format `Profit Margin %` as Percentage.

## Recommended report layout
- KPI cards: Total Revenue, Total Profit, Profit Margin %, Total Orders.
- Line chart: order_date by month on X-axis; Total Revenue and Total Profit as values.
- Clustered bar chart: category by Total Revenue.
- Bar chart: city by Total Revenue.
- Donut chart: order_status by Total Orders.
- Bar chart: payment_mode by Total Revenue.
- Slicers: city, category, order_status, payment_mode, order_date.

Save as `Ecommerce_Sales_Dashboard.pbix` in the `PowerBI` folder. Add screenshots of the finished report to the repository.
