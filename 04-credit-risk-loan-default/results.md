# Query results - 04-credit-risk-loan-default

Output of every query in `analysis_queries.sql`, run against the full Kaggle dataset (first 15 rows shown where results are longer).


## Q1. Loan portfolio KPI snapshot

| total_applications | total_loan_amount | avg_loan_amount | avg_interest_rate | default_rate_pct | avg_loan_to_income_pct |
|---|---|---|---|---|---|
| 32,581 | 312,431,300 | 9,589.37 | 11.01 | 21.82 | 17.02 |

## Q2. Data quality check before any risk modelling: impossible ages or employment lengths

| loan_id | person_age | emp_length_years | person_income | loan_amount | loan_status |
|---|---|---|---|---|---|
| 82 | 144 | 4.00 | 250,000 | 4800 | 0 |
| 184 | 144 | 4.00 | 200,000 | 6000 | 0 |
| 32,298 | 144 | 12.00 | 6,000,000 | 5000 | 0 |
| 576 | 123 | 2.00 | 80,004 | 20,400 | 0 |
| 748 | 123 | 7.00 | 78,000 | 20,000 | 0 |
| 1 | 22 | 123.00 | 59,000 | 35,000 | 1 |
| 211 | 21 | 123.00 | 192,000 | 20,000 | 0 |

## Q3. Default rate and pricing by loan grade (is the grading model working?)

| loan_grade | applications | avg_interest_rate | avg_loan_amount | default_rate_pct |
|---|---|---|---|---|
| A | 10,777 | 7.33 | 8,539.27 | 9.96 |
| B | 10,451 | 11.00 | 9,995.48 | 16.28 |
| C | 6458 | 13.46 | 9,213.86 | 20.73 |
| D | 3626 | 15.36 | 10,849.24 | 59.05 |
| E | 964 | 17.01 | 12,915.85 | 64.42 |
| F | 241 | 18.61 | 14,717.32 | 70.54 |
| G | 64 | 20.25 | 17,195.70 | 98.44 |

## Q4. Loan purposes with a default rate above 20%

| loan_intent | applications | defaults | default_rate_pct |
|---|---|---|---|
| DEBTCONSOLIDATION | 5212 | 1490 | 28.59 |
| MEDICAL | 6071 | 1621 | 26.70 |
| HOMEIMPROVEMENT | 3605 | 941 | 26.10 |

## Q5. Risk matrix: income band x debt burden (loan above / below 20% of income)

| income_band | applications | default_pct_low_burden | default_pct_high_burden | default_rate_pct |
|---|---|---|---|---|
| 1. Under 30K | 3669 | 31.50 | 60.16 | 47.07 |
| 2. 30K-60K | 14,011 | 16.92 | 40.24 | 25.79 |
| 3. 60K-100K | 10,331 | 8.99 | 27.21 | 13.15 |
| 4. 100K+ | 4570 | 8.01 | 20.11 | 8.93 |

## Q6. Applicants with a past default AND an above-average interest rate: how risky vs the portfolio?

| applications | segment_default_rate_pct | portfolio_default_rate_pct |
|---|---|---|
| 5177 | 38.03 | 21.82 |

## Q7. Estimated credit loss by grade: EL = PD x Exposure x LGD (LGD assumed 45%, Basel standard)

| loan_grade | applications | pd_pct | exposure | expected_loss | share_of_total_el_pct |
|---|---|---|---|---|---|
| A | 10,777 | 9.96 | 92,027,750 | 4,123,188.19 | 12.49 |
| B | 10,451 | 16.28 | 104,462,800 | 7,651,042.99 | 23.18 |
| C | 6458 | 20.73 | 59,503,125 | 5,551,812.94 | 16.82 |
| D | 3626 | 59.05 | 39,339,350 | 10,452,701.81 | 31.67 |
| E | 964 | 64.42 | 12,450,875 | 3,609,333.01 | 10.94 |
| F | 241 | 70.54 | 3,546,875 | 1,125,875.26 | 3.41 |
| G | 64 | 98.44 | 1,100,525 | 487,498.18 | 1.48 |

## Q8. Riskiest two loan purposes for each home-ownership type

| home_ownership | loan_intent | applications | default_rate_pct | risk_rank |
|---|---|---|---|---|
| MORTGAGE | MEDICAL | 2190 | 21.51 | 1 |
| MORTGAGE | DEBTCONSOLIDATION | 2312 | 19.38 | 2 |
| OWN | DEBTCONSOLIDATION | 72 | 38.89 | 1 |
| OWN | HOMEIMPROVEMENT | 318 | 10.69 | 2 |
| RENT | HOMEIMPROVEMENT | 1534 | 43.35 | 1 |
| RENT | DEBTCONSOLIDATION | 2811 | 35.79 | 2 |

## Q9. Cut-off strategy: if we decline every loan above a given interest rate,

| interest_rate_from | applications | defaults | band_default_rate_pct | cum_defaults_avoided_pct | cum_applications_declined_pct |
|---|---|---|---|---|---|
| 23.00 | 1 | 1 | 100.00 | 0.02 | 0.00 |
| 22.00 | 5 | 4 | 80.00 | 0.08 | 0.02 |
| 21.00 | 19 | 16 | 84.21 | 0.32 | 0.08 |
| 20.00 | 49 | 42 | 85.71 | 0.97 | 0.25 |
| 19.00 | 139 | 89 | 64.03 | 2.35 | 0.72 |
| 18.00 | 213 | 141 | 66.20 | 4.53 | 1.45 |
| 17.00 | 417 | 278 | 66.67 | 8.83 | 2.86 |
| 16.00 | 1032 | 615 | 59.59 | 18.35 | 6.36 |
| 15.00 | 1566 | 810 | 51.72 | 30.88 | 11.68 |
| 14.00 | 2126 | 903 | 42.47 | 44.85 | 18.89 |
| 13.00 | 2866 | 638 | 22.26 | 54.72 | 28.62 |
| 12.00 | 2714 | 545 | 20.08 | 63.15 | 37.83 |
| 11.00 | 3398 | 573 | 16.86 | 72.01 | 49.36 |
| 10.00 | 3432 | 568 | 16.55 | 80.80 | 61.01 |
| 9.00 | 1999 | 290 | 14.51 | 85.29 | 67.80 |

_...4 more rows_

## Q10. Income deciles: how does default risk fall as income rises?

| income_decile | min_income | max_income | applications | default_rate_pct | change_vs_prev_decile_pts |
|---|---|---|---|---|---|
| 1 | 4000 | 28,590 | 3259 | 47.38 | NULL |
| 2 | 28,590 | 35,000 | 3258 | 39.84 | -7.54 |
| 3 | 35,000 | 42,000 | 3258 | 22.77 | -17.07 |
| 4 | 42,000 | 49,000 | 3258 | 22.90 | 0.12 |
| 5 | 49,000 | 55,000 | 3258 | 20.07 | -2.82 |
| 6 | 55,000 | 63,000 | 3258 | 17.86 | -2.21 |
| 7 | 63,000 | 73,000 | 3258 | 15.16 | -2.70 |
| 8 | 73,000 | 86,000 | 3258 | 13.78 | -1.38 |
| 9 | 86,000 | 110,004 | 3258 | 9.27 | -4.51 |
| 10 | 110,004 | 6,000,000 | 3258 | 9.12 | -0.15 |
