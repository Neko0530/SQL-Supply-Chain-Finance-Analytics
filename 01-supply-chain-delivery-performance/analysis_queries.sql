/* =====================================================================
   PROJECT 1: Supply Chain Delivery Performance & Profitability
   Dataset : DataCo Smart Supply Chain (Kaggle) - 180,519 order lines, 2015-2018
   Table   : supply_chain_orders  (run setup.sql first)
   Dialect : MySQL 8.0+  |  10 queries, basic -> window functions
   ===================================================================== */

-- Q1. Executive KPI snapshot: how big is the business and how often do we deliver late?
-- Concepts: aggregate functions, COUNT(DISTINCT), ROUND
SELECT
    COUNT(DISTINCT order_id)                                   AS total_orders,
    COUNT(*)                                                   AS total_order_lines,
    ROUND(SUM(order_item_total), 2)                            AS total_revenue,
    ROUND(SUM(order_profit), 2)                                AS total_profit,
    ROUND(SUM(order_profit) * 100 / SUM(order_item_total), 2)  AS profit_margin_pct,
    ROUND(AVG(late_delivery_risk) * 100, 2)                    AS late_delivery_rate_pct
FROM supply_chain_orders;


-- Q2. Which shipping mode breaks its delivery promise most often?
-- Concepts: WHERE, GROUP BY, ORDER BY
SELECT
    shipping_mode,
    COUNT(*)                                 AS order_lines,
    ROUND(AVG(days_shipping_scheduled), 2)   AS avg_promised_days,
    ROUND(AVG(days_shipping_real), 2)        AS avg_actual_days,
    ROUND(AVG(late_delivery_risk) * 100, 2)  AS late_rate_pct
FROM supply_chain_orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY shipping_mode
ORDER BY late_rate_pct DESC;


-- Q3. Priority regions: high-volume regions (5,000+ lines) where the late rate is above 55%
-- Concepts: GROUP BY on two columns, HAVING with aggregate conditions
SELECT
    market,
    order_region,
    COUNT(*)                                 AS order_lines,
    ROUND(SUM(order_item_total), 2)          AS revenue,
    ROUND(AVG(late_delivery_risk) * 100, 2)  AS late_rate_pct
FROM supply_chain_orders
GROUP BY market, order_region
HAVING COUNT(*) >= 5000
   AND AVG(late_delivery_risk) > 0.55
ORDER BY late_rate_pct DESC;


-- Q4. Where are we losing money? Top 10 categories by total loss on loss-making order lines
-- Concepts: WHERE on a measure, GROUP BY, ORDER BY, LIMIT
SELECT
    category_name,
    COUNT(*)                                       AS loss_making_lines,
    ROUND(SUM(order_profit), 2)                    AS total_loss,
    ROUND(AVG(order_item_discount_rate) * 100, 2)  AS avg_discount_pct
FROM supply_chain_orders
WHERE order_profit < 0
GROUP BY category_name
ORDER BY total_loss
LIMIT 10;


-- Q5. How late are the late deliveries? Bucket every shipped line by delay vs promised days
-- Concepts: CASE WHEN, grouping on a derived column, scalar subquery for % share
SELECT
    CASE
        WHEN days_shipping_real < days_shipping_scheduled THEN '1. Early'
        WHEN days_shipping_real = days_shipping_scheduled THEN '2. On time'
        WHEN days_shipping_real - days_shipping_scheduled = 1 THEN '3. 1 day late'
        WHEN days_shipping_real - days_shipping_scheduled = 2 THEN '4. 2 days late'
        ELSE '5. 3+ days late'
    END                                      AS delay_bucket,
    COUNT(*)                                 AS order_lines,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*)
                            FROM supply_chain_orders
                            WHERE delivery_status <> 'Shipping canceled'), 2) AS share_pct,
    ROUND(AVG(order_profit), 2)              AS avg_profit_per_line
FROM supply_chain_orders
WHERE delivery_status <> 'Shipping canceled'
GROUP BY delay_bucket
ORDER BY delay_bucket;


-- Q6. Which high-volume products are delivered late more often than the company average?
-- Concepts: subquery inside HAVING
SELECT
    product_name,
    COUNT(*)                                 AS order_lines,
    ROUND(AVG(late_delivery_risk) * 100, 2)  AS late_rate_pct
FROM supply_chain_orders
GROUP BY product_name
HAVING COUNT(*) >= 1000
   AND AVG(late_delivery_risk) > (SELECT AVG(late_delivery_risk) FROM supply_chain_orders)
ORDER BY late_rate_pct DESC;


-- Q7. Fraud exposure: what share of each market's revenue sits in suspected-fraud orders?
-- Concepts: multiple CTEs, INNER JOIN between CTEs
WITH market_revenue AS (
    SELECT market, SUM(order_item_total) AS total_revenue
    FROM supply_chain_orders
    GROUP BY market
),
fraud_revenue AS (
    SELECT market,
           COUNT(DISTINCT order_id) AS fraud_orders,
           SUM(order_item_total)    AS fraud_amount
    FROM supply_chain_orders
    WHERE order_status = 'SUSPECTED_FRAUD'
    GROUP BY market
)
SELECT
    market_revenue.market,
    fraud_revenue.fraud_orders,
    ROUND(fraud_revenue.fraud_amount, 2)                                       AS fraud_amount,
    ROUND(market_revenue.total_revenue, 2)                                     AS total_revenue,
    ROUND(fraud_revenue.fraud_amount * 100 / market_revenue.total_revenue, 2)  AS fraud_share_pct
FROM market_revenue
INNER JOIN fraud_revenue
    ON market_revenue.market = fraud_revenue.market
ORDER BY fraud_share_pct DESC;


-- Q8. Top 3 revenue-generating categories inside every market
-- Concepts: window function DENSE_RANK() with PARTITION BY, filtering ranks through a CTE
WITH category_sales AS (
    SELECT
        market,
        category_name,
        SUM(order_item_total) AS revenue,
        DENSE_RANK() OVER (PARTITION BY market ORDER BY SUM(order_item_total) DESC) AS revenue_rank
    FROM supply_chain_orders
    GROUP BY market, category_name
)
SELECT market, category_name, ROUND(revenue, 2) AS revenue, revenue_rank
FROM category_sales
WHERE revenue_rank <= 3
ORDER BY market, revenue_rank;


-- Q9. Monthly revenue trend: month-over-month growth and year-to-date running total
-- Concepts: LAG(), running total with SUM() OVER (PARTITION BY ... ORDER BY ...)
WITH monthly_revenue AS (
    SELECT
        YEAR(order_date)       AS order_year,
        MONTH(order_date)      AS order_month,
        SUM(order_item_total)  AS revenue
    FROM supply_chain_orders
    GROUP BY YEAR(order_date), MONTH(order_date)
)
SELECT
    order_year,
    order_month,
    ROUND(revenue, 2)                                              AS revenue,
    ROUND(LAG(revenue) OVER (ORDER BY order_year, order_month), 2) AS prev_month_revenue,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY order_year, order_month)) * 100
          / LAG(revenue) OVER (ORDER BY order_year, order_month), 2) AS mom_growth_pct,
    ROUND(SUM(revenue) OVER (PARTITION BY order_year ORDER BY order_month), 2) AS ytd_revenue
FROM monthly_revenue
ORDER BY order_year, order_month;


-- Q10. Customer value tiers: how much revenue comes from the top 25% of customers?
-- Concepts: NTILE(), share of total with SUM(SUM()) OVER (), CTE chain
WITH customer_revenue AS (
    SELECT customer_id, SUM(order_item_total) AS revenue
    FROM supply_chain_orders
    GROUP BY customer_id
),
customer_tiers AS (
    SELECT customer_id,
           revenue,
           NTILE(4) OVER (ORDER BY revenue DESC, customer_id) AS value_quartile
    FROM customer_revenue
)
SELECT
    value_quartile,
    COUNT(*)                                                  AS customers,
    ROUND(SUM(revenue), 2)                                    AS revenue,
    ROUND(AVG(revenue), 2)                                    AS avg_revenue_per_customer,
    ROUND(SUM(revenue) * 100 / SUM(SUM(revenue)) OVER (), 2)  AS revenue_share_pct
FROM customer_tiers
GROUP BY value_quartile
ORDER BY value_quartile;
