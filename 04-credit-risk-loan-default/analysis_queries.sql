/* =====================================================================
   PROJECT 4: Credit Risk & Loan Default Analysis
   Dataset : Credit Risk Dataset (Kaggle) - 32,581 loan applications
   Table   : loan_applications  (run setup.sql first)
   Dialect : MySQL 8.0+  |  10 queries, basic -> window functions
   ===================================================================== */

-- Q1. Loan portfolio KPI snapshot
-- Concepts: aggregate functions, ROUND
SELECT
    COUNT(*)                                  AS total_applications,
    SUM(loan_amount)                          AS total_loan_amount,
    ROUND(AVG(loan_amount), 2)                AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2)              AS avg_interest_rate,
    ROUND(AVG(loan_status) * 100, 2)          AS default_rate_pct,
    ROUND(AVG(loan_percent_income) * 100, 2)  AS avg_loan_to_income_pct
FROM loan_applications;


-- Q2. Data quality check before any risk modelling: impossible ages or employment lengths
-- Concepts: WHERE with OR, ORDER BY
SELECT
    loan_id,
    person_age,
    emp_length_years,
    person_income,
    loan_amount,
    loan_status
FROM loan_applications
WHERE person_age > 100
   OR emp_length_years > 60
ORDER BY person_age DESC;


-- Q3. Default rate and pricing by loan grade (is the grading model working?)
-- Concepts: GROUP BY, ORDER BY
SELECT
    loan_grade,
    COUNT(*)                          AS applications,
    ROUND(AVG(interest_rate), 2)      AS avg_interest_rate,
    ROUND(AVG(loan_amount), 2)        AS avg_loan_amount,
    ROUND(AVG(loan_status) * 100, 2)  AS default_rate_pct
FROM loan_applications
GROUP BY loan_grade
ORDER BY loan_grade;


-- Q4. Loan purposes with a default rate above 20%
-- Concepts: GROUP BY, HAVING
SELECT
    loan_intent,
    COUNT(*)                          AS applications,
    SUM(loan_status)                  AS defaults,
    ROUND(AVG(loan_status) * 100, 2)  AS default_rate_pct
FROM loan_applications
GROUP BY loan_intent
HAVING AVG(loan_status) > 0.20
ORDER BY default_rate_pct DESC;


-- Q5. Risk matrix: income band x debt burden (loan above / below 20% of income)
-- Concepts: CASE bands, conditional AVG with CASE
SELECT
    CASE
        WHEN person_income < 30000  THEN '1. Under 30K'
        WHEN person_income < 60000  THEN '2. 30K-60K'
        WHEN person_income < 100000 THEN '3. 60K-100K'
        ELSE '4. 100K+'
    END                                                                       AS income_band,
    COUNT(*)                                                                  AS applications,
    ROUND(AVG(CASE WHEN loan_percent_income <= 0.20 THEN loan_status END) * 100, 2) AS default_pct_low_burden,
    ROUND(AVG(CASE WHEN loan_percent_income >  0.20 THEN loan_status END) * 100, 2) AS default_pct_high_burden,
    ROUND(AVG(loan_status) * 100, 2)                                          AS default_rate_pct
FROM loan_applications
GROUP BY income_band
ORDER BY income_band;


-- Q6. Applicants with a past default AND an above-average interest rate: how risky vs the portfolio?
-- Concepts: subqueries in WHERE and SELECT
SELECT
    COUNT(*)                                                       AS applications,
    ROUND(AVG(loan_status) * 100, 2)                               AS segment_default_rate_pct,
    ROUND((SELECT AVG(loan_status) FROM loan_applications) * 100, 2) AS portfolio_default_rate_pct
FROM loan_applications
WHERE prior_default_flag = 'Y'
  AND interest_rate > (SELECT AVG(interest_rate) FROM loan_applications);


-- Q7. Estimated credit loss by grade: EL = PD x Exposure x LGD (LGD assumed 45%, Basel standard)
-- Concepts: two CTEs, CROSS JOIN for a portfolio total
WITH grade_risk AS (
    SELECT
        loan_grade,
        COUNT(*)          AS applications,
        AVG(loan_status)  AS probability_of_default,
        SUM(loan_amount)  AS exposure
    FROM loan_applications
    GROUP BY loan_grade
),
portfolio AS (
    SELECT SUM(probability_of_default * exposure * 0.45) AS total_expected_loss
    FROM grade_risk
)
SELECT
    grade_risk.loan_grade,
    grade_risk.applications,
    ROUND(grade_risk.probability_of_default * 100, 2)               AS pd_pct,
    grade_risk.exposure,
    ROUND(grade_risk.probability_of_default * grade_risk.exposure * 0.45, 2) AS expected_loss,
    ROUND(grade_risk.probability_of_default * grade_risk.exposure * 0.45 * 100
          / portfolio.total_expected_loss, 2)                       AS share_of_total_el_pct
FROM grade_risk
CROSS JOIN portfolio
ORDER BY grade_risk.loan_grade;


-- Q8. Riskiest two loan purposes for each home-ownership type
-- Concepts: RANK() with PARTITION BY over an aggregate
WITH intent_risk AS (
    SELECT
        home_ownership,
        loan_intent,
        COUNT(*)          AS applications,
        AVG(loan_status)  AS default_rate,
        RANK() OVER (PARTITION BY home_ownership ORDER BY AVG(loan_status) DESC) AS risk_rank
    FROM loan_applications
    WHERE home_ownership <> 'OTHER'
    GROUP BY home_ownership, loan_intent
)
SELECT home_ownership, loan_intent, applications, ROUND(default_rate * 100, 2) AS default_rate_pct, risk_rank
FROM intent_risk
WHERE risk_rank <= 2
ORDER BY home_ownership, risk_rank;


-- Q9. Cut-off strategy: if we decline every loan above a given interest rate,
--     what % of defaults do we avoid and what % of applications do we lose?
-- Concepts: cumulative SUM() OVER (ORDER BY ...) vs SUM() OVER () total
WITH rate_bands AS (
    SELECT
        FLOOR(interest_rate)  AS rate_from,
        COUNT(*)              AS applications,
        SUM(loan_status)      AS defaults
    FROM loan_applications
    WHERE interest_rate IS NOT NULL
    GROUP BY FLOOR(interest_rate)
)
SELECT
    rate_from                                                                    AS interest_rate_from,
    applications,
    defaults,
    ROUND(defaults * 100 / applications, 2)                                      AS band_default_rate_pct,
    ROUND(SUM(defaults)     OVER (ORDER BY rate_from DESC) * 100 / SUM(defaults)     OVER (), 2) AS cum_defaults_avoided_pct,
    ROUND(SUM(applications) OVER (ORDER BY rate_from DESC) * 100 / SUM(applications) OVER (), 2) AS cum_applications_declined_pct
FROM rate_bands
ORDER BY rate_from DESC;


-- Q10. Income deciles: how does default risk fall as income rises?
-- Concepts: NTILE(10), then LAG() to compare each decile with the one before
WITH income_deciles AS (
    SELECT
        person_income,
        loan_status,
        NTILE(10) OVER (ORDER BY person_income, loan_id) AS income_decile
    FROM loan_applications
),
decile_summary AS (
    SELECT
        income_decile,
        MIN(person_income)       AS min_income,
        MAX(person_income)       AS max_income,
        COUNT(*)                 AS applications,
        AVG(loan_status) * 100   AS default_rate_pct
    FROM income_deciles
    GROUP BY income_decile
)
SELECT
    income_decile,
    min_income,
    max_income,
    applications,
    ROUND(default_rate_pct, 2)                                                     AS default_rate_pct,
    ROUND(default_rate_pct - LAG(default_rate_pct) OVER (ORDER BY income_decile), 2) AS change_vs_prev_decile_pts
FROM decile_summary
ORDER BY income_decile;
