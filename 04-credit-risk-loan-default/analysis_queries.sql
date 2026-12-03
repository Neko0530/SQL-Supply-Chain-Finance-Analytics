-- PROJECT 4: Credit Risk & Loan Default Analysis
-- Table: loan_applications (run setup.sql first) | MySQL 8.0+


-- Q1. Overall KPIs: loans, amount lent, average rate and default %
SELECT COUNT(*) AS total_loans,
       SUM(loan_amount) AS total_loan_amount,
       ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
       ROUND(AVG(loan_status) * 100, 2) AS default_pct
FROM loan_applications;


-- Q2. Data quality check: impossible ages or employment lengths
SELECT loan_id, person_age, emp_length_years, person_income
FROM loan_applications
WHERE person_age > 100
   OR emp_length_years > 60;


-- Q3. Default % and average interest rate by loan grade
SELECT loan_grade,
       COUNT(*) AS loans,
       ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
       ROUND(AVG(loan_status) * 100, 2) AS default_pct
FROM loan_applications
GROUP BY loan_grade
ORDER BY loan_grade;


-- Q4. Loan purposes with a default rate above 20%
SELECT loan_intent,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_pct
FROM loan_applications
GROUP BY loan_intent
HAVING AVG(loan_status) > 0.20
ORDER BY default_pct DESC;


-- Q5. Default % by income band
SELECT CASE
           WHEN person_income < 30000 THEN '1. Under 30K'
           WHEN person_income < 60000 THEN '2. 30K-60K'
           WHEN person_income < 100000 THEN '3. 60K-100K'
           ELSE '4. 100K+'
       END AS income_band,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_pct
FROM loan_applications
GROUP BY income_band
ORDER BY income_band;


-- Q6. Borrowers with a past default AND an above-average interest rate
SELECT COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_pct
FROM loan_applications
WHERE prior_default_flag = 'Y'
  AND interest_rate > (SELECT AVG(interest_rate) FROM loan_applications);


-- Q7. Estimated loss by grade (default rate x amount lent x 45% loss when a loan defaults)
WITH grade_risk AS (
    SELECT loan_grade,
           AVG(loan_status) AS default_rate,
           SUM(loan_amount) AS total_loan_amount
    FROM loan_applications
    GROUP BY loan_grade
)
SELECT loan_grade,
       ROUND(default_rate * 100, 2) AS default_pct,
       total_loan_amount,
       ROUND(default_rate * total_loan_amount * 0.45, 2) AS estimated_loss
FROM grade_risk
ORDER BY loan_grade;


-- Q8. Riskiest loan purpose for each home-ownership type
WITH intent_risk AS (
    SELECT home_ownership, loan_intent, AVG(loan_status) AS default_rate
    FROM loan_applications
    WHERE home_ownership <> 'OTHER'
    GROUP BY home_ownership, loan_intent
),
ranked_risk AS (
    SELECT home_ownership, loan_intent, default_rate,
           RANK() OVER (PARTITION BY home_ownership ORDER BY default_rate DESC) AS risk_rank
    FROM intent_risk
)
SELECT home_ownership, loan_intent, ROUND(default_rate * 100, 2) AS default_pct
FROM ranked_risk
WHERE risk_rank = 1
ORDER BY default_pct DESC;


-- Q9. Defaults by interest rate, with a running total from the highest rate down
WITH rate_bands AS (
    SELECT FLOOR(interest_rate) AS interest_rate_from,
           SUM(loan_status) AS defaults
    FROM loan_applications
    WHERE interest_rate IS NOT NULL
    GROUP BY FLOOR(interest_rate)
)
SELECT interest_rate_from, defaults,
       SUM(defaults) OVER (ORDER BY interest_rate_from DESC) AS running_defaults
FROM rate_bands
ORDER BY interest_rate_from DESC;


-- Q10. Split borrowers into 10 income groups: default % in each group
WITH income_groups AS (
    SELECT loan_status,
           NTILE(10) OVER (ORDER BY person_income, loan_id) AS income_group
    FROM loan_applications
)
SELECT income_group,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_pct
FROM income_groups
GROUP BY income_group
ORDER BY income_group;
