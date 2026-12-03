-- PROJECT 2: Supplier, Inventory & Logistics Cost Analysis
-- Table: supply_chain_products (run setup.sql first) | MySQL 8.0+


-- Q1. Overall KPIs
SELECT COUNT(*) AS total_skus,
       SUM(products_sold) AS units_sold,
       ROUND(SUM(revenue_generated), 2) AS total_revenue,
       ROUND(AVG(defect_rate), 2) AS avg_defect_rate
FROM supply_chain_products;


-- Q2. Best sellers with fewer than 20 units left in stock (stock-out risk)
SELECT sku, product_type, products_sold, stock_level, lead_time_days, supplier_name
FROM supply_chain_products
WHERE stock_level < 20
ORDER BY products_sold DESC
LIMIT 10;


-- Q3. Revenue by product type
SELECT product_type,
       COUNT(*) AS skus,
       SUM(products_sold) AS units_sold,
       ROUND(SUM(revenue_generated), 2) AS revenue
FROM supply_chain_products
GROUP BY product_type
ORDER BY revenue DESC;


-- Q4. Average transport cost by carrier and transport mode (5+ SKUs only)
SELECT shipping_carrier, transport_mode,
       COUNT(*) AS skus,
       ROUND(AVG(transport_cost), 2) AS avg_transport_cost
FROM supply_chain_products
GROUP BY shipping_carrier, transport_mode
HAVING COUNT(*) >= 5
ORDER BY avg_transport_cost DESC;


-- Q5. Supplier quality: passed and failed inspections
SELECT supplier_name,
       COUNT(*) AS skus,
       SUM(CASE WHEN inspection_result = 'Pass' THEN 1 ELSE 0 END) AS passed,
       SUM(CASE WHEN inspection_result = 'Fail' THEN 1 ELSE 0 END) AS failed,
       ROUND(AVG(defect_rate), 2) AS avg_defect_rate
FROM supply_chain_products
GROUP BY supplier_name
ORDER BY avg_defect_rate DESC;


-- Q6. SKUs with above-average revenue AND above-average defect rate
SELECT sku, product_type, supplier_name,
       ROUND(revenue_generated, 2) AS revenue,
       ROUND(defect_rate, 2) AS defect_rate
FROM supply_chain_products
WHERE revenue_generated > (SELECT AVG(revenue_generated) FROM supply_chain_products)
  AND defect_rate > (SELECT AVG(defect_rate) FROM supply_chain_products)
ORDER BY revenue_generated DESC;


-- Q7. SKUs that cost 50%+ more to make than their product-type average
WITH type_avg AS (
    SELECT product_type, AVG(manufacturing_cost) AS avg_cost
    FROM supply_chain_products
    GROUP BY product_type
)
SELECT supply_chain_products.sku,
       supply_chain_products.product_type,
       ROUND(supply_chain_products.manufacturing_cost, 2) AS manufacturing_cost,
       ROUND(type_avg.avg_cost, 2) AS type_avg_cost
FROM supply_chain_products
INNER JOIN type_avg
    ON supply_chain_products.product_type = type_avg.product_type
WHERE supply_chain_products.manufacturing_cost > type_avg.avg_cost * 1.5
ORDER BY supply_chain_products.manufacturing_cost DESC;


-- Q8. Top 3 SKUs by revenue in each product type
WITH ranked_skus AS (
    SELECT product_type, sku, revenue_generated,
           RANK() OVER (PARTITION BY product_type ORDER BY revenue_generated DESC) AS revenue_rank
    FROM supply_chain_products
)
SELECT product_type, sku, ROUND(revenue_generated, 2) AS revenue, revenue_rank
FROM ranked_skus
WHERE revenue_rank <= 3
ORDER BY product_type, revenue_rank;


-- Q9. Running total of revenue from the best-selling SKU down (how fast do we reach 80%?)
SELECT sku,
       ROUND(revenue_generated, 2) AS revenue,
       ROUND(SUM(revenue_generated) OVER (ORDER BY revenue_generated DESC), 2) AS running_revenue
FROM supply_chain_products
ORDER BY revenue_generated DESC;


-- Q10. Cheapest to most expensive route for each transport mode
WITH route_costs AS (
    SELECT transport_mode, route, AVG(transport_cost) AS avg_cost
    FROM supply_chain_products
    GROUP BY transport_mode, route
)
SELECT transport_mode, route,
       ROUND(avg_cost, 2) AS avg_cost,
       RANK() OVER (PARTITION BY transport_mode ORDER BY avg_cost) AS cost_rank
FROM route_costs
ORDER BY transport_mode, cost_rank;
