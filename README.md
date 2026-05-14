# SQL Portfolio Projects

Three focused SQL projects using the **Contoso Retail DW** database.
Each project solves a real business problem using a specific SQL technique.

---

## Project 01 — Product Performance Analysis
**Folder:** `01_cte_product_performance/`  
**Technique:** CTE (Common Table Expression)

**Business problem:**
The commercial team needs to know which products sell above or below the monthly average — to decide which to promote and which to review in the mix.

**Files:**
- `query.sql` — CTE that calculates monthly sales per product and classifies each as Above or Below Average
- `chart.png` — Visual output of the query result

![chart](01_cte_product_performance/chart.png)

---

## Project 02 — Monthly Revenue Trend
**Folder:** `02_window_functions_revenue_trend/`  
**Technique:** Window Functions — LAG, AVG() OVER()

**Business problem:**
The finance team needs to track revenue month by month, identifying growth and drop periods with the exact percentage change versus the previous month.

**Files:**
- `query.sql` — LAG function to compare each month against the previous one, with MoM % change and trend classification
- `chart.png` — Visual output of the query result

![chart](02_window_functions_revenue_trend/chart.png)

---

## Project 03 — Revenue by Category and Channel
**Folder:** `03_joins_revenue_by_category_channel/`  
**Technique:** Multiple INNER JOINs

**Business problem:**
The sales team needs to understand which combination of sales channel and product category drives the most revenue — to focus commercial efforts where the return is highest.

**Files:**
- `query.sql` — Four JOINs across FactSales, DimProduct, DimProductSubcategory, DimProductCategory and DimChannel
- `chart.png` — Visual output of the query result

![chart](03_joins_revenue_by_category_channel/chart.png)

---

## Database

All projects run on **ContosoRetailDW** — a Microsoft sample data warehouse simulating a retail company's sales, products, channels, and promotions.

## How to Run

1. Restore `ContosoRetailDW` in SQL Server Management Studio (SSMS)
2. Open the `query.sql` file inside the project folder
3. Execute with `F5`
