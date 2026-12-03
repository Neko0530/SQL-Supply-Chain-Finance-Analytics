# Query results - 05-bank-transaction-fraud-detection

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Overall KPIs, including transactions that needed more than one login attempt

| total_transactions | accounts | total_amount | avg_amount | multi_login_transactions |
|---|---|---|---|---|
| 2512 | 495 | 747,555.57 | 297.59 | 122 |

## Q2. The 10 largest transactions made after 3+ login attempts

| transaction_id | account_id | transaction_amount | account_balance | login_attempts | channel |
|---|---|---|---|---|---|
| TX000899 | AC00083 | 1,531.31 | 859.86 | 4 | Online |
| TX001214 | AC00170 | 1,192.20 | 7,816.41 | 5 | Branch |
| TX000275 | AC00454 | 1,176.28 | 323.69 | 5 | ATM |
| TX000773 | AC00093 | 827.14 | 9,800.21 | 4 | Branch |
| TX002125 | AC00039 | 737.46 | 634.16 | 4 | Branch |
| TX000694 | AC00011 | 733.29 | 10,427.00 | 5 | ATM |
| TX000232 | AC00430 | 705.60 | 14,804.70 | 3 | Branch |
| TX000808 | AC00316 | 668.67 | 13,446.81 | 4 | Online |
| TX002160 | AC00216 | 624.00 | 4,976.18 | 5 | Branch |
| TX000455 | AC00264 | 611.11 | 919.84 | 4 | ATM |

## Q3. Transactions and amount by channel

| channel | transactions | total_amount | avg_amount |
|---|---|---|---|
| ATM | 833 | 256,331.43 | 307.72 |
| Branch | 868 | 250,183.00 | 288.23 |
| Online | 811 | 241,041.14 | 297.21 |

## Q4. Devices used by 8 or more different accounts

| device_id | accounts_on_device |
|---|---|
| D000142 | 9 |
| D000203 | 9 |
| D000315 | 9 |
| D000451 | 9 |
| D000548 | 9 |
| D000663 | 9 |
| D000697 | 9 |
| D000037 | 8 |
| D000046 | 8 |
| D000129 | 8 |
| D000214 | 8 |
| D000280 | 8 |
| D000441 | 8 |
| D000531 | 8 |
| D000560 | 8 |

_...4 more rows_

## Q5. Simple risk tiers based on login attempts and amount vs balance

| risk_tier | transactions | total_amount |
|---|---|---|
| 1. High risk | 21 | 9,411.12 |
| 2. Medium risk | 320 | 169,562.53 |
| 3. Low risk | 2171 | 568,581.92 |

## Q6. Transactions more than 3x the average amount

| transaction_id | account_id | transaction_amount | channel | login_attempts |
|---|---|---|---|---|
| TX000654 | AC00423 | 1,919.11 | ATM | 1 |
| TX001439 | AC00179 | 1,831.02 | Online | 1 |
| TX000341 | AC00107 | 1,830.00 | Online | 1 |
| TX001635 | AC00358 | 1,762.28 | ATM | 1 |
| TX002415 | AC00028 | 1,664.33 | Branch | 1 |
| TX001248 | AC00071 | 1,647.74 | ATM | 1 |
| TX001789 | AC00338 | 1,612.37 | ATM | 1 |
| TX000756 | AC00460 | 1,607.55 | ATM | 1 |
| TX000899 | AC00083 | 1,531.31 | Online | 4 |
| TX001985 | AC00303 | 1,512.99 | Online | 1 |

## Q7. Transactions more than 2x the customer's own average spend

| transaction_id | account_id | transaction_amount | account_avg_amount |
|---|---|---|---|
| TX000654 | AC00423 | 1,919.11 | 506.36 |
| TX001439 | AC00179 | 1,831.02 | 636.62 |
| TX000341 | AC00107 | 1,830.00 | 596.06 |
| TX001635 | AC00358 | 1,762.28 | 450.05 |
| TX002415 | AC00028 | 1,664.33 | 723.39 |
| TX001248 | AC00071 | 1,647.74 | 506.26 |
| TX001789 | AC00338 | 1,612.37 | 415.05 |
| TX000756 | AC00460 | 1,607.55 | 464.20 |
| TX000899 | AC00083 | 1,531.31 | 458.90 |
| TX001985 | AC00303 | 1,512.99 | 498.24 |

## Q8. Top 3 cities per channel by number of multi-login transactions

| channel | txn_location | flagged_transactions | city_rank |
|---|---|---|---|
| ATM | Fort Worth | 5 | 1 |
| ATM | Kansas City | 4 | 2 |
| ATM | Miami | 3 | 3 |
| Branch | Dallas | 4 | 1 |
| Branch | Houston | 3 | 2 |
| Branch | Jacksonville | 3 | 3 |
| Online | San Diego | 4 | 1 |
| Online | Colorado Springs | 3 | 2 |
| Online | Charlotte | 2 | 3 |

## Q9. Card-testing check: a transaction at least 100x bigger than the account's previous one

| account_id | transaction_id | transaction_date | previous_amount | transaction_amount |
|---|---|---|---|---|
| AC00312 | TX001354 | 2023-06-15 16:48:29 | 10.07 | 1,510.71 |
| AC00363 | TX000177 | 2023-02-10 18:07:07 | 11.46 | 1,362.55 |
| AC00494 | TX002305 | 2023-03-15 17:10:12 | 8.45 | 1,142.76 |
| AC00010 | TX001760 | 2023-05-22 17:40:46 | 7.56 | 1,086.60 |
| AC00458 | TX001653 | 2023-12-08 16:06:14 | 5.71 | 633.87 |
| AC00434 | TX000417 | 2023-11-21 17:05:17 | 5.77 | 617.36 |
| AC00022 | TX000584 | 2023-06-02 16:27:08 | 1.82 | 514.33 |
| AC00084 | TX002181 | 2023-10-23 18:41:35 | 3.44 | 498.59 |
| AC00456 | TX001909 | 2023-06-19 16:59:35 | 3.85 | 494.66 |
| AC00196 | TX000428 | 2023-08-24 18:54:06 | 3.80 | 438.04 |
| AC00166 | TX001394 | 2023-09-18 16:18:19 | 0.99 | 401.37 |
| AC00324 | TX002184 | 2023-09-13 16:14:04 | 0.45 | 255.32 |
| AC00329 | TX001012 | 2023-05-18 16:03:58 | 0.86 | 215.80 |
| AC00176 | TX000987 | 2023-12-25 18:29:05 | 1.21 | 213.28 |
| AC00236 | TX001133 | 2023-08-07 16:15:16 | 0.32 | 185.71 |

_...1 more rows_

## Q10. Monthly transaction amount with a 3-month moving average

| txn_year | txn_month | total_amount | moving_avg_3_months |
|---|---|---|---|
| 2023 | 1 | 63,899.04 | 63,899.04 |
| 2023 | 2 | 57,516.10 | 60,707.57 |
| 2023 | 3 | 61,036.12 | 60,817.09 |
| 2023 | 4 | 41,003.84 | 53,185.35 |
| 2023 | 5 | 62,868.01 | 54,969.32 |
| 2023 | 6 | 61,559.58 | 55,143.81 |
| 2023 | 7 | 58,861.39 | 61,096.33 |
| 2023 | 8 | 71,437.76 | 63,952.91 |
| 2023 | 9 | 72,832.25 | 67,710.47 |
| 2023 | 10 | 64,705.62 | 69,658.54 |
| 2023 | 11 | 66,051.13 | 67,863.00 |
| 2023 | 12 | 63,719.43 | 64,825.39 |
| 2024 | 1 | 2,065.30 | 43,945.29 |
