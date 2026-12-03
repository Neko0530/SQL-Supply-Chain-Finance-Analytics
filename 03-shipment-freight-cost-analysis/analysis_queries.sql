-- PROJECT 3: Global Shipment Delivery & Freight Cost Analysis
-- Table: shipments (run setup.sql first) | MySQL 8.0+


-- Q1. Overall KPIs: shipments, countries, value, freight and on-time %
SELECT COUNT(*) AS total_shipments,
       COUNT(DISTINCT country) AS countries,
       ROUND(SUM(line_item_value), 2) AS total_value,
       ROUND(SUM(freight_cost_usd), 2) AS total_freight,
       ROUND(AVG(CASE WHEN delay_days <= 0 THEN 1 ELSE 0 END) * 100, 2) AS on_time_pct
FROM shipments;


-- Q2. The 10 most delayed shipments
SELECT shipment_id, country, vendor, shipment_mode, delay_days
FROM shipments
WHERE delay_days > 30
ORDER BY delay_days DESC
LIMIT 10;


-- Q3. Shipments, average freight cost and on-time % by shipment mode
SELECT shipment_mode,
       COUNT(*) AS shipments,
       ROUND(AVG(freight_cost_usd), 2) AS avg_freight_cost,
       ROUND(AVG(CASE WHEN delay_days <= 0 THEN 1 ELSE 0 END) * 100, 2) AS on_time_pct
FROM shipments
WHERE shipment_mode IS NOT NULL
GROUP BY shipment_mode
ORDER BY avg_freight_cost DESC;


-- Q4. Late % by country (countries with 100+ shipments)
SELECT country,
       COUNT(*) AS shipments,
       ROUND(AVG(CASE WHEN delay_days > 0 THEN 1 ELSE 0 END) * 100, 2) AS late_pct
FROM shipments
GROUP BY country
HAVING COUNT(*) >= 100
ORDER BY late_pct DESC;


-- Q5. On time vs late: direct from vendor vs from regional warehouse (RDC)
SELECT fulfill_via,
       CASE WHEN delay_days <= 0 THEN 'On time' ELSE 'Late' END AS delivery_result,
       COUNT(*) AS shipments
FROM shipments
GROUP BY fulfill_via, delivery_result
ORDER BY fulfill_via, delivery_result;


-- Q6. Shipments whose freight cost is above the average freight cost
SELECT shipment_id, country, vendor, shipment_mode, freight_cost_usd
FROM shipments
WHERE freight_cost_usd > (SELECT AVG(freight_cost_usd) FROM shipments)
ORDER BY freight_cost_usd DESC
LIMIT 10;


-- Q7. Countries with the most shipment value delivered late
WITH late_shipments AS (
    SELECT *
    FROM shipments
    WHERE delay_days > 0
)
SELECT country,
       COUNT(*) AS late_shipments,
       ROUND(SUM(line_item_value), 2) AS late_value
FROM late_shipments
GROUP BY country
ORDER BY late_value DESC
LIMIT 10;


-- Q8. Top 3 vendors by shipment value in each product group
WITH vendor_value AS (
    SELECT product_group, vendor, SUM(line_item_value) AS total_value
    FROM shipments
    WHERE vendor <> 'SCMS from RDC'
    GROUP BY product_group, vendor
),
ranked_vendors AS (
    SELECT product_group, vendor, total_value,
           RANK() OVER (PARTITION BY product_group ORDER BY total_value DESC) AS value_rank
    FROM vendor_value
)
SELECT product_group, vendor, ROUND(total_value, 2) AS total_value, value_rank
FROM ranked_vendors
WHERE value_rank <= 3
ORDER BY product_group, value_rank;


-- Q9. On-time % per year compared with the previous year
WITH yearly AS (
    SELECT YEAR(scheduled_delivery_date) AS delivery_year,
           COUNT(*) AS shipments,
           ROUND(AVG(CASE WHEN delay_days <= 0 THEN 1 ELSE 0 END) * 100, 2) AS on_time_pct
    FROM shipments
    GROUP BY YEAR(scheduled_delivery_date)
)
SELECT delivery_year, shipments, on_time_pct,
       LAG(on_time_pct) OVER (ORDER BY delivery_year) AS previous_year_on_time_pct
FROM yearly
ORDER BY delivery_year;


-- Q10. Freight cost by country with a running total (top 10 countries)
WITH country_freight AS (
    SELECT country, SUM(freight_cost_usd) AS freight_cost
    FROM shipments
    WHERE freight_cost_usd IS NOT NULL
    GROUP BY country
)
SELECT country,
       ROUND(freight_cost, 2) AS freight_cost,
       ROUND(SUM(freight_cost) OVER (ORDER BY freight_cost DESC), 2) AS running_total
FROM country_freight
ORDER BY freight_cost DESC
LIMIT 10;
