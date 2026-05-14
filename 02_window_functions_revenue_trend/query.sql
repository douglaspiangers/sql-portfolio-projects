-- ============================================================
-- PROJECT 2 — Monthly Revenue Trend
-- Technique: Window Functions (LAG, PARTITION BY)
-- Database:  ContosoRetailDW
-- ============================================================
--
-- BUSINESS PROBLEM
-- The finance team needs to track revenue month by month —
-- identifying in which months revenue grew or dropped, and
-- what the percentage change was versus the previous month.
-- This replaces a manual Excel report updated every month.
--
-- STEPS
--   1. CTE: aggregate total revenue per year/month
--   2. Window function LAG: bring in the previous month revenue
--   3. Calculate month-over-month percentage change
--   4. Classify each month as Growth, Drop or Stable
--
-- RESULT
--   One row per month showing revenue, previous month revenue,
--   percentage change, and a trend classification.
-- ============================================================

USE ContosoRetailDW;
GO

-- ── Step 1: CTE — total revenue per month ───────────────────

WITH monthly_revenue (year, month, total_revenue) AS
(
    SELECT
        DATEPART(YEAR,  s.DateKey)  AS year,
        DATEPART(MONTH, s.DateKey)  AS month,
        SUM(s.SalesAmount)          AS total_revenue

    FROM FactOnlineSales s

    GROUP BY
        DATEPART(YEAR,  s.DateKey),
        DATEPART(MONTH, s.DateKey)
)

-- ── Steps 2–4: LAG + MoM change + trend classification ──────

SELECT
    year,
    month,
    FORMAT(total_revenue, 'C0')                              AS revenue,

    FORMAT(
        LAG(total_revenue, 1, 0) OVER (ORDER BY year, month),
    'C0')                                                    AS prev_month_revenue,

    CASE
        WHEN LAG(total_revenue, 1, NULL) OVER (ORDER BY year, month) IS NULL
            THEN 'First Record'
        ELSE FORMAT(
            ROUND(
                (total_revenue - LAG(total_revenue, 1, 0) OVER (ORDER BY year, month))
                * 100.0
                / NULLIF(LAG(total_revenue, 1, 0) OVER (ORDER BY year, month), 0),
            2),
        'N2') + '%'
    END                                                      AS mom_change_pct,

    CASE
        WHEN LAG(total_revenue, 1, NULL) OVER (ORDER BY year, month) IS NULL
            THEN 'First Record'
        WHEN total_revenue > LAG(total_revenue, 1, 0) OVER (ORDER BY year, month)
            THEN 'Growth'
        WHEN total_revenue < LAG(total_revenue, 1, 0) OVER (ORDER BY year, month)
            THEN 'Drop'
        ELSE 'Stable'
    END                                                      AS trend

FROM monthly_revenue

ORDER BY year, month;
