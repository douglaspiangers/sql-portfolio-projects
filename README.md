# SQL Portfolio Projects

Three focused SQL projects using the **Contoso Retail DW** database.
Each project solves a real business problem using a specific SQL technique.

---

## Project 01 — Product Performance Analysis
**Folder:** `01_cte_product_performance/`
**Technique:** CTE (Common Table Expression)

**Business problem:**
The commercial team needs to know which products sell above or below the monthly average, to decide which to promote and which to review in the mix.

**Files:**
- `query.sql` — CTE that calculates monthly sales per product and classifies each as Above or Below Average
- `chart.png` — Visual output of the query result

![chart](01_cte_product_performance/chart.png)

**Insight:** The overall average is 480 units/month, and the split is clear by product type. Flagship electronics carry the volume: Contoso Laptop X9 (820), Contoso Phone Pro (780) and Contoso Desktop G5 (720) all sell well above average. Accessories sit at the bottom, led by Contoso USB Hub at just 195 units, less than half the average.

**Recommendation:** Prioritize promotional budget and shelf placement on the proven above-average SKUs (Laptop X9, Phone Pro, Desktop G5) rather than spreading spend evenly across the catalog. Review the weakest accessories — Contoso USB Hub, Contoso Webcam HD and Fabrikam Router X — for pricing, bundling with a flagship product, or discontinuation.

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

**Insight:** Revenue is strongly seasonal. Both years peak in November–December (around $3.1–3.4M), then crash sharply every January, the single steepest month-over-month drop in the entire two-year series. Outside that holiday swing, revenue trends gently upward through the rest of each year, and the 2008 peak slightly exceeds 2007's.

**Recommendation:** Treat the January drop as a predictable, recurring event in cash-flow and inventory planning rather than an anomaly to react to after the fact. Consider extending part of the November–December promotional push into early January to soften the post-holiday cliff instead of stopping all campaigns at year-end.

---

## Project 03 — Revenue by Category and Channel
**Folder:** `03_joins_revenue_by_category_channel/`
**Technique:** Multiple INNER JOINs

**Business problem:**
The sales team needs to understand which combination of sales channel and product category drives the most revenue, to focus commercial efforts where the return is highest.

**Files:**
- `query.sql` — Four JOINs across FactSales, DimProduct, DimProductSubcategory, DimProductCategory and DimChannel
- `chart.png` — Visual output of the query result

![chart](03_joins_revenue_by_category_channel/chart.png)

**Insight:** Store is the leading channel in most categories, and Computers is the single biggest revenue driver overall at $4.2M through Store alone. Cell Phones and Games & Toys are the two exceptions, where Online outsells Store, suggesting these categories are bought more readily online than the rest of the catalog. Catalog is the weakest channel in every single category without exception.

**Recommendation:** Shift marketing spend and inventory priority for Cell Phones and Games & Toys toward Online, since that's where demand is already concentrated, instead of applying the same Store-first strategy used for the rest of the catalog. Reassess whether the Catalog channel's cost-to-serve is justified given it underperforms across the board — consolidating that volume into Online could cut operating cost with limited revenue impact.

---

## Database

All projects run on **ContosoRetailDW** — a Microsoft sample data warehouse simulating a retail company's sales, products, channels, and promotions.

## How to Run

1. Restore `ContosoRetailDW` in SQL Server Management Studio (SSMS)
2. Open the `query.sql` file inside the project folder
3. Execute with `F5`
