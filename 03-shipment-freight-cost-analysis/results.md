# Query results - 03-shipment-freight-cost-analysis

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Overall KPIs: shipments, countries, value, freight and on-time %

| total_shipments | countries | total_value | total_freight | on_time_pct |
|---|---|---|---|---|
| 10,324 | 43 | 1,627,584,457.29 | 68,817,849.41 | 88.51 |

## Q2. The 10 most delayed shipments

| shipment_id | country | vendor | shipment_mode | delay_days |
|---|---|---|---|---|
| 14,542 | South Africa | Aurobindo Pharma Limited | Air | 192 |
| 82,595 | Congo, DRC | SCMS from RDC | Air | 165 |
| 82,596 | Congo, DRC | SCMS from RDC | Air | 165 |
| 83,709 | Congo, DRC | SCMS from RDC | Air | 165 |
| 83,710 | Congo, DRC | SCMS from RDC | Air | 165 |
| 84,842 | Congo, DRC | SCMS from RDC | Air | 165 |
| 85,386 | Congo, DRC | SCMS from RDC | Air | 165 |
| 85,387 | Congo, DRC | SCMS from RDC | Air | 165 |
| 86,592 | Congo, DRC | SCMS from RDC | Air | 165 |
| 83,712 | Congo, DRC | SCMS from RDC | Air | 164 |

## Q3. Shipments, average freight cost and on-time % by shipment mode

| shipment_mode | shipments | avg_freight_cost | on_time_pct |
|---|---|---|---|
| Air Charter | 650 | 21,052.14 | 88.46 |
| Ocean | 371 | 12,733.08 | 82.48 |
| Air | 6113 | 10,458.96 | 90.40 |
| Truck | 2830 | 10,176.41 | 83.92 |

## Q4. Late % by country (countries with 100+ shipments)

| country | shipments | late_pct |
|---|---|---|
| Congo, DRC | 333 | 24.92 |
| Mozambique | 631 | 18.38 |
| Zambia | 683 | 15.81 |
| Zimbabwe | 538 | 14.31 |
| South Sudan | 164 | 12.80 |
| Tanzania | 519 | 12.72 |
| Kenya | 111 | 12.61 |
| Uganda | 779 | 12.58 |
| Côte d'Ivoire | 1083 | 12.37 |
| Nigeria | 1194 | 11.89 |
| Guyana | 237 | 10.13 |
| Haiti | 655 | 9.47 |
| Rwanda | 430 | 8.60 |
| South Africa | 1406 | 8.18 |
| Ethiopia | 216 | 5.56 |

_...1 more rows_

## Q5. On time vs late: direct from vendor vs from regional warehouse (RDC)

| fulfill_via | delivery_result | shipments |
|---|---|---|
| Direct Drop | Late | 259 |
| Direct Drop | On time | 4661 |
| From RDC | Late | 927 |
| From RDC | On time | 4477 |

## Q6. Shipments whose freight cost is above the average freight cost

| shipment_id | country | vendor | shipment_mode | freight_cost_usd |
|---|---|---|---|---|
| 37,835 | Rwanda | SHANGHAI KEHUA BIOENGINEERING CO.,LTD.  (KHB) | Air | 289,653.20 |
| 42,000 | Kenya | SHANGHAI KEHUA BIOENGINEERING CO.,LTD.  (KHB) | Air | 241,407.27 |
| 85,005 | Nigeria | SCMS from RDC | Air Charter | 194,623.44 |
| 40,665 | Ethiopia | SHANGHAI KEHUA BIOENGINEERING CO.,LTD.  (KHB) | Air | 161,962.32 |
| 82,554 | Haiti | SCMS from RDC | Air | 161,712.87 |
| 61,546 | Ethiopia | SHANGHAI KEHUA BIOENGINEERING CO.,LTD.  (KHB) | Air | 152,368.70 |
| 37,324 | Uganda | MYLAN LABORATORIES LTD (FORMERLY MATRIX LABORATORIES) | Air | 146,850.66 |
| 49,585 | Mozambique | HETERO LABS LIMITED | Air | 146,734.85 |
| 76,374 | Rwanda | SHANGHAI KEHUA BIOENGINEERING CO.,LTD.  (KHB) | Air | 139,951.34 |
| 82,914 | Uganda | SCMS from RDC | Air | 132,890.27 |

## Q7. Countries with the most shipment value delivered late

| country | late_shipments | late_value |
|---|---|---|
| Mozambique | 116 | 53,259,611.47 |
| Nigeria | 142 | 49,758,109.31 |
| Zambia | 108 | 33,453,393.04 |
| South Africa | 115 | 24,787,632.40 |
| Tanzania | 66 | 19,606,062.44 |
| Côte d'Ivoire | 134 | 17,476,127.74 |
| Uganda | 98 | 16,871,823.08 |
| Zimbabwe | 77 | 16,211,086.21 |
| Rwanda | 37 | 7,206,078.09 |
| Kenya | 14 | 5,669,739.00 |

## Q8. Top 3 vendors by shipment value in each product group

| product_group | vendor | total_value | value_rank |
|---|---|---|---|
| ACT | NOVARTIS PHARMA SERVICES AG | 456,065.40 | 1 |
| ACT | MISSIONPHARMA A/S | 140,840.00 | 2 |
| ACT | IDA FOUNDATION | 67,475.54 | 3 |
| ANTM | THE MEDICAL EXPORT GROUP BV | 100,540.00 | 1 |
| ANTM | AMSTELFARMA B.V. | 98,016.10 | 2 |
| ANTM | IMRES B.V. | 57,246.35 | 3 |
| ARV | Aurobindo Pharma Limited | 91,383,710.67 | 1 |
| ARV | MYLAN LABORATORIES LTD (FORMERLY MATRIX LABORATORIES) | 72,213,665.51 | 2 |
| ARV | HETERO LABS LIMITED | 42,881,567.05 | 3 |
| HRDT | Orgenics, Ltd | 147,703,351.01 | 1 |
| HRDT | Trinity Biotech, Plc | 20,769,341.25 | 2 |
| HRDT | Standard Diagnostics, Inc. | 8,887,000.90 | 3 |
| MRDT | ACCESS BIO, INC. | 50,520.60 | 1 |
| MRDT | ZEPHYR BIOMEDICALS | 30,450.00 | 2 |
| MRDT | Premier Medical Corporation Ltd. | 49.50 | 3 |

## Q9. On-time % per year compared with the previous year

| delivery_year | shipments | on_time_pct | previous_year_on_time_pct |
|---|---|---|---|
| 2006 | 65 | 100.00 | NULL |
| 2007 | 672 | 97.92 | 100.00 |
| 2008 | 1029 | 98.74 | 97.92 |
| 2009 | 1253 | 96.41 | 98.74 |
| 2010 | 1204 | 84.14 | 96.41 |
| 2011 | 1011 | 76.46 | 84.14 |
| 2012 | 1273 | 92.07 | 76.46 |
| 2013 | 1272 | 82.08 | 92.07 |
| 2014 | 1528 | 84.55 | 82.08 |
| 2015 | 1017 | 88.20 | 84.55 |

## Q10. Freight cost by country with a running total (top 10 countries)

| country | freight_cost | running_total |
|---|---|---|
| Nigeria | 14,268,550.39 | 14,268,550.39 |
| Zambia | 6,310,437.21 | 20,578,987.60 |
| Côte d'Ivoire | 6,092,165.51 | 26,671,153.11 |
| Rwanda | 5,893,493.23 | 32,564,646.34 |
| Uganda | 5,484,292.24 | 38,048,938.58 |
| Tanzania | 4,827,989.32 | 42,876,927.90 |
| Zimbabwe | 4,318,000.86 | 47,194,928.76 |
| Haiti | 4,000,498.93 | 51,195,427.69 |
| Mozambique | 3,294,121.06 | 54,489,548.75 |
| Vietnam | 2,737,277.29 | 57,226,826.04 |
