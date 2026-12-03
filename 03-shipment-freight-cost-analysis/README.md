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
| Q1 | Overall KPIs incl. on-time % | Aggregates, CASE |
| Q2 | 10 most delayed shipments | WHERE, ORDER BY, LIMIT |
| Q3 | Freight cost and on-time % by mode | GROUP BY |
| Q4 | Late % by country (100+ shipments) | HAVING |
| Q5 | On time vs late: direct vs warehouse | CASE WHEN |
| Q6 | Shipments with above-average freight | Subquery |
| Q7 | Countries with most value delivered late | CTE |
| Q8 | Top 3 vendors per product group | RANK() OVER (PARTITION BY) |
| Q9 | On-time % vs previous year | LAG() |
| Q10 | Freight by country with running total | SUM() OVER (ORDER BY) |

## Key findings
- **10,324 shipments, $1.63B of goods, $68.8M of recorded freight. 88.5% arrive on time.**
- **Air Charter costs about $21K per shipment, double Air ($10.5K) and Truck ($10.2K).** Air is the most reliable mode (90.4% on time).
- **Congo DRC has the worst late rate (24.9%).** **Mozambique has the most shipment value delivered late ($53.3M).**
- **Shipments from regional warehouses (RDC) are late 17.2% of the time vs 5.3% for direct vendor shipments**, even though RDC is meant to be the faster buffer.
- **Shanghai Kehua (KHB)** appears in 5 of the 10 most expensive shipments, with freight of up to $289.7K on a single shipment.
- On-time performance **dropped from 96.4% (2009) to 76.5% (2011)** and then recovered to 92.1% in 2012.
- **Nigeria has the biggest freight bill ($14.3M)**, more than double Zambia in second place ($6.3M).

## Recommendations
1. Use Air Charter only for emergencies, and move non-urgent volume to Truck where lead time allows.
2. Investigate the RDC process for Mozambique, Congo DRC and Zambia, the biggest sources of late value.
3. Renegotiate freight terms (or consolidate shipments) for vendors with very expensive shipments, such as KHB.
4. Build a country-level early-warning dashboard on `delay_days` so the 2010-2011 slump cannot repeat unnoticed.
