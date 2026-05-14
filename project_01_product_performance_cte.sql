-- ============================================================
-- PROJECT 1 — Product Performance Analysis
-- Technique: CTE (Common Table Expression)
-- Database:  ContosoRetailDW
-- ============================================================
--
-- BUSINESS PROBLEM
-- The commercial team needs to know which products are selling
-- above or below the monthly average — to decide which products
-- to promote and which ones to review in the mix.
--
-- STEPS
--   1. CTE: calculate total quantity sold per product per month
--   2. Final query: compare each product against the overall
--      average and label it as Above Average or Below Average
--
-- RESULT
--   One row per product per month showing sales quantity,
--   the overall average, and a performance classification.
-- ============================================================

USE ContosoRetailDW;
GO

-- ── Step 1: CTE — monthly sales quantity per product ────────

WITH monthly_product_sales (year, month, product_id, product_name, quantity) AS
(
    SELECT
        DATEPART(YEAR,  s.DateKey)   AS year,
        DATEPART(MONTH, s.DateKey)   AS month,
        s.ProductKey                 AS product_id,
        p.ProductName                AS product_name,
        SUM(s.SalesQuantity)         AS quantity

    FROM FactSales s
    INNER JOIN DimProduct p ON p.ProductKey = s.ProductKey

    GROUP BY
        DATEPART(YEAR,  s.DateKey),
        DATEPART(MONTH, s.DateKey),
        s.ProductKey,
        p.ProductName
)

-- ── Step 2: compare each product against the overall average ─

SELECT
    year,
    month,
    product_name,
    quantity                                        AS monthly_quantity,
    ROUND(AVG(quantity) OVER (), 0)                 AS overall_avg_quantity,
    CASE
        WHEN quantity > AVG(quantity) OVER () THEN 'Above Average'
        WHEN quantity < AVG(quantity) OVER () THEN 'Below Average'
        ELSE 'On Average'
    END                                             AS performance

FROM monthly_product_sales

ORDER BY year, month, quantity DESC;
