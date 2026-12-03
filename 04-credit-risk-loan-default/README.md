# Project 4: Credit Risk & Loan Default Analysis

**Domain:** Banking / lending / credit risk | **Tool:** MySQL 8 | **Level:** Basic to window functions

## Business problem
A lender has a $312M book of 32,581 personal loans and **21.8% of them default**.
The credit risk team wants to know **which borrower and loan profiles drive defaults, how much loss each loan grade carries,
and what approval cut-off would reduce losses** without turning away too many good customers.

## Dataset
- **Source:** [Credit Risk Dataset (Kaggle)](https://www.kaggle.com/datasets/laotse/credit-risk-dataset)
- **File:** `credit_risk_dataset.csv`, 32,581 applications x 12 columns (income, employment, home ownership, loan purpose, grade, amount, interest rate, default flag, credit history)
- **Table built:** `loan_applications` (blank interest rates / employment lengths are loaded as NULL, not 0)

## How to run
1. Download the CSV from Kaggle.
2. Run `setup.sql` (update the file path in `LOAD DATA`).
3. Run `analysis_queries.sql`. Expected output is in [`results.md`](results.md).

## Queries (10)
| # | Business question | SQL concepts |
|---|---|---|
| Q1 | Portfolio KPIs: volume, amount, rate, default rate | Aggregates |
| Q2 | Data quality: impossible ages and employment lengths | WHERE with OR |
| Q3 | Default rate and pricing by loan grade | GROUP BY |
| Q4 | Loan purposes with default rate above 20% | HAVING |
| Q5 | Risk matrix: income band x debt burden | CASE bands, conditional AVG |
| Q6 | Past defaulters on above-average rates vs portfolio | Subqueries in WHERE and SELECT |
| Q7 | Expected credit loss by grade (PD x Exposure x LGD) | 2 CTEs, CROSS JOIN |
| Q8 | Riskiest loan purposes per home-ownership type | RANK() OVER (PARTITION BY) |
| Q9 | Interest-rate cut-off: defaults avoided vs applications lost | Cumulative SUM() OVER |
| Q10 | Default rate by income decile | NTILE(10), LAG() |

## Key findings
- **32,581 loans, $312.4M lent, average rate 11.0%, default rate 21.8%.**
- **7 records are impossible** (ages of 123 and 144, 123 years of employment) and must be cleaned before any model is trained.
- **The grade model works, but there is a cliff between C and D:** default rate jumps from 20.7% to 59.1%. Grade G defaults 98.4% of the time.
- **Debt consolidation (28.6%), medical (26.7%) and home improvement (26.1%) loans** are the riskiest purposes. Renters borrowing for home improvement default 43.4% of the time.
- **Borrowers earning under 30K whose loan is more than 20% of income default 60.2% of the time**, vs 8.0% for 100K+ earners with a low debt burden.
- **Applicants with a previous default on an above-average rate default at 38.0%**, almost double the portfolio rate.
- **Grade D is only 11% of applications but 31.7% of the estimated credit loss** (about $10.5M of a $33.0M total, assuming a 45% LGD).
- **Declining loans priced at 14% or higher would avoid 44.9% of defaults while declining 18.9% of applications.**
- The lowest income decile defaults at 47.4%, the highest at 9.1%.

## Recommendations
1. Tighten approval or pricing for grade D and below, where expected loss is concentrated.
2. Add a debt-to-income cap (for example 20%) for applicants earning under 30K.
3. Use a combined rule (past default + high rate) as an automatic referral to manual underwriting.
4. Test the 14% interest-rate cut-off against revenue impact before rolling it out.
