# Query results - 04-credit-risk-loan-default

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Overall KPIs: loans, amount lent, average rate and default %

| total_loans | total_loan_amount | avg_interest_rate | default_pct |
|---|---|---|---|
| 32,581 | 312,431,300 | 11.01 | 21.82 |

## Q2. Data quality check: impossible ages or employment lengths

| loan_id | person_age | emp_length_years | person_income |
|---|---|---|---|
| 1 | 22 | 123.00 | 59,000 |
| 82 | 144 | 4.00 | 250,000 |
| 184 | 144 | 4.00 | 200,000 |
| 211 | 21 | 123.00 | 192,000 |
| 576 | 123 | 2.00 | 80,004 |
| 748 | 123 | 7.00 | 78,000 |
| 32,298 | 144 | 12.00 | 6,000,000 |

## Q3. Default % and average interest rate by loan grade

| loan_grade | loans | avg_interest_rate | default_pct |
|---|---|---|---|
| A | 10,777 | 7.33 | 9.96 |
| B | 10,451 | 11.00 | 16.28 |
| C | 6458 | 13.46 | 20.73 |
| D | 3626 | 15.36 | 59.05 |
| E | 964 | 17.01 | 64.42 |
| F | 241 | 18.61 | 70.54 |
| G | 64 | 20.25 | 98.44 |

## Q4. Loan purposes with a default rate above 20%

| loan_intent | loans | default_pct |
|---|---|---|
| DEBTCONSOLIDATION | 5212 | 28.59 |
| MEDICAL | 6071 | 26.70 |
| HOMEIMPROVEMENT | 3605 | 26.10 |

## Q5. Default % by income band

| income_band | loans | default_pct |
|---|---|---|
| 1. Under 30K | 3669 | 47.07 |
| 2. 30K-60K | 14,011 | 25.79 |
| 3. 60K-100K | 10,331 | 13.15 |
| 4. 100K+ | 4570 | 8.93 |

## Q6. Borrowers with a past default AND an above-average interest rate

| loans | default_pct |
|---|---|
| 5177 | 38.03 |

## Q7. Estimated loss by grade (default rate x amount lent x 45% loss when a loan defaults)

| loan_grade | default_pct | total_loan_amount | estimated_loss |
|---|---|---|---|
| A | 9.96 | 92,027,750 | 4,123,188.19 |
| B | 16.28 | 104,462,800 | 7,651,042.99 |
| C | 20.73 | 59,503,125 | 5,551,812.94 |
| D | 59.05 | 39,339,350 | 10,452,701.81 |
| E | 64.42 | 12,450,875 | 3,609,333.01 |
| F | 70.54 | 3,546,875 | 1,125,875.26 |
| G | 98.44 | 1,100,525 | 487,498.18 |

## Q8. Riskiest loan purpose for each home-ownership type

| home_ownership | loan_intent | default_pct |
|---|---|---|
| RENT | HOMEIMPROVEMENT | 43.35 |
| OWN | DEBTCONSOLIDATION | 38.89 |
| MORTGAGE | MEDICAL | 21.51 |

## Q9. Defaults by interest rate, with a running total from the highest rate down

| interest_rate_from | defaults | running_defaults |
|---|---|---|
| 23.00 | 1 | 1 |
| 22.00 | 4 | 5 |
| 21.00 | 16 | 21 |
| 20.00 | 42 | 63 |
| 19.00 | 89 | 152 |
| 18.00 | 141 | 293 |
| 17.00 | 278 | 571 |
| 16.00 | 615 | 1186 |
| 15.00 | 810 | 1996 |
| 14.00 | 903 | 2899 |
| 13.00 | 638 | 3537 |
| 12.00 | 545 | 4082 |
| 11.00 | 573 | 4655 |
| 10.00 | 568 | 5223 |
| 9.00 | 290 | 5513 |

_...4 more rows_

## Q10. Split borrowers into 10 income groups: default % in each group

| income_group | loans | default_pct |
|---|---|---|
| 1 | 3259 | 47.38 |
| 2 | 3258 | 39.84 |
| 3 | 3258 | 22.77 |
| 4 | 3258 | 22.90 |
| 5 | 3258 | 20.07 |
| 6 | 3258 | 17.86 |
| 7 | 3258 | 15.16 |
| 8 | 3258 | 13.78 |
| 9 | 3258 | 9.27 |
| 10 | 3258 | 9.12 |
