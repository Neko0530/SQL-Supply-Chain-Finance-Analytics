# Project 1: Supply Chain Delivery Performance & Profitability

**Domain:** Supply chain / logistics | **Tool:** MySQL 8 | **Level:** Basic to window functions

## Business problem
DataCo, a global retailer, ships 180K+ order lines to 5 markets. More than half of them arrive late.
Operations leadership wants to know **where delivery promises are broken, what it costs, and where the money is leaking**
(late shipping, loss-making discounts, suspected fraud), so they can fix carriers, delivery promises and pricing.

## Dataset
- **Source:** [DataCo Smart Supply Chain for Big Data Analysis (Kaggle)](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis)
- **File:** `DataCoSupplyChainDataset.csv`, 180,519 rows x 53 columns, orders from Jan 2015 to Jan 2018
- **Table built:** `supply_chain_orders` (32 analysis columns, personal data such as names, emails and passwords deliberately not loaded)

## How to run
1. Download the CSV from Kaggle.
2. Run `setup.sql` in MySQL Workbench (update the file path in `LOAD DATA`).
3. Run `analysis_queries.sql` query by query. Expected output is in [`results.md`](results.md).

## Queries (10)
| # | Business question | SQL concepts |
|---|---|---|
| Q1 | Executive KPIs: orders, revenue, profit margin, late rate | Aggregates, COUNT(DISTINCT) |
| Q2 | Which shipping mode breaks its promise most often? | WHERE, GROUP BY, ORDER BY |
| Q3 | High-volume regions with late rate above 55% | GROUP BY 2 columns, HAVING |
| Q4 | Top 10 categories by total loss | WHERE on a measure, LIMIT |
| Q5 | How late are late deliveries? (delay buckets) | CASE WHEN, scalar subquery |
| Q6 | Products late more often than the company average | Subquery in HAVING |
| Q7 | Suspected-fraud share of revenue per market | Multiple CTEs, INNER JOIN |
| Q8 | Top 3 categories in every market | DENSE_RANK() OVER (PARTITION BY) |
| Q9 | Monthly revenue, MoM growth, YTD running total | LAG(), running SUM() OVER |
| Q10 | Revenue share of each customer quartile | NTILE(4), SUM(SUM()) OVER () |

## Key findings
- **$33.05M revenue, $3.97M profit (12.0% margin), 65,752 orders. 54.8% of order lines carry a late-delivery flag.**
- **First Class is late 100% of the time**: it promises 1 day and takes 2. Second Class is late 79.8% of the time (promises 2 days, takes about 4). Standard Class is the most reliable at 39.8%.
- Of shipped lines, **57.3% arrive after the promised date** (33.6% one day late, 16.0% two days, 7.8% three or more). Average profit per line falls from $22.71 (on time) to $20.70 (3+ days late).
- **Fishing is the #1 revenue category in every market and also the biggest loss pool** (-$728.6K on loss-making lines), followed by Cleats and Camping & Hiking. The same 3 categories lead revenue in all 5 markets.
- **Suspected fraud = 2.0% to 2.3% of revenue in every market** (1,488 orders, about $741K). USCA has the highest share at 2.34%.
- **The top 25% of customers generate 58.6% of revenue**, the bottom 25% only 1.7%.
- Data note: monthly order lines fall by more than half from October 2017, so the last 4 months should be read with care.

## Recommendations
1. Reset First and Second Class delivery promises to what carriers actually achieve, or renegotiate carrier SLAs. Customers paying for premium shipping are almost always disappointed.
2. Review discounting in Fishing, Cleats and Camping & Hiking: high revenue but the largest losses.
3. Launch a retention programme for the top customer quartile (58.6% of revenue).
4. Add automated fraud screening at checkout. About $741K of revenue sits in suspected-fraud orders.
