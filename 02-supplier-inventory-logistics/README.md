# Project 2: Supplier, Inventory & Logistics Cost Analysis

**Domain:** Supply chain / procurement | **Tool:** MySQL 8 | **Level:** Basic to window functions

## Business problem
A fashion and beauty start-up sells 100 SKUs (skincare, haircare, cosmetics) made by 5 suppliers and shipped by 3 carriers.
The supply chain manager needs to know **which SKUs are about to stock out, which suppliers have quality problems,
where manufacturing costs are too high, and which transport routes waste money**.

## Dataset
- **Source:** [Supply Chain Analysis (Kaggle)](https://www.kaggle.com/datasets/harshsingh2209/supply-chain-analysis)
- **File:** `supply_chain_data.csv`, 100 SKUs x 24 columns (sales, stock, lead times, suppliers, inspection results, defect rates, transport costs)
- **Table built:** `supply_chain_products`

## How to run
1. Download the CSV from Kaggle.
2. Run `setup.sql` (update the file path in `LOAD DATA`).
3. Run `analysis_queries.sql`. Expected output is in [`results.md`](results.md).

## Queries (10)
| # | Business question | SQL concepts |
|---|---|---|
| Q1 | Supply chain KPIs | Aggregates |
| Q2 | Best sellers with fewer than 20 units in stock | WHERE, ORDER BY, LIMIT |
| Q3 | Revenue and demand by product type | GROUP BY |
| Q4 | Slowest / most expensive carrier + mode combinations | GROUP BY 2 columns, HAVING |
| Q5 | Supplier quality scorecard with risk tier | Conditional SUM(CASE), CASE on aggregate |
| Q6 | High-revenue SKUs with above-average defect rates | Subqueries in WHERE |
| Q7 | SKUs with manufacturing cost 50%+ above type average | CTE + INNER JOIN |
| Q8 | Top 3 SKUs per product type | RANK() OVER (PARTITION BY) |
| Q9 | ABC inventory classification (Pareto) | Running SUM() OVER, CASE |
| Q10 | Route savings vs cheapest route per transport mode | RANK(), MIN() OVER (PARTITION BY) |

## Key findings
- **100 SKUs, 46,099 units sold, $577.6K revenue**, average lead time 16 days, average defect rate 2.28%. Skincare brings 41.8% of revenue.
- **Stock-out risk:** SKU9 (980 units sold, 14 left, 27-day lead time) and SKU36 (963 sold, 18 left, 23-day lead time), both from Supplier 2, will run out long before they can be restocked.
- **Supplier 4 has 0 passed inspections and a 66.7% fail rate.** Supplier 5 has the highest average defect rate (2.67%). Supplier 1 is the best performer (1.80% defects, 13 passes).
- **21 SKUs** earn above-average revenue *and* have above-average defect rates: the most expensive quality problems.
- **25 SKUs cost 50%+ more to make than their product-type average.** SKU7 and SKU23 (cosmetics) are about 130% above.
- **59 SKUs make 80% of revenue.** Revenue is spread widely, so a 16-SKU "C" tail (5% of revenue) is the first candidate for range cuts.
- **Route B is the most expensive route for Air, Rail and Sea.** Moving every SKU to the cheapest route per mode would save about **$5.1K, around 9.6% of transport cost**.

## Recommendations
1. Raise reorder points for SKU9 and SKU36 now and add safety stock for long-lead-time best sellers.
2. Put Supplier 4 on a quality improvement plan (no passed inspections) and shift volume towards Supplier 1.
3. Renegotiate manufacturing cost on the 25 SKUs that are 50%+ above their type average.
4. Re-route Rail and Sea shipments away from Route B.
