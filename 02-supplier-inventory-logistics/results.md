# Query results - 02-supplier-inventory-logistics

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Supply chain KPI snapshot

| total_skus | units_sold | total_revenue | total_shipping_cost | total_transport_cost | avg_lead_time_days | avg_defect_rate_pct |
|---|---|---|---|---|---|---|
| 100 | 46,099 | 577,604.82 | 554.81 | 52,924.58 | 16.00 | 2.28 |

## Q2. Stock-out risk: best-selling SKUs that have fewer than 20 units left in stock

| sku | product_type | products_sold | stock_level | lead_time_days | supplier_name |
|---|---|---|---|---|---|
| SKU9 | skincare | 980 | 14 | 27 | Supplier 2 |
| SKU36 | skincare | 963 | 18 | 23 | Supplier 2 |
| SKU78 | haircare | 946 | 5 | 4 | Supplier 5 |
| SKU44 | cosmetics | 919 | 13 | 19 | Supplier 2 |
| SKU47 | skincare | 910 | 4 | 15 | Supplier 1 |
| SKU58 | skincare | 896 | 10 | 5 | Supplier 3 |
| SKU4 | skincare | 871 | 5 | 3 | Supplier 1 |
| SKU66 | skincare | 704 | 13 | 17 | Supplier 5 |
| SKU95 | haircare | 672 | 15 | 14 | Supplier 4 |
| SKU18 | haircare | 620 | 10 | 10 | Supplier 2 |

## Q3. Revenue and demand by product type

| product_type | skus | units_sold | revenue | avg_price | units_in_stock |
|---|---|---|---|---|---|
| skincare | 40 | 20,731 | 241,628.16 | 47.26 | 1608 |
| haircare | 34 | 13,611 | 174,455.39 | 46.01 | 1644 |
| cosmetics | 26 | 11,757 | 161,521.27 | 57.36 | 1525 |

## Q4. Carrier + transport mode combinations (5+ SKUs): which are slowest and most expensive?

| shipping_carrier | transport_mode | skus | avg_shipping_days | avg_shipping_cost | avg_transport_cost |
|---|---|---|---|---|---|
| Carrier C | Air | 7 | 6.57 | 5.46 | 699.16 |
| Carrier B | Road | 11 | 4.91 | 4.98 | 604.55 |
| Carrier C | Road | 7 | 3.71 | 6.55 | 603.24 |
| Carrier A | Rail | 7 | 7.43 | 6.40 | 558.71 |
| Carrier B | Rail | 15 | 6.33 | 5.23 | 553.41 |
| Carrier A | Air | 5 | 5.60 | 6.25 | 532.63 |
| Carrier B | Air | 14 | 4.21 | 6.22 | 503.37 |
| Carrier C | Rail | 6 | 6.17 | 4.98 | 492.80 |
| Carrier A | Road | 11 | 5.18 | 5.47 | 470.49 |
| Carrier C | Sea | 9 | 7.33 | 5.38 | 466.49 |
| Carrier A | Sea | 5 | 7.00 | 3.88 | 435.50 |

## Q5. Supplier quality scorecard: inspection outcomes and a risk tier for each supplier

| supplier_name | skus | passed | failed | pending | fail_rate_pct | avg_defect_rate_pct | quality_tier |
|---|---|---|---|---|---|---|---|
| Supplier 5 | 18 | 3 | 7 | 8 | 38.89 | 2.67 | High risk |
| Supplier 3 | 15 | 2 | 3 | 10 | 20.00 | 2.47 | Medium risk |
| Supplier 2 | 22 | 5 | 8 | 9 | 36.36 | 2.36 | Medium risk |
| Supplier 4 | 18 | 0 | 12 | 6 | 66.67 | 2.34 | Medium risk |
| Supplier 1 | 27 | 13 | 6 | 8 | 22.22 | 1.80 | Low risk |

## Q6. High-value, poor-quality SKUs: revenue above average AND defect rate above average

| sku | product_type | supplier_name | revenue | defect_rate_pct | inspection_result |
|---|---|---|---|---|---|
| SKU31 | skincare | Supplier 3 | 9,655.14 | 2.99 | Pending |
| SKU2 | haircare | Supplier 1 | 9,577.75 | 4.58 | Pending |
| SKU24 | haircare | Supplier 2 | 9,049.08 | 3.69 | Pending |
| SKU60 | skincare | Supplier 4 | 8,864.08 | 2.85 | Fail |
| SKU80 | skincare | Supplier 3 | 8,651.67 | 2.85 | Fail |
| SKU98 | skincare | Supplier 5 | 8,525.95 | 2.91 | Pending |
| SKU66 | skincare | Supplier 5 | 8,367.72 | 3.45 | Fail |
| SKU65 | skincare | Supplier 5 | 8,354.58 | 4.91 | Fail |
| SKU29 | cosmetics | Supplier 1 | 8,318.90 | 3.88 | Pass |
| SKU20 | skincare | Supplier 1 | 8,128.03 | 4.23 | Pass |
| SKU49 | cosmetics | Supplier 5 | 8,001.61 | 2.83 | Pass |
| SKU73 | cosmetics | Supplier 4 | 7,910.89 | 4.62 | Fail |
| SKU3 | skincare | Supplier 5 | 7,766.84 | 4.75 | Fail |
| SKU96 | cosmetics | Supplier 3 | 7,698.42 | 3.87 | Pending |
| SKU36 | skincare | Supplier 2 | 7,573.40 | 3.81 | Fail |

_...6 more rows_

## Q7. Cost-saving targets: SKUs whose manufacturing cost is 50%+ above their product-type average

| sku | product_type | supplier_name | mfg_cost | type_avg_mfg_cost | pct_above_type_avg |
|---|---|---|---|---|---|
| SKU7 | cosmetics | Supplier 4 | 99.47 | 43.05 | 131.03 |
| SKU23 | cosmetics | Supplier 5 | 98.61 | 43.05 | 129.04 |
| SKU83 | haircare | Supplier 1 | 97.73 | 48.46 | 101.68 |
| SKU68 | haircare | Supplier 2 | 97.11 | 48.46 | 100.41 |
| SKU13 | skincare | Supplier 5 | 97.83 | 48.99 | 99.68 |
| SKU15 | skincare | Supplier 1 | 97.12 | 48.99 | 98.23 |
| SKU10 | skincare | Supplier 5 | 96.53 | 48.99 | 97.02 |
| SKU42 | skincare | Supplier 5 | 96.42 | 48.99 | 96.81 |
| SKU41 | skincare | Supplier 4 | 95.33 | 48.99 | 94.58 |
| SKU4 | skincare | Supplier 1 | 92.07 | 48.99 | 87.91 |
| SKU40 | skincare | Supplier 1 | 88.18 | 48.99 | 79.98 |
| SKU60 | skincare | Supplier 4 | 87.21 | 48.99 | 78.01 |
| SKU90 | skincare | Supplier 3 | 85.68 | 48.99 | 74.87 |
| SKU53 | skincare | Supplier 1 | 83.34 | 48.99 | 70.11 |
| SKU19 | skincare | Supplier 4 | 82.37 | 48.99 | 68.13 |

_...10 more rows_

## Q8. Top 3 SKUs by revenue in each product type

| product_type | sku | revenue | products_sold | revenue_rank |
|---|---|---|---|---|
| cosmetics | SKU38 | 9,692.32 | 705 | 1 |
| cosmetics | SKU88 | 9,444.74 | 737 | 2 |
| cosmetics | SKU23 | 8,858.37 | 391 | 3 |
| haircare | SKU51 | 9,866.47 | 154 | 1 |
| haircare | SKU2 | 9,577.75 | 8 | 2 |
| haircare | SKU18 | 9,364.67 | 620 | 3 |
| skincare | SKU31 | 9,655.14 | 168 | 1 |
| skincare | SKU90 | 9,592.63 | 320 | 2 |
| skincare | SKU32 | 9,571.55 | 781 | 3 |

## Q9. ABC inventory classification: which SKUs drive 80% of revenue?

| abc_class | skus | revenue |
|---|---|---|
| A - first 80% of revenue | 59 | 459,818.45 |
| B - next 15% of revenue | 25 | 87,790.22 |
| C - last 5% of revenue | 16 | 29,996.15 |

## Q10. Route optimisation: extra cost of each route vs the cheapest route for the same transport mode

| transport_mode | route | skus | avg_transport_cost | cost_rank | extra_cost_per_sku | potential_saving |
|---|---|---|---|---|---|---|
| Air | Route A | 11 | 527.35 | 1 | 0.00 | 0.00 |
| Air | Route C | 8 | 542.35 | 2 | 14.99 | 119.95 |
| Air | Route B | 7 | 637.84 | 3 | 110.48 | 773.38 |
| Rail | Route C | 3 | 456.94 | 1 | 0.00 | 0.00 |
| Rail | Route A | 14 | 485.05 | 2 | 28.11 | 393.60 |
| Rail | Route B | 11 | 637.04 | 3 | 180.10 | 1,981.11 |
| Road | Route A | 11 | 539.49 | 1 | 0.00 | 0.00 |
| Road | Route B | 13 | 552.39 | 2 | 12.90 | 167.69 |
| Road | Route C | 5 | 586.54 | 3 | 47.05 | 235.24 |
| Sea | Route A | 7 | 335.68 | 1 | 0.00 | 0.00 |
| Sea | Route C | 4 | 341.78 | 2 | 6.10 | 24.41 |
| Sea | Route B | 6 | 564.34 | 3 | 228.66 | 1,371.95 |
