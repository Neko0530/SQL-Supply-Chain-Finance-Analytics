/* =====================================================================
   PROJECT 2: Supplier, Inventory & Logistics Cost Analysis
   Dataset : Supply Chain Analysis - Fashion & Beauty start-up (Kaggle), 100 SKUs
   Table   : supply_chain_products  (run setup.sql first)
   Dialect : MySQL 8.0+  |  10 queries, basic -> window functions
   ===================================================================== */

-- Q1. Supply chain KPI snapshot
-- Concepts: aggregate functions, ROUND
SELECT
    COUNT(*)                            AS total_skus,
    SUM(products_sold)                  AS units_sold,
    ROUND(SUM(revenue_generated), 2)    AS total_revenue,
    ROUND(SUM(shipping_cost), 2)        AS total_shipping_cost,
    ROUND(SUM(transport_cost), 2)       AS total_transport_cost,
    ROUND(AVG(lead_time_days), 1)       AS avg_lead_time_days,
    ROUND(AVG(defect_rate), 2)          AS avg_defect_rate_pct
FROM supply_chain_products;


-- Q2. Stock-out risk: best-selling SKUs that have fewer than 20 units left in stock
-- Concepts: WHERE, ORDER BY, LIMIT
SELECT
    sku,
    product_type,
    products_sold,
    stock_level,
    lead_time_days,
    supplier_name
FROM supply_chain_products
WHERE stock_level < 20
ORDER BY products_sold DESC
LIMIT 10;


-- Q3. Revenue and demand by product type
-- Concepts: GROUP BY, multiple aggregates
SELECT
    product_type,
    COUNT(*)                          AS skus,
    SUM(products_sold)                AS units_sold,
    ROUND(SUM(revenue_generated), 2)  AS revenue,
    ROUND(AVG(price), 2)              AS avg_price,
    SUM(stock_level)                  AS units_in_stock
FROM supply_chain_products
GROUP BY product_type
ORDER BY revenue DESC;


-- Q4. Carrier + transport mode combinations (5+ SKUs): which are slowest and most expensive?
-- Concepts: GROUP BY two columns, HAVING
SELECT
    shipping_carrier,
    transport_mode,
    COUNT(*)                          AS skus,
    ROUND(AVG(shipping_time_days), 2) AS avg_shipping_days,
    ROUND(AVG(shipping_cost), 2)      AS avg_shipping_cost,
    ROUND(AVG(transport_cost), 2)     AS avg_transport_cost
FROM supply_chain_products
GROUP BY shipping_carrier, transport_mode
HAVING COUNT(*) >= 5
ORDER BY avg_transport_cost DESC;


-- Q5. Supplier quality scorecard: inspection outcomes and a risk tier for each supplier
-- Concepts: CASE WHEN inside SUM (conditional counting), CASE on an aggregate
SELECT
    supplier_name,
    COUNT(*)                                                       AS skus,
    SUM(CASE WHEN inspection_result = 'Pass'    THEN 1 ELSE 0 END) AS passed,
    SUM(CASE WHEN inspection_result = 'Fail'    THEN 1 ELSE 0 END) AS failed,
    SUM(CASE WHEN inspection_result = 'Pending' THEN 1 ELSE 0 END) AS pending,
    ROUND(SUM(CASE WHEN inspection_result = 'Fail' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS fail_rate_pct,
    ROUND(AVG(defect_rate), 2)                                     AS avg_defect_rate_pct,
    CASE
        WHEN AVG(defect_rate) >= 2.5 THEN 'High risk'
        WHEN AVG(defect_rate) >= 2.0 THEN 'Medium risk'
        ELSE 'Low risk'
    END                                                            AS quality_tier
FROM supply_chain_products
GROUP BY supplier_name
ORDER BY avg_defect_rate_pct DESC;


-- Q6. High-value, poor-quality SKUs: revenue above average AND defect rate above average
-- Concepts: subqueries in WHERE
SELECT
    sku,
    product_type,
    supplier_name,
    ROUND(revenue_generated, 2)  AS revenue,
    ROUND(defect_rate, 2)        AS defect_rate_pct,
    inspection_result
FROM supply_chain_products
WHERE defect_rate       > (SELECT AVG(defect_rate)       FROM supply_chain_products)
  AND revenue_generated > (SELECT AVG(revenue_generated) FROM supply_chain_products)
ORDER BY revenue_generated DESC;


-- Q7. Cost-saving targets: SKUs whose manufacturing cost is 50%+ above their product-type average
-- Concepts: CTE, INNER JOIN a table to a CTE
WITH type_avg_cost AS (
    SELECT product_type, AVG(manufacturing_cost) AS avg_mfg_cost
    FROM supply_chain_products
    GROUP BY product_type
)
SELECT
    supply_chain_products.sku,
    supply_chain_products.product_type,
    supply_chain_products.supplier_name,
    ROUND(supply_chain_products.manufacturing_cost, 2)  AS mfg_cost,
    ROUND(type_avg_cost.avg_mfg_cost, 2)                AS type_avg_mfg_cost,
    ROUND((supply_chain_products.manufacturing_cost - type_avg_cost.avg_mfg_cost) * 100
          / type_avg_cost.avg_mfg_cost, 2)              AS pct_above_type_avg
FROM supply_chain_products
INNER JOIN type_avg_cost
    ON supply_chain_products.product_type = type_avg_cost.product_type
WHERE supply_chain_products.manufacturing_cost > type_avg_cost.avg_mfg_cost * 1.5
ORDER BY pct_above_type_avg DESC;


-- Q8. Top 3 SKUs by revenue in each product type
-- Concepts: RANK() with PARTITION BY
WITH ranked_skus AS (
    SELECT
        product_type,
        sku,
        revenue_generated,
        products_sold,
        RANK() OVER (PARTITION BY product_type ORDER BY revenue_generated DESC) AS revenue_rank
    FROM supply_chain_products
)
SELECT product_type, sku, ROUND(revenue_generated, 2) AS revenue, products_sold, revenue_rank
FROM ranked_skus
WHERE revenue_rank <= 3
ORDER BY product_type, revenue_rank;


-- Q9. ABC inventory classification: which SKUs drive 80% of revenue?
-- Concepts: running total with SUM() OVER (ORDER BY ... ROWS ...), share of total, CASE
WITH sku_revenue AS (
    SELECT
        sku,
        revenue_generated,
        SUM(revenue_generated) OVER (ORDER BY revenue_generated DESC
                                     ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) * 100
            / SUM(revenue_generated) OVER () AS cumulative_revenue_pct
    FROM supply_chain_products
)
SELECT
    CASE
        WHEN cumulative_revenue_pct <= 80 THEN 'A - first 80% of revenue'
        WHEN cumulative_revenue_pct <= 95 THEN 'B - next 15% of revenue'
        ELSE 'C - last 5% of revenue'
    END                               AS abc_class,
    COUNT(*)                          AS skus,
    ROUND(SUM(revenue_generated), 2)  AS revenue
FROM sku_revenue
GROUP BY abc_class
ORDER BY abc_class;


-- Q10. Route optimisation: extra cost of each route vs the cheapest route for the same transport mode
-- Concepts: RANK() and MIN() OVER (PARTITION BY ...) on an aggregated CTE
WITH route_costs AS (
    SELECT transport_mode, route, COUNT(*) AS skus, AVG(transport_cost) AS avg_transport_cost
    FROM supply_chain_products
    GROUP BY transport_mode, route
)
SELECT
    transport_mode,
    route,
    skus,
    ROUND(avg_transport_cost, 2)                                                   AS avg_transport_cost,
    RANK() OVER (PARTITION BY transport_mode ORDER BY avg_transport_cost)          AS cost_rank,
    ROUND(avg_transport_cost - MIN(avg_transport_cost) OVER (PARTITION BY transport_mode), 2) AS extra_cost_per_sku,
    ROUND((avg_transport_cost - MIN(avg_transport_cost) OVER (PARTITION BY transport_mode)) * skus, 2) AS potential_saving
FROM route_costs
ORDER BY transport_mode, cost_rank;
