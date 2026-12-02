# Project 3: Global Shipment Delivery & Freight Cost Analysis

**Domain:** Supply chain / global logistics & procurement | **Tool:** MySQL 8 | **Level:** Basic to window functions

## Business problem
The USAID Supply Chain Management System (SCMS) shipped $1.6B of medicines and test kits to 43 countries.
Late shipments mean stock-outs at clinics, and freight is a large hidden cost.
The logistics team wants to know **which countries, vendors and shipment modes cause delays and drive up freight cost**.

## Dataset
- **Source:** [Supply Chain Shipment Pricing Data (Kaggle)](https://www.kaggle.com/datasets/divyeshardeshana/supply-chain-shipment-pricing-data)
- **File:** `SCMS_Delivery_History_Dataset.csv`, 10,324 shipments x 33 columns, 2006 to 2015
- **Table built:** `shipments`. The raw file mixes numbers and text in the same column (for example freight = "Freight Included in Commodity Cost"),
  so `setup.sql` loads a text staging table first, then cleans it into typed columns and calculates `delay_days`.

## How to run
1. Download the CSV from Kaggle.
2. Run `setup.sql` (update the file path. The original file uses `\r` line endings, see the comment in the script).
3. Run `analysis_queries.sql`. Expected output is in [`results.md`](results.md).

## Queries (10)
| # | Business question | SQL concepts |
|---|---|---|
| Q1 | Volume, value, freight spend, on-time rate | Aggregates, conditional aggregation |
| Q2 | 10 worst delays (30+ days late) | WHERE, ORDER BY, LIMIT |
| Q3 | Reliability vs cost by shipment mode | GROUP BY, NULL handling |
| Q4 | Countries with 100+ shipments and >10% late | HAVING |
| Q5 | Delay profile: direct from vendor vs regional warehouse | CASE buckets + CASE pivot |
| Q6 | Vendors with freight cost per kg above company rate | Subquery in HAVING |
| Q7 | Countries with the most value delivered late | 2 CTEs, LEFT JOIN, COALESCE |
| Q8 | Top 3 vendors per product group | DENSE_RANK() OVER (PARTITION BY) |
| Q9 | Year-over-year value growth and on-time trend | LAG() |
| Q10 | Freight spend Pareto by country | ROW_NUMBER(), cumulative SUM() OVER |

## Key findings
- **10,324 shipments, $1.63B of goods, $68.8M of recorded freight. 88.5% arrive on time, but late shipments are late by 21.4 days on average.**
- **Air is the most reliable mode (90.4% on time) but freight costs 8.5% of the goods value**, against 3.2% for Truck and 3.4% for Ocean.
- **Congo DRC has the worst late rate (24.9%).** **Mozambique has 29.3% of its shipment value ($53.3M) delivered late.**
- **Shipments from regional warehouses (RDC) are late 17.2% of the time vs 5.3% for direct vendor shipments**, even though RDC is meant to be the faster buffer.
- **Orgenics** (the largest test-kit vendor) costs **$14.45 per kg** to ship across 600 shipments, about $9.8M of freight.
- On-time performance **dropped from 96.4% (2009) to 76.5% (2011)** and then recovered to 92.1% in 2012.
- **Nigeria alone is 20.7% of the freight bill.** The top 5 countries make up 55.3%.

## Recommendations
1. Move non-urgent Air volume to Truck and Ocean where lead time allows. Freight as % of value drops by more than half.
2. Investigate the RDC process for Mozambique, Congo DRC and Zambia, the biggest sources of late value.
3. Renegotiate freight terms (or consolidate shipments) for high cost-per-kg vendors such as Orgenics.
4. Build a country-level early-warning dashboard on `delay_days` so the 2010-2011 slump cannot repeat unnoticed.
