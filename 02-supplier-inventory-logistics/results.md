# Query results - 02-supplier-inventory-logistics

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Overall KPIs

| total_skus | units_sold | total_revenue | avg_defect_rate |
|---|---|---|---|
| 100 | 46,099 | 577,604.82 | 2.28 |

## Q2. Best sellers with fewer than 20 units left in stock (stock-out risk)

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

## Q3. Revenue by product type

| product_type | skus | units_sold | revenue |
|---|---|---|---|
| skincare | 40 | 20,731 | 241,628.16 |
| haircare | 34 | 13,611 | 174,455.39 |
| cosmetics | 26 | 11,757 | 161,521.27 |

## Q4. Average transport cost by carrier and transport mode (5+ SKUs only)

| shipping_carrier | transport_mode | skus | avg_transport_cost |
|---|---|---|---|
| Carrier C | Air | 7 | 699.16 |
| Carrier B | Road | 11 | 604.55 |
| Carrier C | Road | 7 | 603.24 |
| Carrier A | Rail | 7 | 558.71 |
| Carrier B | Rail | 15 | 553.41 |
| Carrier A | Air | 5 | 532.63 |
| Carrier B | Air | 14 | 503.37 |
| Carrier C | Rail | 6 | 492.80 |
| Carrier A | Road | 11 | 470.49 |
| Carrier C | Sea | 9 | 466.49 |
| Carrier A | Sea | 5 | 435.50 |

## Q5. Supplier quality: passed and failed inspections

| supplier_name | skus | passed | failed | avg_defect_rate |
|---|---|---|---|---|
| Supplier 5 | 18 | 3 | 7 | 2.67 |
| Supplier 3 | 15 | 2 | 3 | 2.47 |
| Supplier 2 | 22 | 5 | 8 | 2.36 |
| Supplier 4 | 18 | 0 | 12 | 2.34 |
| Supplier 1 | 27 | 13 | 6 | 1.80 |

## Q6. SKUs with above-average revenue AND above-average defect rate

| sku | product_type | supplier_name | revenue | defect_rate |
|---|---|---|---|---|
| SKU31 | skincare | Supplier 3 | 9,655.14 | 2.99 |
| SKU2 | haircare | Supplier 1 | 9,577.75 | 4.58 |
| SKU24 | haircare | Supplier 2 | 9,049.08 | 3.69 |
| SKU60 | skincare | Supplier 4 | 8,864.08 | 2.85 |
| SKU80 | skincare | Supplier 3 | 8,651.67 | 2.85 |
| SKU98 | skincare | Supplier 5 | 8,525.95 | 2.91 |
| SKU66 | skincare | Supplier 5 | 8,367.72 | 3.45 |
| SKU65 | skincare | Supplier 5 | 8,354.58 | 4.91 |
| SKU29 | cosmetics | Supplier 1 | 8,318.90 | 3.88 |
| SKU20 | skincare | Supplier 1 | 8,128.03 | 4.23 |
| SKU49 | cosmetics | Supplier 5 | 8,001.61 | 2.83 |
| SKU73 | cosmetics | Supplier 4 | 7,910.89 | 4.62 |
| SKU3 | skincare | Supplier 5 | 7,766.84 | 4.75 |
| SKU96 | cosmetics | Supplier 3 | 7,698.42 | 3.87 |
| SKU36 | skincare | Supplier 2 | 7,573.40 | 3.81 |

_...6 more rows_

## Q7. SKUs that cost 50%+ more to make than their product-type average

| sku | product_type | manufacturing_cost | type_avg_cost |
|---|---|---|---|
| SKU7 | cosmetics | 99.47 | 43.05 |
| SKU23 | cosmetics | 98.61 | 43.05 |
| SKU13 | skincare | 97.83 | 48.99 |
| SKU83 | haircare | 97.73 | 48.46 |
| SKU15 | skincare | 97.12 | 48.99 |
| SKU68 | haircare | 97.11 | 48.46 |
| SKU10 | skincare | 96.53 | 48.99 |
| SKU42 | skincare | 96.42 | 48.99 |
| SKU41 | skincare | 95.33 | 48.99 |
| SKU4 | skincare | 92.07 | 48.99 |
| SKU40 | skincare | 88.18 | 48.99 |
| SKU60 | skincare | 87.21 | 48.99 |
| SKU90 | skincare | 85.68 | 48.99 |
| SKU53 | skincare | 83.34 | 48.99 |
| SKU19 | skincare | 82.37 | 48.99 |

_...10 more rows_

## Q8. Top 3 SKUs by revenue in each product type

| product_type | sku | revenue | revenue_rank |
|---|---|---|---|
| cosmetics | SKU38 | 9,692.32 | 1 |
| cosmetics | SKU88 | 9,444.74 | 2 |
| cosmetics | SKU23 | 8,858.37 | 3 |
| haircare | SKU51 | 9,866.47 | 1 |
| haircare | SKU2 | 9,577.75 | 2 |
| haircare | SKU18 | 9,364.67 | 3 |
| skincare | SKU31 | 9,655.14 | 1 |
| skincare | SKU90 | 9,592.63 | 2 |
| skincare | SKU32 | 9,571.55 | 3 |

## Q9. Running total of revenue from the best-selling SKU down (how fast do we reach 80%?)

| sku | revenue | running_revenue |
|---|---|---|
| SKU51 | 9,866.47 | 9,866.47 |
| SKU38 | 9,692.32 | 19,558.78 |
| SKU31 | 9,655.14 | 29,213.92 |
| SKU90 | 9,592.63 | 38,806.55 |
| SKU2 | 9,577.75 | 48,384.30 |
| SKU32 | 9,571.55 | 57,955.85 |
| SKU67 | 9,473.80 | 67,429.65 |
| SKU88 | 9,444.74 | 76,874.39 |
| SKU52 | 9,435.76 | 86,310.15 |
| SKU18 | 9,364.67 | 95,674.83 |
| SKU99 | 9,185.19 | 104,860.01 |
| SKU34 | 9,061.71 | 113,921.73 |
| SKU24 | 9,049.08 | 122,970.80 |
| SKU60 | 8,864.08 | 131,834.89 |
| SKU23 | 8,858.37 | 140,693.25 |

_...85 more rows_

## Q10. Cheapest to most expensive route for each transport mode

| transport_mode | route | avg_cost | cost_rank |
|---|---|---|---|
| Air | Route A | 527.35 | 1 |
| Air | Route C | 542.35 | 2 |
| Air | Route B | 637.84 | 3 |
| Rail | Route C | 456.94 | 1 |
| Rail | Route A | 485.05 | 2 |
| Rail | Route B | 637.04 | 3 |
| Road | Route A | 539.49 | 1 |
| Road | Route B | 552.39 | 2 |
| Road | Route C | 586.54 | 3 |
| Sea | Route A | 335.68 | 1 |
| Sea | Route C | 341.78 | 2 |
| Sea | Route B | 564.34 | 3 |
