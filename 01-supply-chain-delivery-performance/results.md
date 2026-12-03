# Query results - 01-supply-chain-delivery-performance

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Overall KPIs: orders, revenue, profit and late delivery %

| total_orders | total_revenue | total_profit | late_delivery_pct |
|---|---|---|---|
| 65,752 | 33,054,402.38 | 3,966,902.97 | 54.83 |

## Q2. Late delivery % by shipping mode

| shipping_mode | order_lines | late_pct |
|---|---|---|
| First Class | 26,513 | 100.00 |
| Second Class | 33,806 | 79.83 |
| Same Day | 9293 | 47.93 |
| Standard Class | 103,153 | 39.77 |

## Q3. Late delivery % by region (only regions with 5,000+ order lines)

| order_region | order_lines | late_pct |
|---|---|---|
| South Asia | 7731 | 56.27 |
| Western Europe | 27,109 | 55.85 |
| East of USA | 6915 | 55.66 |
| Southeast Asia | 9539 | 55.53 |
| West Asia | 6009 | 55.28 |
| US Center  | 5887 | 55.24 |
| Central America | 28,341 | 54.75 |
| Southern Europe | 9431 | 54.38 |
| Eastern Asia | 7280 | 54.33 |
| South America | 14,935 | 54.31 |
| Northern Europe | 9792 | 54.04 |
| Oceania | 10,148 | 54.02 |
| West of USA  | 7993 | 53.96 |
| Caribbean | 8318 | 53.08 |

## Q4. Top 10 categories losing the most money

| category_name | total_loss |
|---|---|
| Fishing | -728,570.95 |
| Cleats | -452,594.21 |
| Camping & Hiking | -443,082.23 |
| Cardio Equipment | -402,647.26 |
| Water Sports | -334,569.63 |
| Women's Apparel | -323,772.87 |
| Men's Footwear | -309,269.70 |
| Indoor/Outdoor Games | -298,637.48 |
| Shop By Sport | -144,310.56 |
| Computers | -74,967.13 |

## Q5. How many order lines arrive early, on time or late?

| delivery_group | order_lines | avg_profit |
|---|---|---|
| 1. Early | 41,592 | 22.49 |
| 2. On time | 32,196 | 22.71 |
| 3. 1 day late | 57,957 | 22.07 |
| 4. 2 days late | 27,551 | 21.13 |
| 5. 3+ days late | 13,469 | 20.70 |

## Q6. Popular products (1,000+ lines) that are late more often than the company average

| product_name | order_lines | late_pct |
|---|---|---|
| Under Armour Girls' Toddler Spine Surge Runni | 10,617 | 55.24 |
| Perfect Fitness Perfect Rip Deck | 24,515 | 54.96 |
| Field & Stream Sportsman 16 Gun Fire Safe | 17,325 | 54.93 |

## Q7. Suspected fraud orders by market

| market | fraud_orders | fraud_amount |
|---|---|---|
| Europe | 426 | 227,700.36 |
| LATAM | 398 | 211,813.82 |
| Pacific Asia | 369 | 153,928.09 |
| USCA | 209 | 106,599.76 |
| Africa | 86 | 41,450.28 |

## Q8. Top 3 categories by revenue in each market

| market | category_name | revenue | revenue_rank |
|---|---|---|---|
| Africa | Fishing | 426,462.89 | 1 |
| Africa | Cleats | 267,889.61 | 2 |
| Africa | Camping & Hiking | 237,174.80 | 3 |
| Europe | Fishing | 1,729,782.45 | 1 |
| Europe | Cleats | 1,104,710.85 | 2 |
| Europe | Camping & Hiking | 1,022,725.28 | 3 |
| LATAM | Fishing | 1,827,245.20 | 1 |
| LATAM | Cleats | 1,179,502.34 | 2 |
| LATAM | Camping & Hiking | 1,132,115.35 | 3 |
| Pacific Asia | Fishing | 1,320,716.67 | 1 |
| Pacific Asia | Cleats | 824,470.07 | 2 |
| Pacific Asia | Camping & Hiking | 754,835.64 | 3 |
| USCA | Fishing | 922,728.09 | 1 |
| USCA | Cleats | 606,283.63 | 2 |
| USCA | Camping & Hiking | 553,932.56 | 3 |

## Q9. Monthly revenue compared with the previous month

| order_year | order_month | revenue | previous_month_revenue |
|---|---|---|---|
| 2015 | 1 | 945,382.16 | NULL |
| 2015 | 2 | 833,012.43 | 945,382.16 |
| 2015 | 3 | 944,050.11 | 833,012.43 |
| 2015 | 4 | 912,004.40 | 944,050.11 |
| 2015 | 5 | 943,939.77 | 912,004.40 |
| 2015 | 6 | 920,242.06 | 943,939.77 |
| 2015 | 7 | 932,936.79 | 920,242.06 |
| 2015 | 8 | 925,192.87 | 932,936.79 |
| 2015 | 9 | 914,522.37 | 925,192.87 |
| 2015 | 10 | 943,131.10 | 914,522.37 |
| 2015 | 11 | 924,602.57 | 943,131.10 |
| 2015 | 12 | 950,526.92 | 924,602.57 |
| 2016 | 1 | 940,283.63 | 950,526.92 |
| 2016 | 2 | 870,116.75 | 940,283.63 |
| 2016 | 3 | 921,487.73 | 870,116.75 |

_...22 more rows_

## Q10. Split customers into 4 groups by revenue: how much does each group bring?

| customer_group | customers | revenue |
|---|---|---|
| 1 | 5163 | 19,372,284.22 |
| 2 | 5163 | 9,969,023.43 |
| 3 | 5163 | 3,140,476.71 |
| 4 | 5163 | 572,618.02 |
