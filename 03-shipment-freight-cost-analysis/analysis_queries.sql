/* =====================================================================
   PROJECT 3: Global Shipment Delivery & Freight Cost Analysis
   Dataset : USAID SCMS Supply Chain Shipment Pricing Data (Kaggle)
             10,324 health-commodity shipments to 43 countries, 2006-2015
   Table   : shipments  (run setup.sql first)
   Dialect : MySQL 8.0+  |  10 queries, basic -> window functions
   ===================================================================== */

-- Q1. Logistics KPI snapshot: volume, value, freight spend and on-time rate
-- Concepts: aggregates, COUNT(DISTINCT), conditional aggregation
SELECT
    COUNT(*)                                                             AS total_shipments,
    COUNT(DISTINCT country)                                              AS countries_served,
    COUNT(DISTINCT vendor)                                               AS vendors,
    ROUND(SUM(line_item_value), 2)                                       AS total_commodity_value,
    ROUND(SUM(freight_cost_usd), 2)                                      AS total_known_freight_cost,
    ROUND(SUM(CASE WHEN delay_days <= 0 THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS on_time_rate_pct,
    ROUND(AVG(CASE WHEN delay_days > 0 THEN delay_days END), 1)          AS avg_delay_when_late_days
FROM shipments;


-- Q2. The 10 worst delays: shipments delivered more than 30 days after the promised date
-- Concepts: WHERE, ORDER BY, LIMIT
SELECT
    shipment_id,
    country,
    vendor,
    shipment_mode,
    product_group,
    scheduled_delivery_date,
    delivered_date,
    delay_days,
    line_item_value
FROM shipments
WHERE delay_days > 30
ORDER BY delay_days DESC
LIMIT 10;


-- Q3. Shipment mode comparison: reliability vs cost (freight as % of goods value)
-- Concepts: GROUP BY, conditional aggregates, NULL handling
SELECT
    shipment_mode,
    COUNT(*)                                                             AS shipments,
    ROUND(SUM(CASE WHEN delay_days <= 0 THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS on_time_rate_pct,
    ROUND(AVG(freight_cost_usd), 2)                                      AS avg_freight_cost,
    ROUND(SUM(freight_cost_usd) * 100
          / SUM(CASE WHEN freight_cost_usd IS NOT NULL THEN line_item_value END), 2) AS freight_pct_of_value
FROM shipments
WHERE shipment_mode IS NOT NULL
GROUP BY shipment_mode
ORDER BY avg_freight_cost DESC;


-- Q4. Problem countries: 100+ shipments and more than 10% delivered late
-- Concepts: GROUP BY, HAVING with aggregate expressions
SELECT
    country,
    COUNT(*)                                                             AS shipments,
    SUM(CASE WHEN delay_days > 0 THEN 1 ELSE 0 END)                      AS late_shipments,
    ROUND(SUM(CASE WHEN delay_days > 0 THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS late_rate_pct
FROM shipments
GROUP BY country
HAVING COUNT(*) >= 100
   AND SUM(CASE WHEN delay_days > 0 THEN 1 ELSE 0 END) * 100 / COUNT(*) > 10
ORDER BY late_rate_pct DESC;


-- Q5. Delay profile by fulfilment route: direct from vendor vs from regional warehouse (RDC)
-- Concepts: CASE buckets + CASE pivot (rows to columns)
SELECT
    CASE
        WHEN delay_days < 0   THEN '1. Early'
        WHEN delay_days = 0   THEN '2. On time'
        WHEN delay_days <= 7  THEN '3. 1-7 days late'
        WHEN delay_days <= 30 THEN '4. 8-30 days late'
        ELSE '5. 30+ days late'
    END                                                           AS delay_bucket,
    SUM(CASE WHEN fulfill_via = 'Direct Drop' THEN 1 ELSE 0 END)  AS direct_drop_shipments,
    SUM(CASE WHEN fulfill_via = 'From RDC'    THEN 1 ELSE 0 END)  AS from_rdc_shipments,
    COUNT(*)                                                      AS total_shipments
FROM shipments
GROUP BY delay_bucket
ORDER BY delay_bucket;


-- Q6. Expensive vendors to ship from: freight cost per kg above the company-wide rate
-- Concepts: subquery inside HAVING
SELECT
    vendor,
    COUNT(*)                                        AS shipments,
    ROUND(SUM(freight_cost_usd), 2)                 AS freight_cost,
    ROUND(SUM(weight_kg), 2)                        AS total_weight_kg,
    ROUND(SUM(freight_cost_usd) / SUM(weight_kg), 2) AS freight_per_kg
FROM shipments
WHERE freight_cost_usd IS NOT NULL
  AND weight_kg > 0
GROUP BY vendor
HAVING COUNT(*) >= 20
   AND SUM(freight_cost_usd) / SUM(weight_kg) > (SELECT SUM(freight_cost_usd) / SUM(weight_kg)
                                                 FROM shipments
                                                 WHERE freight_cost_usd IS NOT NULL
                                                   AND weight_kg > 0)
ORDER BY freight_per_kg DESC;


-- Q7. Value at risk: which countries have the most commodity value delivered late?
-- Concepts: two CTEs, LEFT JOIN, COALESCE
WITH country_totals AS (
    SELECT country, COUNT(*) AS shipments, SUM(line_item_value) AS total_value
    FROM shipments
    GROUP BY country
),
late_totals AS (
    SELECT country, COUNT(*) AS late_shipments, SUM(line_item_value) AS late_value
    FROM shipments
    WHERE delay_days > 0
    GROUP BY country
)
SELECT
    country_totals.country,
    country_totals.shipments,
    COALESCE(late_totals.late_shipments, 0)                                   AS late_shipments,
    ROUND(country_totals.total_value, 2)                                      AS total_value,
    ROUND(COALESCE(late_totals.late_value, 0), 2)                             AS late_value,
    ROUND(COALESCE(late_totals.late_value, 0) * 100 / country_totals.total_value, 2) AS value_delivered_late_pct
FROM country_totals
LEFT JOIN late_totals
    ON country_totals.country = late_totals.country
ORDER BY late_value DESC
LIMIT 10;


-- Q8. Supplier concentration: top 3 vendors by value in each product group
-- Concepts: DENSE_RANK() with PARTITION BY over an aggregate
WITH vendor_value AS (
    SELECT
        product_group,
        vendor,
        COUNT(*)             AS shipments,
        SUM(line_item_value) AS total_value,
        DENSE_RANK() OVER (PARTITION BY product_group ORDER BY SUM(line_item_value) DESC) AS value_rank
    FROM shipments
    WHERE vendor <> 'SCMS from RDC'
    GROUP BY product_group, vendor
)
SELECT product_group, vendor, shipments, ROUND(total_value, 2) AS total_value, value_rank
FROM vendor_value
WHERE value_rank <= 3
ORDER BY product_group, value_rank;


-- Q9. Year-over-year trend: shipment value growth and change in on-time performance
-- Concepts: LAG() over a yearly CTE
WITH yearly AS (
    SELECT
        YEAR(scheduled_delivery_date)                                   AS delivery_year,
        COUNT(*)                                                        AS shipments,
        SUM(line_item_value)                                            AS total_value,
        SUM(CASE WHEN delay_days <= 0 THEN 1 ELSE 0 END) * 100 / COUNT(*) AS on_time_rate_pct
    FROM shipments
    GROUP BY YEAR(scheduled_delivery_date)
)
SELECT
    delivery_year,
    shipments,
    ROUND(total_value, 2)                                                       AS total_value,
    ROUND((total_value - LAG(total_value) OVER (ORDER BY delivery_year)) * 100
          / LAG(total_value) OVER (ORDER BY delivery_year), 2)                  AS value_yoy_growth_pct,
    ROUND(on_time_rate_pct, 2)                                                  AS on_time_rate_pct,
    ROUND(on_time_rate_pct - LAG(on_time_rate_pct) OVER (ORDER BY delivery_year), 2) AS on_time_change_pts
FROM yearly
ORDER BY delivery_year;


-- Q10. Freight spend Pareto: which countries make up most of the freight bill?
-- Concepts: ROW_NUMBER(), SUM() OVER () share, cumulative SUM() OVER (ORDER BY ...)
WITH country_freight AS (
    SELECT country, SUM(freight_cost_usd) AS freight_cost
    FROM shipments
    WHERE freight_cost_usd IS NOT NULL
    GROUP BY country
)
SELECT
    ROW_NUMBER() OVER (ORDER BY freight_cost DESC)                    AS freight_rank,
    country,
    ROUND(freight_cost, 2)                                            AS freight_cost,
    ROUND(freight_cost * 100 / SUM(freight_cost) OVER (), 2)          AS share_pct,
    ROUND(SUM(freight_cost) OVER (ORDER BY freight_cost DESC
                                  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) * 100
          / SUM(freight_cost) OVER (), 2)                             AS cumulative_share_pct
FROM country_freight
ORDER BY freight_cost DESC
LIMIT 10;
