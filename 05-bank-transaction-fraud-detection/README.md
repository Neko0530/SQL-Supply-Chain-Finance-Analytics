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
| Q1 | Transaction KPIs and multi-login rate | Aggregates, conditional count |
| Q2 | Largest transactions after 3+ login attempts | WHERE, ORDER BY, LIMIT |
| Q3 | Channel and transaction-type mix | GROUP BY 2 columns |
| Q4 | Devices used by 8+ different accounts | HAVING COUNT(DISTINCT) |
| Q5 | Rule-based risk tiers | CASE with AND / OR |
| Q6 | Transactions over 3x the bank-wide average | Subquery in WHERE |
| Q7 | Transactions 2x+ above the customer's own average | CTE + INNER JOIN |
| Q8 | Top 3 fraud-hotspot cities per channel | DENSE_RANK() OVER (PARTITION BY) |
| Q9 | Card-testing: tiny transaction then 5x+ jump from a new city | LAG() OVER (PARTITION BY account) |
| Q10 | Monthly volume, 3-month moving average, MoM change | Moving AVG() OVER (ROWS ...), LAG() |

## Key findings
- **2,512 transactions worth $747.6K across 495 accounts.** Average transaction $297.59. **4.9% needed more than one login attempt.**
- **Strongest single red flag:** TX000899, a $1,531 online payment after 4 login attempts that is **larger than the account balance** ($859.86).
- **19 devices are shared by 8 or more different accounts**, a typical sign of mule networks or account takeover.
- The rule-based score puts **21 transactions in the high-risk tier** (multiple logins + amount over 25% of balance) and 320 in medium risk, so analysts can review 341 items instead of 2,512 (an 86% smaller queue).
- **Card-testing pattern found:** account AC00097 made a $0.26 transaction and then a $185.07 one in a different city (712x jump). The top 10 jumps are all 135x or more.
- TX001214 ($1,192) is **4.8x that customer's normal spend** and came after 5 login attempts: flagged by two independent rules.
- Fort Worth appears as a hotspot for both ATM and Online multi-login activity.

## Recommendations
1. Auto-hold any transaction that exceeds the account balance after more than one failed login.
2. Block or step-up authentication for devices linked to 8+ accounts.
3. Deploy the LAG-based card-testing rule (micro transaction, then a 5x+ jump from a new city) as a real-time alert.
4. Use the High / Medium tiers from Q5 as the daily manual review queue.
