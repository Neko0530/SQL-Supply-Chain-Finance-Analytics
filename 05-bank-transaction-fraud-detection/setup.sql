/* =====================================================================
   PROJECT 5 - SETUP: Bank Transaction Fraud Detection
   Source  : Bank Transaction Dataset for Fraud Detection (Kaggle)
             File: bank_transactions_data_2.csv  (2,512 transactions, 16 columns)
   Target  : MySQL 8.0+   (SET GLOBAL local_infile = 1 before loading)
   ===================================================================== */

CREATE DATABASE IF NOT EXISTS finance_db;
USE finance_db;

DROP TABLE IF EXISTS bank_transactions;

CREATE TABLE bank_transactions (
    transaction_id             VARCHAR(10) PRIMARY KEY,
    account_id                 VARCHAR(10),
    transaction_amount         DECIMAL(12,2),
    transaction_date           DATETIME,
    transaction_type           VARCHAR(10),    -- Debit / Credit
    txn_location               VARCHAR(50),    -- city
    device_id                  VARCHAR(10),
    ip_address                 VARCHAR(20),
    merchant_id                VARCHAR(10),
    channel                    VARCHAR(10),    -- ATM / Online / Branch
    customer_age               INT,
    customer_occupation        VARCHAR(20),
    transaction_duration_sec   INT,
    login_attempts             INT,
    account_balance            DECIMAL(12,2),
    previous_transaction_date  DATETIME
);

-- CSV columns are in the same order as the table, dates are already 'YYYY-MM-DD HH:MM:SS'.
LOAD DATA LOCAL INFILE 'C:/data/bank_transactions_data_2.csv'   -- change to your path
INTO TABLE bank_transactions
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

-- Quick check: should return 2512
SELECT COUNT(*) AS rows_loaded FROM bank_transactions;
