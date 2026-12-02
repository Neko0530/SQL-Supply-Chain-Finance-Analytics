# Query results - 03-shipment-freight-cost-analysis

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Logistics KPI snapshot: volume, value, freight spend and on-time rate

| total_shipments | countries_served | vendors | total_commodity_value | total_known_freight_cost | on_time_rate_pct | avg_delay_when_late_days |
|---|---|---|---|---|---|---|
| 10,324 | 43 | 73 | 1,627,584,457.29 | 68,817,849.41 | 88.51 | 21.40 |

## Q2. The 10 worst delays: shipments delivered more than 30 days after the promised date

| shipment_id | country | vendor | shipment_mode | product_group | scheduled_delivery_date | delivered_date | delay_days | line_item_value |
|---|---|---|---|---|---|---|---|---|
| 14,542 | South Africa | Aurobindo Pharma Limited | Air | ARV | 2010-08-24 | 2011-03-04 | 192 | 19,185.00 |
| 82,595 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 74,130.00 |
| 82,596 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 77,890.08 |
| 83,709 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 792.54 |
| 83,710 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 8,232.84 |
| 84,842 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 177,580.26 |
| 85,386 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 4,911.84 |
| 85,387 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 742.27 |
| 86,592 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-27 | 2014-02-08 | 165 | 1,719.86 |
| 83,712 | Congo, DRC | SCMS from RDC | Air | ARV | 2013-08-28 | 2014-02-08 | 164 | 2,277.60 |

## Q3. Shipment mode comparison: reliability vs cost (freight as % of goods value)

| shipment_mode | shipments | on_time_rate_pct | avg_freight_cost | freight_pct_of_value |
|---|---|---|---|---|
| Air Charter | 650 | 88.46 | 21,052.14 | 5.00 |
| Ocean | 371 | 82.48 | 12,733.08 | 3.40 |
| Air | 6113 | 90.40 | 10,458.96 | 8.48 |
| Truck | 2830 | 83.92 | 10,176.41 | 3.22 |

## Q4. Problem countries: 100+ shipments and more than 10% delivered late

| country | shipments | late_shipments | late_rate_pct |
|---|---|---|---|
| Congo, DRC | 333 | 83 | 24.92 |
| Mozambique | 631 | 116 | 18.38 |
| Zambia | 683 | 108 | 15.81 |
| Zimbabwe | 538 | 77 | 14.31 |
| South Sudan | 164 | 21 | 12.80 |
| Tanzania | 519 | 66 | 12.72 |
| Kenya | 111 | 14 | 12.61 |
| Uganda | 779 | 98 | 12.58 |
| Côte d'Ivoire | 1083 | 134 | 12.37 |
| Nigeria | 1194 | 142 | 11.89 |
| Guyana | 237 | 24 | 10.13 |

## Q5. Delay profile by fulfilment route: direct from vendor vs from regional warehouse (RDC)

| delay_bucket | direct_drop_shipments | from_rdc_shipments | total_shipments |
|---|---|---|---|
| 1. Early | 405 | 2409 | 2814 |
| 2. On time | 4256 | 2068 | 6324 |
| 3. 1-7 days late | 106 | 314 | 420 |
| 4. 8-30 days late | 74 | 462 | 536 |
| 5. 30+ days late | 79 | 151 | 230 |

## Q6. Expensive vendors to ship from: freight cost per kg above the company-wide rate

| vendor | shipments | freight_cost | total_weight_kg | freight_per_kg |
|---|---|---|---|---|
| Orasure Technologies Inc. | 44 | 215,498.69 | 9,933.00 | 21.70 |
| BIO-RAD LABORATORIES (FRANCE) | 25 | 181,319.69 | 12,017.00 | 15.09 |
| Orgenics, Ltd | 600 | 9,832,557.81 | 680,374.00 | 14.45 |
| Hoffmann-La Roche ltd Basel | 21 | 72,057.63 | 5,257.00 | 13.71 |
| SHANGHAI KEHUA BIOENGINEERING CO.,LTD.  (KHB) | 70 | 2,383,953.19 | 209,605.00 | 11.37 |
| Trinity Biotech, Plc | 267 | 2,318,245.36 | 210,250.00 | 11.03 |
| ASPEN PHARMACARE | 29 | 28,541.73 | 2,795.00 | 10.21 |
| Standard Diagnostics, Inc. | 93 | 1,291,839.63 | 144,514.00 | 8.94 |
| ABBVIE LOGISTICS (FORMERLY ABBOTT LOGISTICS BV) | 307 | 1,953,114.70 | 234,653.00 | 8.32 |
| CHEMBIO DIAGNOSTIC SYSTEMS, INC. | 103 | 707,369.44 | 93,558.00 | 7.56 |
| HETERO LABS LIMITED | 176 | 2,641,009.83 | 654,646.00 | 4.03 |
| MICRO LABS LIMITED | 24 | 194,250.10 | 48,941.00 | 3.97 |
| MYLAN LABORATORIES LTD (FORMERLY MATRIX LABORATORIES) | 239 | 3,123,023.50 | 795,521.00 | 3.93 |
| BRISTOL-MYERS SQUIBB | 34 | 40,496.49 | 10,682.00 | 3.79 |

## Q7. Value at risk: which countries have the most commodity value delivered late?

| country | shipments | late_shipments | total_value | late_value | value_delivered_late_pct |
|---|---|---|---|---|---|
| Mozambique | 631 | 116 | 182,024,690.72 | 53,259,611.47 | 29.26 |
| Nigeria | 1194 | 142 | 350,272,104.87 | 49,758,109.31 | 14.21 |
| Zambia | 683 | 108 | 246,988,840.41 | 33,453,393.04 | 13.54 |
| South Africa | 1406 | 115 | 108,670,145.47 | 24,787,632.40 | 22.81 |
| Tanzania | 519 | 66 | 129,459,495.65 | 19,606,062.44 | 15.14 |
| Côte d'Ivoire | 1083 | 134 | 120,884,500.89 | 17,476,127.74 | 14.46 |
| Uganda | 779 | 98 | 96,197,336.16 | 16,871,823.08 | 17.54 |
| Zimbabwe | 538 | 77 | 104,439,960.51 | 16,211,086.21 | 15.52 |
| Rwanda | 430 | 37 | 71,127,583.08 | 7,206,078.09 | 10.13 |
| Kenya | 111 | 14 | 33,931,560.98 | 5,669,739.00 | 16.71 |

## Q8. Supplier concentration: top 3 vendors by value in each product group

| product_group | vendor | shipments | total_value | value_rank |
|---|---|---|---|---|
| ACT | NOVARTIS PHARMA SERVICES AG | 5 | 456,065.40 | 1 |
| ACT | MISSIONPHARMA A/S | 2 | 140,840.00 | 2 |
| ACT | IDA FOUNDATION | 9 | 67,475.54 | 3 |
| ANTM | THE MEDICAL EXPORT GROUP BV | 1 | 100,540.00 | 1 |
| ANTM | AMSTELFARMA B.V. | 7 | 98,016.10 | 2 |
| ANTM | IMRES B.V. | 4 | 57,246.35 | 3 |
| ARV | Aurobindo Pharma Limited | 668 | 91,383,710.67 | 1 |
| ARV | MYLAN LABORATORIES LTD (FORMERLY MATRIX LABORATORIES) | 317 | 72,213,665.51 | 2 |
| ARV | HETERO LABS LIMITED | 277 | 42,881,567.05 | 3 |
| HRDT | Orgenics, Ltd | 754 | 147,703,351.01 | 1 |
| HRDT | Trinity Biotech, Plc | 356 | 20,769,341.25 | 2 |
| HRDT | Standard Diagnostics, Inc. | 97 | 8,887,000.90 | 3 |
| MRDT | ACCESS BIO, INC. | 1 | 50,520.60 | 1 |
| MRDT | ZEPHYR BIOMEDICALS | 5 | 30,450.00 | 2 |
| MRDT | Premier Medical Corporation Ltd. | 1 | 49.50 | 3 |

## Q9. Year-over-year trend: shipment value growth and change in on-time performance

| delivery_year | shipments | total_value | value_yoy_growth_pct | on_time_rate_pct | on_time_change_pts |
|---|---|---|---|---|---|
| 2006 | 65 | 4,844,512.44 | NULL | 100.00 | NULL |
| 2007 | 672 | 59,273,354.99 | 1,123.52 | 97.92 | -2.08 |
| 2008 | 1029 | 112,098,157.37 | 89.12 | 98.74 | 0.82 |
| 2009 | 1253 | 132,410,114.30 | 18.12 | 96.41 | -2.33 |
| 2010 | 1204 | 165,250,895.43 | 24.80 | 84.14 | -12.27 |
| 2011 | 1011 | 217,428,967.83 | 31.58 | 76.46 | -7.68 |
| 2012 | 1273 | 248,639,226.51 | 14.35 | 92.07 | 15.61 |
| 2013 | 1272 | 223,583,765.25 | -10.08 | 82.08 | -9.99 |
| 2014 | 1528 | 255,897,106.68 | 14.45 | 84.55 | 2.48 |
| 2015 | 1017 | 208,158,356.49 | -18.66 | 88.20 | 3.65 |

## Q10. Freight spend Pareto: which countries make up most of the freight bill?

| freight_rank | country | freight_cost | share_pct | cumulative_share_pct |
|---|---|---|---|---|
| 1 | Nigeria | 14,268,550.39 | 20.73 | 20.73 |
| 2 | Zambia | 6,310,437.21 | 9.17 | 29.90 |
| 3 | Côte d'Ivoire | 6,092,165.51 | 8.85 | 38.76 |
| 4 | Rwanda | 5,893,493.23 | 8.56 | 47.32 |
| 5 | Uganda | 5,484,292.24 | 7.97 | 55.29 |
| 6 | Tanzania | 4,827,989.32 | 7.02 | 62.30 |
| 7 | Zimbabwe | 4,318,000.86 | 6.27 | 68.58 |
| 8 | Haiti | 4,000,498.93 | 5.81 | 74.39 |
| 9 | Mozambique | 3,294,121.06 | 4.79 | 79.18 |
| 10 | Vietnam | 2,737,277.29 | 3.98 | 83.16 |
