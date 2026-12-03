# Query results - 05-bank-transaction-fraud-detection

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Transaction KPI snapshot, including how often customers needed more than one login attempt

| total_transactions | accounts | total_amount | avg_amount | max_amount | multi_login_pct |
|---|---|---|---|---|---|
| 2512 | 495 | 747,555.57 | 297.59 | 1,919.11 | 4.86 |

## Q2. Red-flag list: the 10 largest transactions made after 3+ login attempts

| transaction_id | account_id | transaction_amount | transaction_date | channel | txn_location | login_attempts | account_balance |
|---|---|---|---|---|---|---|---|
| TX000899 | AC00083 | 1,531.31 | 2023-10-23 18:00:29 | Online | San Diego | 4 | 859.86 |
| TX001214 | AC00170 | 1,192.20 | 2023-12-21 16:21:27 | Branch | Jacksonville | 5 | 7,816.41 |
| TX000275 | AC00454 | 1,176.28 | 2023-12-20 16:08:02 | ATM | Kansas City | 5 | 323.69 |
| TX000773 | AC00093 | 827.14 | 2023-01-17 17:25:13 | Branch | El Paso | 4 | 9,800.21 |
| TX002125 | AC00039 | 737.46 | 2023-01-03 16:28:03 | Branch | Albuquerque | 4 | 634.16 |
| TX000694 | AC00011 | 733.29 | 2023-03-15 18:42:16 | ATM | Virginia Beach | 5 | 10,427.00 |
| TX000232 | AC00430 | 705.60 | 2023-02-20 18:41:43 | Branch | Phoenix | 3 | 14,804.70 |
| TX000808 | AC00316 | 668.67 | 2023-11-07 17:38:05 | Online | Detroit | 4 | 13,446.81 |
| TX002160 | AC00216 | 624.00 | 2023-02-16 17:34:34 | Branch | Houston | 5 | 4,976.18 |
| TX000455 | AC00264 | 611.11 | 2023-10-18 18:32:31 | ATM | Detroit | 4 | 919.84 |

## Q3. Channel and transaction-type mix

| channel | transaction_type | transactions | total_amount | avg_amount | avg_duration_sec |
|---|---|---|---|---|---|
| ATM | Credit | 73 | 23,019.98 | 315.34 | 123.20 |
| ATM | Debit | 760 | 233,311.45 | 306.99 | 122.00 |
| Branch | Credit | 251 | 79,505.12 | 316.75 | 116.30 |
| Branch | Debit | 617 | 170,677.88 | 276.63 | 116.80 |
| Online | Credit | 244 | 71,567.47 | 293.31 | 121.40 |
| Online | Debit | 567 | 169,473.67 | 298.90 | 119.80 |

## Q4. Shared devices: device IDs used by 8 or more different accounts (possible mule / account-takeover activity)

| device_id | accounts_on_device | transactions | total_amount |
|---|---|---|---|
| D000548 | 9 | 9 | 4,037.31 |
| D000697 | 9 | 9 | 3,183.21 |
| D000203 | 9 | 9 | 3,009.44 |
| D000451 | 9 | 9 | 2,756.03 |
| D000142 | 9 | 9 | 1,978.96 |
| D000663 | 9 | 9 | 1,930.19 |
| D000315 | 9 | 9 | 1,634.75 |
| D000573 | 8 | 8 | 2,827.01 |
| D000037 | 8 | 8 | 2,813.66 |
| D000129 | 8 | 8 | 2,589.01 |
| D000280 | 8 | 8 | 2,394.04 |
| D000670 | 8 | 8 | 2,226.17 |
| D000046 | 8 | 8 | 2,048.82 |
| D000441 | 8 | 8 | 1,909.12 |
| D000560 | 8 | 8 | 1,549.03 |

_...4 more rows_

## Q5. Rule-based risk tiers: combine login behaviour and amount-vs-balance into one label

| risk_tier | transactions | total_amount | avg_amount |
|---|---|---|---|
| 1. High risk | 21 | 9,411.12 | 448.15 |
| 2. Medium risk | 320 | 169,562.53 | 529.88 |
| 3. Low risk | 2171 | 568,581.92 | 261.90 |

## Q6. Outlier transactions: more than 3x the bank-wide average amount

| transaction_id | account_id | transaction_amount | channel | txn_location | customer_occupation | login_attempts |
|---|---|---|---|---|---|---|
| TX000654 | AC00423 | 1,919.11 | ATM | Portland | Doctor | 1 |
| TX001439 | AC00179 | 1,831.02 | Online | Columbus | Doctor | 1 |
| TX000341 | AC00107 | 1,830.00 | Online | San Antonio | Engineer | 1 |
| TX001635 | AC00358 | 1,762.28 | ATM | Memphis | Student | 1 |
| TX002415 | AC00028 | 1,664.33 | Branch | San Antonio | Student | 1 |
| TX001248 | AC00071 | 1,647.74 | ATM | Louisville | Retired | 1 |
| TX001789 | AC00338 | 1,612.37 | ATM | Los Angeles | Retired | 1 |
| TX000756 | AC00460 | 1,607.55 | ATM | Phoenix | Engineer | 1 |
| TX000899 | AC00083 | 1,531.31 | Online | San Diego | Student | 4 |
| TX001985 | AC00303 | 1,512.99 | Online | Philadelphia | Student | 1 |

## Q7. Personalised anomaly check: transactions 2x+ above the customer's OWN average spend

| transaction_id | account_id | transaction_amount | account_avg_amount | times_above_normal | devices_used | cities_used |
|---|---|---|---|---|---|---|
| TX001214 | AC00170 | 1,192.20 | 247.33 | 4.82 | 7 | 6 |
| TX000856 | AC00217 | 1,074.95 | 232.60 | 4.62 | 6 | 6 |
| TX000476 | AC00464 | 1,431.30 | 337.77 | 4.24 | 8 | 7 |
| TX002150 | AC00110 | 1,250.94 | 313.47 | 3.99 | 8 | 8 |
| TX002060 | AC00267 | 796.30 | 200.31 | 3.98 | 9 | 10 |
| TX000436 | AC00452 | 778.49 | 195.96 | 3.97 | 7 | 5 |
| TX000720 | AC00465 | 737.34 | 187.83 | 3.93 | 8 | 8 |
| TX001635 | AC00358 | 1,762.28 | 450.05 | 3.92 | 8 | 7 |
| TX001789 | AC00338 | 1,612.37 | 415.05 | 3.88 | 7 | 6 |
| TX002080 | AC00054 | 738.94 | 194.64 | 3.80 | 9 | 8 |

## Q8. Fraud hotspots: top 3 cities per channel by number of multi-login transactions

| channel | txn_location | flagged_transactions | flagged_amount | hotspot_rank |
|---|---|---|---|---|
| ATM | Fort Worth | 5 | 1,215.15 | 1 |
| ATM | Kansas City | 4 | 2,823.13 | 2 |
| ATM | Miami | 3 | 366.06 | 3 |
| Branch | Dallas | 4 | 840.92 | 1 |
| Branch | Jacksonville | 3 | 1,799.88 | 2 |
| Branch | Houston | 3 | 1,131.89 | 3 |
| Online | San Diego | 4 | 2,079.54 | 1 |
| Online | Colorado Springs | 3 | 578.69 | 2 |
| Online | Fort Worth | 2 | 649.81 | 3 |

## Q9. Card-testing pattern: a transaction 5x+ bigger than the account's previous one, made from a different city

| account_id | transaction_id | transaction_date | prev_location | txn_location | prev_amount | transaction_amount | amount_spike_x |
|---|---|---|---|---|---|---|---|
| AC00097 | TX001216 | 2023-12-19 16:57:40 | Oklahoma City | Colorado Springs | 0.26 | 185.07 | 711.80 |
| AC00236 | TX001133 | 2023-08-07 16:15:16 | Boston | Virginia Beach | 0.32 | 185.71 | 580.30 |
| AC00324 | TX002184 | 2023-09-13 16:14:04 | Kansas City | Baltimore | 0.45 | 255.32 | 567.40 |
| AC00022 | TX000584 | 2023-06-02 16:27:08 | San Francisco | Philadelphia | 1.82 | 514.33 | 282.60 |
| AC00329 | TX001012 | 2023-05-18 16:03:58 | Colorado Springs | Jacksonville | 0.86 | 215.80 | 250.90 |
| AC00176 | TX000987 | 2023-12-25 18:29:05 | Atlanta | Mesa | 1.21 | 213.28 | 176.30 |
| AC00312 | TX001354 | 2023-06-15 16:48:29 | Albuquerque | Oklahoma City | 10.07 | 1,510.71 | 150.00 |
| AC00084 | TX002181 | 2023-10-23 18:41:35 | Fort Worth | Philadelphia | 3.44 | 498.59 | 144.90 |
| AC00010 | TX001760 | 2023-05-22 17:40:46 | Milwaukee | San Diego | 7.56 | 1,086.60 | 143.70 |
| AC00494 | TX002305 | 2023-03-15 17:10:12 | Philadelphia | Houston | 8.45 | 1,142.76 | 135.20 |

## Q10. Monthly volume trend with a 3-month moving average and month-over-month change

| txn_year | txn_month | transactions | total_amount | moving_avg_3m | mom_change_pct |
|---|---|---|---|---|---|
| 2023 | 1 | 207 | 63,899.04 | 63,899.04 | NULL |
| 2023 | 2 | 218 | 57,516.10 | 60,707.57 | -9.99 |
| 2023 | 3 | 197 | 61,036.12 | 60,817.09 | 6.12 |
| 2023 | 4 | 161 | 41,003.84 | 53,185.35 | -32.82 |
| 2023 | 5 | 220 | 62,868.01 | 54,969.32 | 53.32 |
| 2023 | 6 | 212 | 61,559.58 | 55,143.81 | -2.08 |
| 2023 | 7 | 195 | 58,861.39 | 61,096.33 | -4.38 |
| 2023 | 8 | 224 | 71,437.76 | 63,952.91 | 21.37 |
| 2023 | 9 | 214 | 72,832.25 | 67,710.47 | 1.95 |
| 2023 | 10 | 226 | 64,705.62 | 69,658.54 | -11.16 |
| 2023 | 11 | 221 | 66,051.13 | 67,863.00 | 2.08 |
| 2023 | 12 | 204 | 63,719.43 | 64,825.39 | -3.53 |
| 2024 | 1 | 13 | 2,065.30 | 43,945.29 | -96.76 |
