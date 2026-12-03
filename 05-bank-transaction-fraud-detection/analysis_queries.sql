/* =====================================================================
   PROJECT 5: Bank Transaction Fraud Detection
   Dataset : Bank Transaction Dataset for Fraud Detection (Kaggle)
             2,512 transactions, 495 accounts, 2023
   Table   : bank_transactions  (run setup.sql first)
   Dialect : MySQL 8.0+  |  10 queries, basic -> window functions
   ===================================================================== */

-- Q1. Transaction KPI snapshot, including how often customers needed more than one login attempt
-- Concepts: aggregates, COUNT(DISTINCT), conditional count
SELECT
    COUNT(*)                                                                AS total_transactions,
    COUNT(DISTINCT account_id)                                              AS accounts,
    ROUND(SUM(transaction_amount), 2)                                       AS total_amount,
    ROUND(AVG(transaction_amount), 2)                                       AS avg_amount,
    MAX(transaction_amount)                                                 AS max_amount,
    ROUND(SUM(CASE WHEN login_attempts > 1 THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS multi_login_pct
FROM bank_transactions;


-- Q2. Red-flag list: the 10 largest transactions made after 3+ login attempts
-- Concepts: WHERE, ORDER BY, LIMIT
SELECT
    transaction_id,
    account_id,
    transaction_amount,
    transaction_date,
    channel,
    txn_location,
    login_attempts,
    account_balance
FROM bank_transactions
WHERE login_attempts >= 3
ORDER BY transaction_amount DESC
LIMIT 10;


-- Q3. Channel and transaction-type mix
-- Concepts: GROUP BY two columns
SELECT
    channel,
    transaction_type,
    COUNT(*)                                AS transactions,
    ROUND(SUM(transaction_amount), 2)       AS total_amount,
    ROUND(AVG(transaction_amount), 2)       AS avg_amount,
    ROUND(AVG(transaction_duration_sec), 1) AS avg_duration_sec
FROM bank_transactions
GROUP BY channel, transaction_type
ORDER BY channel, transaction_type;


-- Q4. Shared devices: device IDs used by 8 or more different accounts (possible mule / account-takeover activity)
-- Concepts: GROUP BY, HAVING with COUNT(DISTINCT)
SELECT
    device_id,
    COUNT(DISTINCT account_id)         AS accounts_on_device,
    COUNT(*)                           AS transactions,
    ROUND(SUM(transaction_amount), 2)  AS total_amount
FROM bank_transactions
GROUP BY device_id
HAVING COUNT(DISTINCT account_id) >= 8
ORDER BY accounts_on_device DESC, total_amount DESC;


-- Q5. Rule-based risk tiers: combine login behaviour and amount-vs-balance into one label
-- Concepts: CASE WHEN with AND / OR, grouping on the derived label
SELECT
    CASE
        WHEN login_attempts > 1 AND transaction_amount > account_balance * 0.25 THEN '1. High risk'
        WHEN login_attempts > 1 OR  transaction_amount > account_balance * 0.50 THEN '2. Medium risk'
        ELSE '3. Low risk'
    END                                     AS risk_tier,
    COUNT(*)                                AS transactions,
    ROUND(SUM(transaction_amount), 2)       AS total_amount,
    ROUND(AVG(transaction_amount), 2)       AS avg_amount
FROM bank_transactions
GROUP BY risk_tier
ORDER BY risk_tier;


-- Q6. Outlier transactions: more than 3x the bank-wide average amount
-- Concepts: subquery in WHERE
SELECT
    transaction_id,
    account_id,
    transaction_amount,
    channel,
    txn_location,
    customer_occupation,
    login_attempts
FROM bank_transactions
WHERE transaction_amount > 3 * (SELECT AVG(transaction_amount) FROM bank_transactions)
ORDER BY transaction_amount DESC
LIMIT 10;


-- Q7. Personalised anomaly check: transactions 2x+ above the customer's OWN average spend
-- Concepts: CTE with HAVING, INNER JOIN table to CTE
WITH account_profile AS (
    SELECT
        account_id,
        COUNT(*)                      AS txn_count,
        AVG(transaction_amount)       AS avg_amount,
        COUNT(DISTINCT device_id)     AS devices_used,
        COUNT(DISTINCT txn_location)  AS cities_used
    FROM bank_transactions
    GROUP BY account_id
    HAVING COUNT(*) >= 3
)
SELECT
    bank_transactions.transaction_id,
    bank_transactions.account_id,
    bank_transactions.transaction_amount,
    ROUND(account_profile.avg_amount, 2)                                     AS account_avg_amount,
    ROUND(bank_transactions.transaction_amount / account_profile.avg_amount, 2) AS times_above_normal,
    account_profile.devices_used,
    account_profile.cities_used
FROM bank_transactions
INNER JOIN account_profile
    ON bank_transactions.account_id = account_profile.account_id
WHERE bank_transactions.transaction_amount > 2 * account_profile.avg_amount
ORDER BY times_above_normal DESC
LIMIT 10;


-- Q8. Fraud hotspots: top 3 cities per channel by number of multi-login transactions
-- Concepts: DENSE_RANK() with PARTITION BY over an aggregate
WITH city_flags AS (
    SELECT
        channel,
        txn_location,
        COUNT(*)                 AS flagged_transactions,
        SUM(transaction_amount)  AS flagged_amount,
        DENSE_RANK() OVER (PARTITION BY channel
                           ORDER BY COUNT(*) DESC, SUM(transaction_amount) DESC) AS hotspot_rank
    FROM bank_transactions
    WHERE login_attempts > 1
    GROUP BY channel, txn_location
)
SELECT channel, txn_location, flagged_transactions, ROUND(flagged_amount, 2) AS flagged_amount, hotspot_rank
FROM city_flags
WHERE hotspot_rank <= 3
ORDER BY channel, hotspot_rank;


-- Q9. Card-testing pattern: a transaction 5x+ bigger than the account's previous one, made from a different city
-- Concepts: LAG() with PARTITION BY account
WITH txn_sequence AS (
    SELECT
        account_id,
        transaction_id,
        transaction_date,
        transaction_amount,
        txn_location,
        LAG(transaction_amount) OVER (PARTITION BY account_id ORDER BY transaction_date) AS prev_amount,
        LAG(txn_location)       OVER (PARTITION BY account_id ORDER BY transaction_date) AS prev_location
    FROM bank_transactions
)
SELECT
    account_id,
    transaction_id,
    transaction_date,
    prev_location,
    txn_location,
    prev_amount,
    transaction_amount,
    ROUND(transaction_amount / prev_amount, 1) AS amount_spike_x
FROM txn_sequence
WHERE prev_amount IS NOT NULL
  AND transaction_amount >= 5 * prev_amount
  AND txn_location <> prev_location
ORDER BY amount_spike_x DESC
LIMIT 10;


-- Q10. Monthly volume trend with a 3-month moving average and month-over-month change
-- Concepts: moving average with ROWS BETWEEN 2 PRECEDING AND CURRENT ROW, LAG()
WITH monthly AS (
    SELECT
        YEAR(transaction_date)   AS txn_year,
        MONTH(transaction_date)  AS txn_month,
        COUNT(*)                 AS transactions,
        SUM(transaction_amount)  AS total_amount
    FROM bank_transactions
    GROUP BY YEAR(transaction_date), MONTH(transaction_date)
)
SELECT
    txn_year,
    txn_month,
    transactions,
    ROUND(total_amount, 2)                                                       AS total_amount,
    ROUND(AVG(total_amount) OVER (ORDER BY txn_year, txn_month
                                  ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2)  AS moving_avg_3m,
    ROUND((total_amount - LAG(total_amount) OVER (ORDER BY txn_year, txn_month)) * 100
          / LAG(total_amount) OVER (ORDER BY txn_year, txn_month), 2)            AS mom_change_pct
FROM monthly
ORDER BY txn_year, txn_month;
