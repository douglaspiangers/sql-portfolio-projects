# SQL Portfolio Projects

Three focused SQL projects using the **Contoso Retail DW** database, each solving a real business problem with a specific technique.

---

## Projects

### Project 1 — Product Performance Analysis · CTE
`project_01_product_performance_cte.sql`

**Business problem:** The commercial team needs to know which products sell above or below the monthly average — to decide which to promote and which to review.

**Technique:** Common Table Expression (CTE)  
**Tables:** FactSales, DimProduct

---

### Project 2 — Monthly Revenue Trend · Window Functions
`project_02_monthly_sales_trend_windowfn.sql`

**Business problem:** The finance team needs to track revenue month by month, identifying growth and drop periods with the exact percentage change versus the previous month.

**Technique:** Window Functions — LAG, AVG() OVER()  
**Tables:** FactOnlineSales

---

### Project 3 — Revenue by Category & Channel · JOINs
`project_03_sales_by_category_channel_joins.sql`

**Business problem:** The sales team needs to understand which combination of sales channel and product category drives the most revenue — to focus commercial efforts where the return is highest.

**Technique:** Multiple INNER JOINs  
**Tables:** FactSales, DimProduct, DimProductSubcategory, DimProductCategory, DimChannel

---

## Database

All projects run on **ContosoRetailDW** — a Microsoft sample data warehouse simulating a retail company's sales, products, channels, and promotions.

## How to Run

1. Restore `ContosoRetailDW` in SQL Server Management Studio (SSMS)
2. Open the desired `.sql` file
3. Execute with `F5`
