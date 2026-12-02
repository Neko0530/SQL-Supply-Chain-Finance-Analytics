# Query results - 01-supply-chain-delivery-performance

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Executive KPI snapshot: how big is the business and how often do we deliver late?

| total_orders | total_order_lines | total_revenue | total_profit | profit_margin_pct | late_delivery_rate_pct |
|---|---|---|---|---|---|
| 65,752 | 180,519 | 33,054,402.38 | 3,966,902.97 | 12.00 | 54.83 |

## Q2. Which shipping mode breaks its delivery promise most often?

| shipping_mode | order_lines | avg_promised_days | avg_actual_days | late_rate_pct |
|---|---|---|---|---|
| First Class | 26,513 | 1.00 | 2.00 | 100.00 |
| Second Class | 33,806 | 2.00 | 3.99 | 79.83 |
| Same Day | 9293 | 0.00 | 0.48 | 47.93 |
| Standard Class | 103,153 | 4.00 | 3.99 | 39.77 |

## Q3. Priority regions: high-volume regions (5,000+ lines) where the late rate is above 55%

| market | order_region | order_lines | revenue | late_rate_pct |
|---|---|---|---|---|
| Pacific Asia | South Asia | 7731 | 1,397,364.57 | 56.27 |
| Europe | Western Europe | 27,109 | 5,296,002.89 | 55.85 |
| USCA | East of USA | 6915 | 1,231,955.13 | 55.66 |
| Pacific Asia | Southeast Asia | 9539 | 1,738,553.44 | 55.53 |
| Pacific Asia | West Asia | 6009 | 1,056,080.99 | 55.28 |
| USCA | US Center  | 5887 | 1,034,129.43 | 55.24 |

## Q4. Where are we losing money? Top 10 categories by total loss on loss-making order lines

| category_name | loss_making_lines | total_loss | avg_discount_pct |
|---|---|---|---|
| Fishing | 3209 | -728,570.95 | 10.33 |
| Cleats | 4590 | -452,594.21 | 10.26 |
| Camping & Hiking | 2590 | -443,082.23 | 10.16 |
| Cardio Equipment | 2332 | -402,647.26 | 10.05 |
| Water Sports | 2924 | -334,569.63 | 10.10 |
| Women's Apparel | 3923 | -323,772.87 | 10.34 |
| Men's Footwear | 4169 | -309,269.70 | 10.14 |
| Indoor/Outdoor Games | 3617 | -298,637.48 | 10.16 |
| Shop By Sport | 2154 | -144,310.56 | 10.23 |
| Computers | 73 | -74,967.13 | 9.85 |

## Q5. How late are the late deliveries? Bucket every shipped line by delay vs promised days

| delay_bucket | order_lines | share_pct | avg_profit_per_line |
|---|---|---|---|
| 1. Early | 41,592 | 24.07 | 22.49 |
| 2. On time | 32,196 | 18.64 | 22.71 |
| 3. 1 day late | 57,957 | 33.55 | 22.07 |
| 4. 2 days late | 27,551 | 15.95 | 21.13 |
| 5. 3+ days late | 13,469 | 7.80 | 20.70 |

## Q6. Which high-volume products are delivered late more often than the company average?

| product_name | order_lines | late_rate_pct |
|---|---|---|
| Under Armour Girls' Toddler Spine Surge Runni | 10,617 | 55.24 |
| Perfect Fitness Perfect Rip Deck | 24,515 | 54.96 |
| Field & Stream Sportsman 16 Gun Fire Safe | 17,325 | 54.93 |

## Q7. Fraud exposure: what share of each market's revenue sits in suspected-fraud orders?

| market | fraud_orders | fraud_amount | total_revenue | fraud_share_pct |
|---|---|---|---|---|
| USCA | 209 | 106,599.76 | 4,553,499.92 | 2.34 |
| Europe | 426 | 227,700.36 | 9,769,198.32 | 2.33 |
| LATAM | 398 | 211,813.82 | 9,235,762.09 | 2.29 |
| Pacific Asia | 369 | 153,928.09 | 7,434,262.65 | 2.07 |
| Africa | 86 | 41,450.28 | 2,061,679.39 | 2.01 |

## Q8. Top 3 revenue-generating categories inside every market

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

## Q9. Monthly revenue trend: month-over-month growth and year-to-date running total

| order_year | order_month | revenue | prev_month_revenue | mom_growth_pct | ytd_revenue |
|---|---|---|---|---|---|
| 2015 | 1 | 945,382.16 | NULL | NULL | 945,382.16 |
| 2015 | 2 | 833,012.43 | 945,382.16 | -11.89 | 1,778,394.59 |
| 2015 | 3 | 944,050.11 | 833,012.43 | 13.33 | 2,722,444.70 |
| 2015 | 4 | 912,004.40 | 944,050.11 | -3.39 | 3,634,449.10 |
| 2015 | 5 | 943,939.77 | 912,004.40 | 3.50 | 4,578,388.87 |
| 2015 | 6 | 920,242.06 | 943,939.77 | -2.51 | 5,498,630.93 |
| 2015 | 7 | 932,936.79 | 920,242.06 | 1.38 | 6,431,567.72 |
| 2015 | 8 | 925,192.87 | 932,936.79 | -0.83 | 7,356,760.59 |
| 2015 | 9 | 914,522.37 | 925,192.87 | -1.15 | 8,271,282.96 |
| 2015 | 10 | 943,131.10 | 914,522.37 | 3.13 | 9,214,414.06 |
| 2015 | 11 | 924,602.57 | 943,131.10 | -1.96 | 10,139,016.63 |
| 2015 | 12 | 950,526.92 | 924,602.57 | 2.80 | 11,089,543.55 |
| 2016 | 1 | 940,283.63 | 950,526.92 | -1.08 | 940,283.63 |
| 2016 | 2 | 870,116.75 | 940,283.63 | -7.46 | 1,810,400.38 |
| 2016 | 3 | 921,487.73 | 870,116.75 | 5.90 | 2,731,888.11 |

_...22 more rows_

## Q10. Customer value tiers: how much revenue comes from the top 25% of customers?

| value_quartile | customers | revenue | avg_revenue_per_customer | revenue_share_pct |
|---|---|---|---|---|
| 1 | 5163 | 19,372,284.22 | 3,752.14 | 58.61 |
| 2 | 5163 | 9,969,023.43 | 1,930.86 | 30.16 |
| 3 | 5163 | 3,140,476.71 | 608.27 | 9.50 |
| 4 | 5163 | 572,618.02 | 110.91 | 1.73 |
