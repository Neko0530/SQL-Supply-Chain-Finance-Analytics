-- PROJECT 1: Supply Chain Delivery Performance & Profitability
-- Table: supply_chain_orders (run setup.sql first) | MySQL 8.0+


-- Q1. Overall KPIs: orders, revenue, profit and late delivery %
SELECT COUNT(DISTINCT order_id) AS total_orders,
       ROUND(SUM(order_item_total), 2) AS total_revenue,
       ROUND(SUM(order_profit), 2) AS total_profit,
       ROUND(AVG(late_delivery_risk) * 100, 2) AS late_delivery_pct
FROM supply_chain_orders;


-- Q2. Late delivery % by shipping mode
SELECT shipping_mode,
       COUNT(*) AS order_lines,
       ROUND(AVG(late_delivery_risk) * 100, 2) AS late_pct
FROM supply_chain_orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY shipping_mode
ORDER BY late_pct DESC;


-- Q3. Late delivery % by region (only regions with 5,000+ order lines)
SELECT order_region,
       COUNT(*) AS order_lines,
       ROUND(AVG(late_delivery_risk) * 100, 2) AS late_pct
FROM supply_chain_orders
GROUP BY order_region
HAVING COUNT(*) >= 5000
ORDER BY late_pct DESC;


-- Q4. Top 10 categories losing the most money
SELECT category_name,
       ROUND(SUM(order_profit), 2) AS total_loss
FROM supply_chain_orders
WHERE order_profit < 0
GROUP BY category_name
ORDER BY total_loss
LIMIT 10;


-- Q5. How many order lines arrive early, on time or late?
SELECT CASE
           WHEN days_shipping_real < days_shipping_scheduled THEN '1. Early'
           WHEN days_shipping_real = days_shipping_scheduled THEN '2. On time'
           WHEN days_shipping_real = days_shipping_scheduled + 1 THEN '3. 1 day late'
           WHEN days_shipping_real = days_shipping_scheduled + 2 THEN '4. 2 days late'
           ELSE '5. 3+ days late'
       END AS delivery_group,
       COUNT(*) AS order_lines,
       ROUND(AVG(order_profit), 2) AS avg_profit
FROM supply_chain_orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY delivery_group
ORDER BY delivery_group;


-- Q6. Popular products (1,000+ lines) that are late more often than the company average
SELECT product_name,
       COUNT(*) AS order_lines,
       ROUND(AVG(late_delivery_risk) * 100, 2) AS late_pct
FROM supply_chain_orders
GROUP BY product_name
HAVING COUNT(*) >= 1000
   AND AVG(late_delivery_risk) > (SELECT AVG(late_delivery_risk) FROM supply_chain_orders)
ORDER BY late_pct DESC;


-- Q7. Suspected fraud orders by market
WITH fraud_orders AS (
    SELECT *
    FROM supply_chain_orders
    WHERE order_status = 'SUSPECTED_FRAUD'
)
SELECT market,
       COUNT(DISTINCT order_id) AS fraud_orders,
       ROUND(SUM(order_item_total), 2) AS fraud_amount
FROM fraud_orders
GROUP BY market
ORDER BY fraud_amount DESC;


-- Q8. Top 3 categories by revenue in each market
WITH category_sales AS (
    SELECT market, category_name, SUM(order_item_total) AS revenue
    FROM supply_chain_orders
    GROUP BY market, category_name
),
ranked_sales AS (
    SELECT market, category_name, revenue,
           RANK() OVER (PARTITION BY market ORDER BY revenue DESC) AS revenue_rank
    FROM category_sales
)
SELECT market, category_name, ROUND(revenue, 2) AS revenue, revenue_rank
FROM ranked_sales
WHERE revenue_rank <= 3
ORDER BY market, revenue_rank;


-- Q9. Monthly revenue compared with the previous month
WITH monthly_revenue AS (
    SELECT YEAR(order_date) AS order_year,
           MONTH(order_date) AS order_month,
           ROUND(SUM(order_item_total), 2) AS revenue
    FROM supply_chain_orders
    GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT order_year, order_month, revenue,
       LAG(revenue) OVER (ORDER BY order_year, order_month) AS previous_month_revenue
FROM monthly_revenue
ORDER BY order_year, order_month;


-- Q10. Split customers into 4 groups by revenue: how much does each group bring?
WITH customer_revenue AS (
    SELECT customer_id, SUM(order_item_total) AS revenue
    FROM supply_chain_orders
    GROUP BY customer_id
),
customer_groups AS (
    SELECT customer_id, revenue,
           NTILE(4) OVER (ORDER BY revenue DESC) AS customer_group
    FROM customer_revenue
)
SELECT customer_group,
       COUNT(*) AS customers,
       ROUND(SUM(revenue), 2) AS revenue
FROM customer_groups
GROUP BY customer_group
ORDER BY customer_group;
