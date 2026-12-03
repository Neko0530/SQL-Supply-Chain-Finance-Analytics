# Project 5: Bank Transaction Fraud Detection

**Domain:** Banking / fraud & financial crime | **Tool:** MySQL 8 | **Level:** Basic to window functions

## Business problem
A retail bank's fraud team reviews transactions by hand. They need **SQL rules that surface suspicious activity automatically**:
repeated login failures, shared devices, spending far above a customer's normal pattern, and the classic
"small test transaction, then a big one" card-testing pattern.

## Dataset
- **Source:** [Bank Transaction Dataset for Fraud Detection (Kaggle)](https://www.kaggle.com/datasets/valakhorasani/bank-transaction-dataset-for-fraud-detection)
- **File:** `bank_transactions_data_2.csv`, 2,512 transactions x 16 columns, 495 accounts, 2023
- **Table built:** `bank_transactions`
- Note: the dataset is synthetic and has no fraud label, so these queries are **detection rules** that build a review queue, not a measured fraud rate.

## How to run
1. Download the CSV from Kaggle.
2. Run `setup.sql` (update the file path in `LOAD DATA`).
3. Run `analysis_queries.sql`. Expected output is in [`results.md`](results.md).

## Queries (10)
| # | Business question | SQL concepts |
|---|---|---|
| Q1 | Overall KPIs incl. multi-login count | Aggregates, CASE |
| Q2 | Largest transactions after 3+ logins | WHERE, ORDER BY, LIMIT |
| Q3 | Transactions by channel | GROUP BY |
| Q4 | Devices used by 8+ accounts | HAVING COUNT(DISTINCT) |
| Q5 | Simple risk tiers | CASE WHEN |
| Q6 | Transactions over 3x the average | Subquery |
| Q7 | Transactions over 2x the customer's own average | CTE + INNER JOIN |
| Q8 | Top 3 cities per channel (multi-login) | ROW_NUMBER() OVER (PARTITION BY) |
| Q9 | 100x jump vs previous transaction | LAG() |
| Q10 | Monthly amount with 3-month moving average | AVG() OVER (ROWS ...) |

## Key findings
- **2,512 transactions worth $747.6K across 495 accounts.** Average transaction $297.59. **122 transactions (4.9%) needed more than one login attempt.**
- **Strongest single red flag:** TX000899, a $1,531 online payment after 4 login attempts that is **larger than the account balance** ($859.86).
- **19 devices are shared by 8 or more different accounts**, a typical sign of mule networks or account takeover.
- The rule-based score puts **21 transactions in the high-risk tier** (multiple logins + amount over 25% of balance) and 320 in medium risk, so analysts can review 341 items instead of 2,512 (an 86% smaller queue).
- **Card-testing pattern found:** 16 transactions are 100x+ bigger than the account's previous one, e.g. AC00236 spent $0.32 and then $185.71.
- Fort Worth leads ATM multi-login activity, Dallas leads Branch and San Diego leads Online.

## Recommendations
1. Auto-hold any transaction that exceeds the account balance after more than one failed login.
2. Block or step-up authentication for devices linked to 8+ accounts.
3. Deploy the LAG-based card-testing rule (tiny transaction, then a 100x jump) as a real-time alert.
4. Use the High / Medium tiers from Q5 as the daily manual review queue.
