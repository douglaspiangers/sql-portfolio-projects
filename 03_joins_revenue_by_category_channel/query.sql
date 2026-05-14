-- ============================================================
-- PROJECT 3 — Sales Revenue by Category and Channel
-- Technique: JOINs (INNER JOIN — multiple tables)
-- Database:  ContosoRetailDW
-- ============================================================
--
-- BUSINESS PROBLEM
-- The sales team needs to understand which combination of
-- sales channel and product category generates the most
-- revenue — so they can focus commercial efforts where the
-- return is highest and cut investment in low-performing areas.
--
-- STEPS
--   1. JOIN FactSales to DimProduct, DimProductSubcategory,
--      DimProductCategory and DimChannel
--   2. Aggregate total revenue and order count per
--      category + channel combination
--   3. Order results from highest to lowest revenue
--
-- RESULT
--   One row per category/channel combination showing total
--   revenue, number of orders, and average order value —
--   ready to import into Power BI or share with leadership.
-- ============================================================

USE ContosoRetailDW;
GO

-- ── Steps 1–3: JOIN + aggregation ───────────────────────────

SELECT
    pc.ProductCategoryName          AS category,
    dc.ChannelName                  AS sales_channel,
    COUNT(s.SalesKey)               AS total_orders,
    FORMAT(SUM(s.SalesAmount), 'C0')         AS total_revenue,
    FORMAT(AVG(s.SalesAmount), 'C2')         AS avg_order_value

FROM FactSales s

INNER JOIN DimProduct            p  ON p.ProductKey            = s.ProductKey
INNER JOIN DimProductSubcategory sc ON sc.ProductSubcategoryKey = p.ProductSubcategoryKey
INNER JOIN DimProductCategory    pc ON pc.ProductCategoryKey    = sc.ProductCategoryKey
INNER JOIN DimChannel            dc ON dc.ChannelKey            = s.ChannelKey

GROUP BY
    pc.ProductCategoryName,
    dc.ChannelName

ORDER BY
    SUM(s.SalesAmount) DESC;
