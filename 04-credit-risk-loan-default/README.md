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
| Q1 | Overall KPIs: loans, amount, rate, default % | Aggregates |
| Q2 | Data quality: impossible ages / job lengths | WHERE with OR |
| Q3 | Default % by loan grade | GROUP BY |
| Q4 | Loan purposes with default rate above 20% | HAVING |
| Q5 | Default % by income band | CASE WHEN |
| Q6 | Past defaulters on above-average rates | Subquery |
| Q7 | Estimated loss by grade | CTE |
| Q8 | Riskiest loan purpose per home-ownership type | RANK() OVER (PARTITION BY) |
| Q9 | Defaults by interest rate with running total | SUM() OVER (ORDER BY) |
| Q10 | Default % across 10 income groups | NTILE() |

## Key findings
- **32,581 loans, $312.4M lent, average rate 11.0%, default rate 21.8%.**
- **7 records are impossible** (ages of 123 and 144, 123 years of employment) and must be cleaned before any model is trained.
- **The grade model works, but there is a cliff between C and D:** default rate jumps from 20.7% to 59.1%. Grade G defaults 98.4% of the time.
- **Debt consolidation (28.6%), medical (26.7%) and home improvement (26.1%) loans** are the riskiest purposes. Renters borrowing for home improvement default 43.4% of the time.
- **Borrowers earning under 30K default 47.1% of the time**, vs 8.9% for those earning 100K+.
- **Applicants with a previous default on an above-average rate default at 38.0%**, almost double the portfolio rate.
- **Grade D carries the largest estimated loss ($10.5M of about $33.0M in total)** even though it is only 11% of loans (assuming 45% of a defaulted loan is lost).
- **Loans priced at 14% or higher hold 2,899 defaults, about 45% of all defaults** in loans with a recorded rate.
- The lowest income decile defaults at 47.4%, the highest at 9.1%.

## Recommendations
1. Tighten approval or pricing for grade D and below, where expected loss is concentrated.
2. Add stricter checks for applicants earning under 30K.
3. Use a combined rule (past default + high rate) as an automatic referral to manual underwriting.
4. Test the 14% interest-rate cut-off against revenue impact before rolling it out.
