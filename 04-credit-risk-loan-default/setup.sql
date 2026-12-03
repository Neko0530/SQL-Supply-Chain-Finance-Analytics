/* =====================================================================
   PROJECT 4 - SETUP: Credit Risk & Loan Default Analysis
   Source  : Credit Risk Dataset (Kaggle)
             File: credit_risk_dataset.csv  (32,581 loan applications, 12 columns)
   Target  : MySQL 8.0+   (SET GLOBAL local_infile = 1 before loading)
   ===================================================================== */

CREATE DATABASE IF NOT EXISTS finance_db;
USE finance_db;

DROP TABLE IF EXISTS loan_applications;

CREATE TABLE loan_applications (
    loan_id               INT AUTO_INCREMENT PRIMARY KEY,
    person_age            INT,
    person_income         INT,
    home_ownership        VARCHAR(20),     -- RENT, MORTGAGE, OWN, OTHER
    emp_length_years      DECIMAL(5,1),
    loan_intent           VARCHAR(30),     -- EDUCATION, MEDICAL, VENTURE, ...
    loan_grade            CHAR(1),         -- A (safest) to G (riskiest)
    loan_amount           INT,
    interest_rate         DECIMAL(5,2),
    loan_status           TINYINT,         -- 1 = defaulted, 0 = repaid / current
    loan_percent_income   DECIMAL(4,2),    -- loan amount / annual income
    prior_default_flag    CHAR(1),         -- Y / N  (default on credit bureau file)
    credit_history_years  INT
);

-- Blank values in emp_length and interest rate are stored as NULL (not 0).
LOAD DATA LOCAL INFILE 'C:/data/credit_risk_dataset.csv'   -- change to your path
INTO TABLE loan_applications
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(person_age, person_income, home_ownership, @emp_length, loan_intent, loan_grade,
 loan_amount, @interest_rate, loan_status, loan_percent_income, prior_default_flag,
 credit_history_years)
SET emp_length_years = NULLIF(@emp_length, ''),
    interest_rate    = NULLIF(@interest_rate, '');

-- Quick check: should return 32581
SELECT COUNT(*) AS rows_loaded FROM loan_applications;
