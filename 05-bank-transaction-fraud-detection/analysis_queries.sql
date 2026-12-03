-- PROJECT 5: Bank Transaction Fraud Detection
-- Table: bank_transactions (run setup.sql first) | MySQL 8.0+


-- Q1. Overall KPIs, including transactions that needed more than one login attempt
SELECT COUNT(*) AS total_transactions,
       COUNT(DISTINCT account_id) AS accounts,
       ROUND(SUM(transaction_amount), 2) AS total_amount,
       ROUND(AVG(transaction_amount), 2) AS avg_amount,
       SUM(CASE WHEN login_attempts > 1 THEN 1 ELSE 0 END) AS multi_login_transactions
FROM bank_transactions;


-- Q2. The 10 largest transactions made after 3+ login attempts
SELECT transaction_id, account_id, transaction_amount, account_balance, login_attempts, channel
FROM bank_transactions
WHERE login_attempts >= 3
ORDER BY transaction_amount DESC
LIMIT 10;


-- Q3. Transactions and amount by channel
SELECT channel,
       COUNT(*) AS transactions,
       ROUND(SUM(transaction_amount), 2) AS total_amount,
       ROUND(AVG(transaction_amount), 2) AS avg_amount
FROM bank_transactions
GROUP BY channel
ORDER BY total_amount DESC;


-- Q4. Devices used by 8 or more different accounts
SELECT device_id,
       COUNT(DISTINCT account_id) AS accounts_on_device
FROM bank_transactions
GROUP BY device_id
HAVING COUNT(DISTINCT account_id) >= 8
ORDER BY accounts_on_device DESC, device_id;


-- Q5. Simple risk tiers based on login attempts and amount vs balance
SELECT CASE
           WHEN login_attempts > 1 AND transaction_amount > account_balance * 0.25 THEN '1. High risk'
           WHEN login_attempts > 1 OR transaction_amount > account_balance * 0.50 THEN '2. Medium risk'
           ELSE '3. Low risk'
       END AS risk_tier,
       COUNT(*) AS transactions,
       ROUND(SUM(transaction_amount), 2) AS total_amount
FROM bank_transactions
GROUP BY risk_tier
ORDER BY risk_tier;


-- Q6. Transactions more than 3x the average amount
SELECT transaction_id, account_id, transaction_amount, channel, login_attempts
FROM bank_transactions
WHERE transaction_amount > 3 * (SELECT AVG(transaction_amount) FROM bank_transactions)
ORDER BY transaction_amount DESC
LIMIT 10;


-- Q7. Transactions more than 2x the customer's own average spend
WITH account_avg AS (
    SELECT account_id, AVG(transaction_amount) AS avg_amount
    FROM bank_transactions
    GROUP BY account_id
)
SELECT bank_transactions.transaction_id,
       bank_transactions.account_id,
       bank_transactions.transaction_amount,
       ROUND(account_avg.avg_amount, 2) AS account_avg_amount
FROM bank_transactions
INNER JOIN account_avg
    ON bank_transactions.account_id = account_avg.account_id
WHERE bank_transactions.transaction_amount > account_avg.avg_amount * 2
ORDER BY bank_transactions.transaction_amount DESC
LIMIT 10;


-- Q8. Top 3 cities per channel by number of multi-login transactions
WITH city_flags AS (
    SELECT channel, txn_location, COUNT(*) AS flagged_transactions
    FROM bank_transactions
    WHERE login_attempts > 1
    GROUP BY channel, txn_location
),
ranked_cities AS (
    SELECT channel, txn_location, flagged_transactions,
           ROW_NUMBER() OVER (PARTITION BY channel ORDER BY flagged_transactions DESC, txn_location) AS city_rank
    FROM city_flags
)
SELECT channel, txn_location, flagged_transactions, city_rank
FROM ranked_cities
WHERE city_rank <= 3
ORDER BY channel, city_rank;


-- Q9. Card-testing check: a transaction at least 100x bigger than the account's previous one
WITH txn_history AS (
    SELECT account_id, transaction_id, transaction_date, transaction_amount,
           LAG(transaction_amount) OVER (PARTITION BY account_id ORDER BY transaction_date) AS previous_amount
    FROM bank_transactions
)
SELECT account_id, transaction_id, transaction_date, previous_amount, transaction_amount
FROM txn_history
WHERE transaction_amount >= previous_amount * 100
ORDER BY transaction_amount DESC;


-- Q10. Monthly transaction amount with a 3-month moving average
WITH monthly AS (
    SELECT YEAR(transaction_date) AS txn_year,
           MONTH(transaction_date) AS txn_month,
           SUM(transaction_amount) AS total_amount
    FROM bank_transactions
    GROUP BY YEAR(transaction_date), MONTH(transaction_date)
)
SELECT txn_year, txn_month,
       ROUND(total_amount, 2) AS total_amount,
       ROUND(AVG(total_amount) OVER (ORDER BY txn_year, txn_month
                                     ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg_3_months
FROM monthly
ORDER BY txn_year, txn_month;
