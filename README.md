# SQL Business Analytics Portfolio: Supply Chain & Finance

Five end-to-end SQL projects on real Kaggle datasets, each answering **10 business questions** that a supply chain
or financial services company would actually ask. The queries go step by step from basic aggregation to
**CTEs and window functions**, and every project ends with findings and recommendations.

**Author:** Suraj Narayanan Kutty | Data Analyst / Data Scientist | [GitHub](https://github.com/Neko0530)

---

## Projects

| # | Project | Industry | Dataset (Kaggle) | Rows | Headline finding |
|---|---|---|---|---|---|
| 1 | [Supply Chain Delivery Performance & Profitability](01-supply-chain-delivery-performance) | Supply chain / retail logistics | [DataCo Smart Supply Chain](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis) | 180,519 | First Class shipping is late **100%** of the time. The top 25% of customers drive **58.6%** of revenue. |
| 2 | [Supplier, Inventory & Logistics Cost Analysis](02-supplier-inventory-logistics) | Supply chain / procurement | [Supply Chain Analysis](https://www.kaggle.com/datasets/harshsingh2209/supply-chain-analysis) | 100 SKUs | Supplier 4 has **0 passed inspections**. Two best sellers will stock out before restock. |
| 3 | [Global Shipment Delivery & Freight Cost Analysis](03-shipment-freight-cost-analysis) | Supply chain / global logistics | [Supply Chain Shipment Pricing (USAID)](https://www.kaggle.com/datasets/divyeshardeshana/supply-chain-shipment-pricing-data) | 10,324 | Air freight costs **8.5%** of goods value vs **3.2%** by truck. Warehouse (RDC) shipments are late 3x as often. |
| 4 | [Credit Risk & Loan Default Analysis](04-credit-risk-loan-default) | Banking / lending | [Credit Risk Dataset](https://www.kaggle.com/datasets/laotse/credit-risk-dataset) | 32,581 | Grade D = 11% of loans but **31.7%** of expected loss. A 14% rate cut-off avoids **45%** of defaults. |
| 5 | [Bank Transaction Fraud Detection](05-bank-transaction-fraud-detection) | Banking / fraud | [Bank Transaction Fraud Detection](https://www.kaggle.com/datasets/valakhorasani/bank-transaction-dataset-for-fraud-detection) | 2,512 | Rule-based tiers cut the review queue by **86%**. A card-testing pattern was found with LAG(). |

## SQL skills covered (every project)

| Level | Concepts |
|---|---|
| Basics | `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, aggregate functions, `COUNT(DISTINCT)`, `ROUND` |
| Grouping | `GROUP BY` (one and many columns), `HAVING` with aggregate conditions |
| Logic | `CASE WHEN` buckets, conditional aggregation `SUM(CASE ...)`, CASE pivots, `COALESCE`, `NULLIF`, NULL handling |
| Subqueries | Scalar subqueries in `SELECT`, `WHERE` and `HAVING` |
| CTEs & joins | Multi-step `WITH` queries, `INNER JOIN`, `LEFT JOIN`, `CROSS JOIN` |
| Window functions | `RANK`, `DENSE_RANK`, `ROW_NUMBER`, `NTILE`, `LAG`, running totals, moving averages, share of total with `SUM() OVER ()` |
| Data prep | `LOAD DATA` with column mapping, `STR_TO_DATE`, `DATEDIFF`, `REGEXP` cleaning, staging to clean table |

## Repository layout
```
<project-folder>/
  README.md              business problem, query map, key findings, recommendations
  setup.sql              CREATE TABLE + LOAD DATA (+ cleaning where needed)
  analysis_queries.sql   the 10 analysis queries, each commented with the business question
  results.md             output of every query on the full dataset
```

## How to run
1. Install **MySQL 8.0+** (and MySQL Workbench if you like a GUI).
2. Allow local file loading: `SET GLOBAL local_infile = 1;` and enable `OPT_LOCAL_INFILE=1` in the Workbench connection (Advanced tab).
3. Download the dataset from the Kaggle link in the project folder.
4. Open `setup.sql`, change the file path in `LOAD DATA`, run it.
5. Run `analysis_queries.sql` one query at a time and compare with `results.md`.

Queries use standard SQL (no table aliases, no vendor-only functions in the analysis files), so they also run on
PostgreSQL / SQL Server with small changes (`YEAR()`, `LIMIT`, `FLOOR` equivalents).

## Notes
- Datasets are not stored in this repo. Please download them from Kaggle under their original licences.
- Every query was executed against the full dataset, and the output is saved in each project's `results.md`.
- Financial figures in Project 4 (expected loss) use a 45% LGD assumption and are estimates for illustration.
