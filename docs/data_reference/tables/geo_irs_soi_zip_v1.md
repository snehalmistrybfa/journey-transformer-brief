# wmt-rev-cdi-prod.campaign_raw.geo_irs_soi_zip_v1

- **Logical names:** `geo_irs_soi_zip@1`
- **Layer/status:** raw / migrated_copy_only; BigQuery: **CLONE**.
- **What a row means:** IRS income statistics by ZIP code and income class (tax year 2023): number of returns, income, wages, credits, deductions.
- **Declared grain:** state_fips, zip, adjusted_gross_income_class_code. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** 0 days per spec; not a measured freshness guarantee.
- **Rows and size:** 166,732 rows, 216.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** `tables/raw/geo_irs_soi_zip/spec.yaml` (see sibling README and SQL)
- **Profile:** Not run or not released. Missing results are not zeros.

## Dates

| Item | Value |
| --- | --- |
| First date | no date column (column `none`) |
| Last date | no date column |
| Cadence | static table, written once (see Created date) |
| Gaps | not applicable |
| Size of the date range | none |
| Other date columns | none |
| Known lag | 0 day(s), from spec.yaml `known_lag_days` (a rule, not a measured delay) |
| known_from | not set on any input in the spec |
| Created in BigQuery | 2026-12-13 |
| Last changed in BigQuery | 2026-12-13 |
| Evidence | table metadata |

## Lineage

BigQuery description: "IRS Statistics of Income, Individual Income Tax ZIP Code Data, tax year 2023, all states (23zpallagi.csv; one row per state x ZIP x AGI size class agi_stub 1-6; zip 00000 = state total, 99999 = other/small ZIPs; money in thousands of USD). Source: https://www.irs.gov/pub/irs-soi/23zpallagi.csv (page https://www.irs.gov/statistics/soi-tax-stats-individual-income-tax-statistics-zip-code-data-soi). Downloaded 2026-12-02. Licence: U.S. Government work, public domain (17 U.S.C. 105). Loaded by customer-clustering-eval, see geo/SOURCES.md."

- Upstream: [wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_irs_soi_zip_v1](cce_geo_irs_soi_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `tax_year` | INT64 | Tax year | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `state_abbreviation` | STRING | This holds the two-letter abbreviation for the state associated with the ZIP code. | not profiled | not profiled | — | nullable |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `zip_kind` | STRING | Zip kind | not profiled | not profiled | — | nullable |
| `adjusted_gross_income_class_code` | INT64 | This identifies the adjusted gross income size class for the tax returns in the ZIP area. | not profiled | not profiled | — | nullable |
| `adjusted_gross_income_class_label` | STRING | This gives the label for the adjusted gross income size class for the tax returns in the ZIP area. | not profiled | not profiled | — | nullable |
| `individual_income_tax_return_count` | FLOAT64 | This is the number of individual income tax returns for the ZIP code and income class in tax year 2023. | not profiled | not profiled | — | nullable |
| `single_filing_status_return_count` | FLOAT64 | This counts tax returns with single filing status for the ZIP code and income class. | not profiled | not profiled | — | nullable |
| `married_filing_jointly_return_count` | FLOAT64 | The number of returns filed jointly by married filers for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `head_of_household_return_count` | FLOAT64 | The number of returns filed as head of household for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `electronic_filing_return_count` | FLOAT64 | Counts tax returns filed electronically for the zip area and income class. | not profiled | not profiled | — | nullable |
| `computer_prepared_paper_return_count` | FLOAT64 | Number of computer-prepared paper returns, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `prep` | FLOAT64 | Prep | not profiled | not profiled | — | nullable |
| `direct_deposit_return_count` | FLOAT64 | The number of returns with a direct deposit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `virtual_currency_return_count` | FLOAT64 | Number of returns that checked the virtual currency question, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `individual_count` | FLOAT64 | The number of individuals represented on returns for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `total_volunteer_tax_assistance_return_count` | FLOAT64 | The total number of returns prepared through volunteer tax assistance for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `volunteer_income_tax_assistance_return_count` | FLOAT64 | Counts tax returns associated with Volunteer Income Tax Assistance in the ZIP area and tax year. | not profiled | not profiled | — | nullable |
| `tax_counseling_for_older_adults_return_count` | FLOAT64 | The number of returns prepared through Tax Counseling for the Elderly for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `volunteer_tax_assistance_earned_income_credit_return_count` | FLOAT64 | The number of volunteer income tax assistance returns that claimed the earned income credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `refund_anticipation_check_return_count` | FLOAT64 | Number of refund anticipation check returns, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `elderly` | FLOAT64 | Elderly | not profiled | not profiled | — | nullable |
| `adjusted_gross_income_amount` | FLOAT64 | The total amount of adjusted gross income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `total_income_return_count` | FLOAT64 | The number of returns reporting total income for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `total_income_amount` | FLOAT64 | The total amount of total income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `wages_and_salaries_return_count` | FLOAT64 | The number of returns reporting wages and salaries for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `wages_and_salaries_amount` | FLOAT64 | The total amount of wages and salaries in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `taxable_interest_return_count` | FLOAT64 | This counts tax returns reporting taxable interest for the specified ZIP Code, tax year, and income class. | not profiled | not profiled | — | nullable |
| `taxable_interest_amount` | FLOAT64 | The total amount of taxable interest in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `tax_exempt_interest_return_count` | FLOAT64 | Number of returns with tax-exempt interest, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `tax_exempt_interest_amount` | FLOAT64 | Amount of tax-exempt interest, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `ordinary_dividends_return_count` | FLOAT64 | The number of returns reporting ordinary dividends for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `ordinary_dividends_amount` | FLOAT64 | The total amount of ordinary dividends in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `qualified_dividends_return_count` | FLOAT64 | Number of returns with qualified dividends, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `qualified_dividends_amount` | FLOAT64 | Amount of qualified dividends, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `state_and_local_income_tax_refunds_return_count` | FLOAT64 | Number of returns with state and local income tax refunds, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `state_and_local_income_tax_refunds_amount` | FLOAT64 | Amount of state and local income tax refunds, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `business_income_return_count` | FLOAT64 | The number of returns reporting business income for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `business_income_amount` | FLOAT64 | The total amount of business income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `net_capital_gain_return_count` | FLOAT64 | The number of returns reporting net capital gain for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `net_capital_gain_amount` | FLOAT64 | The total amount of net capital gain in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `taxable_retirement_account_distributions_return_count` | FLOAT64 | Number of returns with taxable individual retirement arrangement (IRA) distributions, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `taxable_retirement_account_distributions_amount` | FLOAT64 | Amount of taxable individual retirement arrangement (IRA) distributions, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `taxable_pensions_and_annuities_return_count` | FLOAT64 | Number of returns with taxable pensions and annuities, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `taxable_pensions_and_annuities_amount` | FLOAT64 | Amount of taxable pensions and annuities, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `farm_return_count` | FLOAT64 | The number of returns reporting farm activity on Schedule F for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `unemployment_compensation_return_count` | FLOAT64 | The number of returns reporting unemployment compensation for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `unemployment_compensation_amount` | FLOAT64 | The total amount of unemployment compensation in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `taxable_social_security_benefits_return_count` | FLOAT64 | The number of returns reporting taxable social security benefits for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `taxable_social_security_benefits_amount` | FLOAT64 | The total amount of taxable social security benefits in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `partnership_and_s_corporation_income_return_count` | FLOAT64 | The number of returns reporting partnership and s corporation income for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `partnership_and_s_corporation_income_amount` | FLOAT64 | The total amount of partnership and s corporation income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `rental_and_royalty_net_income_return_count` | FLOAT64 | Number of returns with total rental and royalty net income (less loss), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `rental_and_royalty_net_income_amount` | FLOAT64 | Amount of total rental and royalty net income (less loss), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_statutory_adjustments_return_count` | FLOAT64 | Number of returns with total statutory adjustments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_statutory_adjustments_amount` | FLOAT64 | Amount of total statutory adjustments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `educator_expenses_return_count` | FLOAT64 | Number of returns with educator expenses, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `educator_expenses_amount` | FLOAT64 | Amount of educator expenses, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `self_employment_retirement_plans_return_count` | FLOAT64 | Number of returns with self-employment retirement plans, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `self_employment_retirement_plans_amount` | FLOAT64 | Amount of self-employment retirement plans, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `self_employment_health_insurance_deduction_return_count` | FLOAT64 | Number of returns with self-employment health insurance deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `self_employment_health_insurance_deduction_amount` | FLOAT64 | Amount of self-employment health insurance deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `retirement_account_payments_return_count` | FLOAT64 | Number of returns with individual retirement arrangement (IRA) payments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `retirement_account_payments_amount` | FLOAT64 | Amount of individual retirement arrangement (IRA) payments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `student_loan_interest_deduction_return_count` | FLOAT64 | Number of returns with student loan interest deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `student_loan_interest_deduction_amount` | FLOAT64 | Amount of student loan interest deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_standard_deduction_return_count` | FLOAT64 | Number of returns with total standard deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_standard_deduction_amount` | FLOAT64 | Amount of total standard deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `basic_standard_deduction_return_count` | FLOAT64 | Number of returns with basic standard deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `basic_standard_deduction_amount` | FLOAT64 | Amount of basic standard deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `additional_standard_deduction_return_count` | FLOAT64 | Number of returns with additional standard deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `additional_standard_deduction_amount` | FLOAT64 | Amount of additional standard deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `itemized_deductions_return_count` | FLOAT64 | The number of returns reporting itemized deductions for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `itemized_deductions_amount` | FLOAT64 | The total amount of itemized deductions in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `itemized_returns_adjusted_gross_income_amount` | FLOAT64 | Amount of adjusted gross income of returns with itemized deductions (not in the 2023 field list; wording from the 2018-2022 IRS ZIP code documentation), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `medical_and_dental_expense_deduction_return_count` | FLOAT64 | Number of returns with total medical and dental expense deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `medical_and_dental_expense_deduction_amount` | FLOAT64 | Amount of total medical and dental expense deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `state_and_local_income_taxes_return_count` | FLOAT64 | Number of returns with state and local income taxes (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `state_and_local_income_taxes_amount` | FLOAT64 | Amount of state and local income taxes (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `state_and_local_general_sales_tax_return_count` | FLOAT64 | Number of returns with state and local general sales tax (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `state_and_local_general_sales_tax_amount` | FLOAT64 | Amount of state and local general sales tax (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `real_estate_taxes_return_count` | FLOAT64 | The number of returns reporting real estate taxes for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `real_estate_taxes_amount` | FLOAT64 | The total amount of real estate taxes in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `personal_property_taxes_return_count` | FLOAT64 | Number of returns with personal property taxes (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `personal_property_taxes_amount` | FLOAT64 | Amount of personal property taxes (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `limited_state_and_local_taxes_return_count` | FLOAT64 | Number of returns with limited state and local taxes (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `limited_state_and_local_taxes_amount` | FLOAT64 | Amount of limited state and local taxes (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `taxes_paid_return_count` | FLOAT64 | Number of returns with taxes paid (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `taxes_paid_amount` | FLOAT64 | Amount of taxes paid (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `mortgage_interest_paid_return_count` | FLOAT64 | Number of returns with mortgage interest paid (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `mortgage_interest_paid_amount` | FLOAT64 | Amount of mortgage interest paid (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `home_mortgage_from_personal_seller_return_count` | FLOAT64 | Number of returns with home mortgage interest paid to a personal seller (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `home_mortgage_from_personal_seller_amount` | FLOAT64 | Amount of home mortgage interest paid to a personal seller (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `deductible_points_return_count` | FLOAT64 | Number of returns with deductible mortgage points (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `deductible_points_amount` | FLOAT64 | Amount of deductible mortgage points (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `investment_interest_paid_return_count` | FLOAT64 | Number of returns with investment interest paid (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `investment_interest_paid_amount` | FLOAT64 | Amount of investment interest paid (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_charitable_contributions_return_count` | FLOAT64 | Number of returns with total charitable contributions (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_charitable_contributions_amount` | FLOAT64 | Amount of total charitable contributions (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `other_non_limited_miscellaneous_deductions_return_count` | FLOAT64 | Number of returns with other non-limited miscellaneous deductions (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `other_non_limited_miscellaneous_deductions_amount` | FLOAT64 | Amount of other non-limited miscellaneous deductions (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `qualified_business_income_deduction_return_count` | FLOAT64 | Number of returns with qualified business income deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `qualified_business_income_deduction_amount` | FLOAT64 | Amount of qualified business income deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `taxable_income_return_count` | FLOAT64 | Number of returns with taxable income, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `taxable_income_amount` | FLOAT64 | Amount of taxable income, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `income_tax_before_credits_return_count` | FLOAT64 | Number of returns with income tax before credits, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `income_tax_before_credits_amount` | FLOAT64 | Amount of income tax before credits, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `alternative_minimum_tax_return_count` | FLOAT64 | Number of returns with alternative minimum tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `alternative_minimum_tax_amount` | FLOAT64 | Amount of alternative minimum tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `excess_advance_premium_tax_credit_repayment_return_count` | FLOAT64 | Number of returns with excess advance premium tax credit repayment, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `excess_advance_premium_tax_credit_repayment_amount` | FLOAT64 | Amount of excess advance premium tax credit repayment, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_tax_credits_return_count` | FLOAT64 | Number of returns with total tax credits, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_tax_credits_amount` | FLOAT64 | Amount of total tax credits, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `foreign_tax_credit_return_count` | FLOAT64 | Number of returns with foreign tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `foreign_tax_credit_amount` | FLOAT64 | Amount of foreign tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `child_and_dependent_care_credit_return_count` | FLOAT64 | Number of returns with child and dependent care credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `child_and_dependent_care_credit_amount` | FLOAT64 | Amount of child and dependent care credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `nonrefundable_education_credit_return_count` | FLOAT64 | Number of returns with nonrefundable education credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `nonrefundable_education_credit_amount` | FLOAT64 | Amount of nonrefundable education credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `retirement_savings_contribution_credit_return_count` | FLOAT64 | Number of returns with retirement savings contribution credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `retirement_savings_contribution_credit_amount` | FLOAT64 | Amount of retirement savings contribution credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `child_and_other_dependent_credit_return_count` | FLOAT64 | The number of returns reporting child and other dependent credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `child_and_other_dependent_credit_amount` | FLOAT64 | The total amount of child and other dependent credit in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `residential_clean_energy_credit_return_count` | FLOAT64 | Number of returns with residential clean energy tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `residential_clean_energy_credit_amount` | FLOAT64 | Amount of residential clean energy tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `energy_efficient_home_improvement_credit_return_count` | FLOAT64 | Number of returns with energy efficient home improvement tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `energy_efficient_home_improvement_credit_amount` | FLOAT64 | Amount of energy efficient home improvement tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `self_employment_tax_return_count` | FLOAT64 | Number of returns with self-employment tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `self_employment_tax_amount` | FLOAT64 | Amount of self-employment tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_premium_tax_credit_return_count` | FLOAT64 | Number of returns with total premium tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_premium_tax_credit_amount` | FLOAT64 | Amount of total premium tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `advance_premium_tax_credit_return_count` | FLOAT64 | Number of returns with advance premium tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `advance_premium_tax_credit_amount` | FLOAT64 | Amount of advance premium tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_tax_payments_return_count` | FLOAT64 | Number of returns with total tax payments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_tax_payments_amount` | FLOAT64 | Amount of total tax payments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_tax_credit_return_count` | FLOAT64 | The number of returns reporting earned income tax credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `earned_income_tax_credit_amount` | FLOAT64 | The total amount of earned income tax credit in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `earned_income_credit_no_qualifying_children_return_count` | FLOAT64 | Number of returns with earned income credit with no qualifying children, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_credit_no_qualifying_children_amount` | FLOAT64 | Amount of earned income credit with no qualifying children, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_credit_one_qualifying_child_return_count` | FLOAT64 | Number of returns with earned income credit with one qualifying child, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_credit_one_qualifying_child_amount` | FLOAT64 | Amount of earned income credit with one qualifying child, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_credit_two_qualifying_children_return_count` | FLOAT64 | Number of returns with earned income credit with two qualifying children, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_credit_two_qualifying_children_amount` | FLOAT64 | Amount of earned income credit with two qualifying children, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_credit_three_qualifying_children_return_count` | FLOAT64 | Number of returns with earned income credit with three qualifying children, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `earned_income_credit_three_qualifying_children_amount` | FLOAT64 | Amount of earned income credit with three qualifying children, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `refundable_excess_earned_income_credit_return_count` | FLOAT64 | Number of returns with excess (refundable) earned income credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `refundable_excess_earned_income_credit_amount` | FLOAT64 | Amount of excess (refundable) earned income credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `additional_child_tax_credit_return_count` | FLOAT64 | The number of returns reporting additional child tax credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `additional_child_tax_credit_amount` | FLOAT64 | The total amount of additional child tax credit in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `refundable_education_credit_return_count` | FLOAT64 | Number of returns with refundable education credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `refundable_education_credit_amount` | FLOAT64 | Amount of refundable education credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `net_premium_tax_credit_return_count` | FLOAT64 | Number of returns with net premium tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `net_premium_tax_credit_amount` | FLOAT64 | Amount of net premium tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `income_tax_after_credits_return_count` | FLOAT64 | Number of returns with income tax after credits, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `income_tax_after_credits_amount` | FLOAT64 | Amount of income tax after credits, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_tax_liability_return_count` | FLOAT64 | Number of returns with total tax liability, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_tax_liability_amount` | FLOAT64 | Amount of total tax liability, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `additional_medicare_tax_return_count` | FLOAT64 | Number of returns with additional Medicare tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `additional_medicare_tax_amount` | FLOAT64 | Amount of additional Medicare tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `net_investment_income_tax_return_count` | FLOAT64 | Number of returns with net investment income tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `net_investment_income_tax_amount` | FLOAT64 | Amount of net investment income tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `tax_due_at_filing_return_count` | FLOAT64 | Number of returns with tax due at time of filing, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `tax_due_at_filing_amount` | FLOAT64 | Amount of tax due at time of filing, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_overpayments_return_count` | FLOAT64 | Number of returns with total overpayments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `total_overpayments_amount` | FLOAT64 | Amount of total overpayments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `overpayments_refunded_return_count` | FLOAT64 | Number of returns with overpayments refunded, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `overpayments_refunded_amount` | FLOAT64 | Amount of overpayments refunded, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `credited_to_next_year_estimated_tax_return_count` | FLOAT64 | Number of returns with overpayment credited to next year's estimated tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `credited_to_next_year_estimated_tax_amount` | FLOAT64 | Amount of overpayment credited to next year's estimated tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |

## Quirks and traps

- Switched off (enabled: false): a copy-only table; the runner never writes it and the migrated v1 table is not replaced.
- The ZIP is the filer's mailing ZIP, not a ZCTA. It matches 27,641 of 33,120 ZCTAs (98.3 percent of people); small ZIPs are folded into the code `99999`.
- IRS hides cells that would show one filer, so cells do not always add up. Use shares such as credits per return, not raw counts.
- About 150 of the 163 columns keep the IRS line code in their name (for example `a00100`); the meaning of 117 of them could not be confirmed when the columns were renamed. See the names review before using one.
- `zip_kind` marks the state totals (`00000`) and the combined small ZIPs (`99999`); they must be left out of any join to a customer ZIP.
- The old scratch table was loaded with an explicit expiry of 2027-05-31 00:00 UTC. Whether the migrated copy in campaign_raw kept it was not checked here (no table metadata was read). Project rules say none of our tables expires; check the copy's expiry before relying on it.
- This is a clone. Do not mistake it for an independent dated rebuild. External-table dry runs may report zero bytes even when the actual query bills.

## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `tax_year` | 1 | 3 | 0 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `state_abbreviation` | syn_state_abbrev_1 | syn_state_abbrev_2 | syn_state_abbrev_3 |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `zip_kind` | syn_zip_kind_1 | syn_zip_kind_2 | syn_zip_kind_3 |
| `adjusted_gross_income_class_code` | 1 | 3 | 0 |
| `adjusted_gross_income_class_label` | syn_adjusted_gro_1 | syn_adjusted_gro_2 | syn_adjusted_gro_3 |
| `individual_income_tax_return_count` | 12.48 | 3.97 | 0.0 |
| `single_filing_status_return_count` | 12.48 | 3.97 | 0.0 |
| `married_filing_jointly_return_count` | 12.48 | 3.97 | 0.0 |
| `head_of_household_return_count` | 12.48 | 3.97 | 0.0 |
| `electronic_filing_return_count` | 12.48 | 3.97 | 0.0 |
| `computer_prepared_paper_return_count` | 12.48 | 3.97 | 0.0 |
| `prep` | 12.48 | 3.97 | 0.0 |
| `direct_deposit_return_count` | 12.48 | 3.97 | 0.0 |
| `virtual_currency_return_count` | 12.48 | 3.97 | 0.0 |
| `individual_count` | 12.48 | 3.97 | 0.0 |
| `total_volunteer_tax_assistance_return_count` | 12.48 | 3.97 | 0.0 |
| `volunteer_income_tax_assistance_return_count` | 12.48 | 3.97 | 0.0 |
| `tax_counseling_for_older_adults_return_count` | 12.48 | 3.97 | 0.0 |
| `volunteer_tax_assistance_earned_income_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `refund_anticipation_check_return_count` | 12.48 | 3.97 | 0.0 |
| `elderly` | 12.48 | 3.97 | 0.0 |
| `adjusted_gross_income_amount` | 12.48 | 3.97 | 0.0 |
| `total_income_return_count` | 12.48 | 3.97 | 0.0 |
| `total_income_amount` | 12.48 | 3.97 | 0.0 |
| `wages_and_salaries_return_count` | 12.48 | 3.97 | 0.0 |
| `wages_and_salaries_amount` | 12.48 | 3.97 | 0.0 |
| `taxable_interest_return_count` | 12.48 | 3.97 | 0.0 |
| `taxable_interest_amount` | 12.48 | 3.97 | 0.0 |
| `tax_exempt_interest_return_count` | 12.48 | 3.97 | 0.0 |
| `tax_exempt_interest_amount` | 12.48 | 3.97 | 0.0 |
| `ordinary_dividends_return_count` | 12.48 | 3.97 | 0.0 |
| `ordinary_dividends_amount` | 12.48 | 3.97 | 0.0 |
| `qualified_dividends_return_count` | 12.48 | 3.97 | 0.0 |
| `qualified_dividends_amount` | 12.48 | 3.97 | 0.0 |
| `state_and_local_income_tax_refunds_return_count` | 12.48 | 3.97 | 0.0 |
| `state_and_local_income_tax_refunds_amount` | 12.48 | 3.97 | 0.0 |
| `business_income_return_count` | 12.48 | 3.97 | 0.0 |
| `business_income_amount` | 12.48 | 3.97 | 0.0 |
| `net_capital_gain_return_count` | 12.48 | 3.97 | 0.0 |
| `net_capital_gain_amount` | 12.48 | 3.97 | 0.0 |
| `taxable_retirement_account_distributions_return_count` | 12.48 | 3.97 | 0.0 |
| `taxable_retirement_account_distributions_amount` | 12.48 | 3.97 | 0.0 |
| `taxable_pensions_and_annuities_return_count` | 12.48 | 3.97 | 0.0 |
| `taxable_pensions_and_annuities_amount` | 12.48 | 3.97 | 0.0 |
| `farm_return_count` | 12.48 | 3.97 | 0.0 |
| `unemployment_compensation_return_count` | 12.48 | 3.97 | 0.0 |
| `unemployment_compensation_amount` | 12.48 | 3.97 | 0.0 |
| `taxable_social_security_benefits_return_count` | 12.48 | 3.97 | 0.0 |
| `taxable_social_security_benefits_amount` | 12.48 | 3.97 | 0.0 |
| `partnership_and_s_corporation_income_return_count` | 12.48 | 3.97 | 0.0 |
| `partnership_and_s_corporation_income_amount` | 12.48 | 3.97 | 0.0 |
| `rental_and_royalty_net_income_return_count` | 12.48 | 3.97 | 0.0 |
| `rental_and_royalty_net_income_amount` | 12.48 | 3.97 | 0.0 |
| `total_statutory_adjustments_return_count` | 12.48 | 3.97 | 0.0 |
| `total_statutory_adjustments_amount` | 12.48 | 3.97 | 0.0 |
| `educator_expenses_return_count` | 12.48 | 3.97 | 0.0 |
| `educator_expenses_amount` | 12.48 | 3.97 | 0.0 |
| `self_employment_retirement_plans_return_count` | 12.48 | 3.97 | 0.0 |
| `self_employment_retirement_plans_amount` | 12.48 | 3.97 | 0.0 |
| `self_employment_health_insurance_deduction_return_count` | 12.48 | 3.97 | 0.0 |
| `self_employment_health_insurance_deduction_amount` | 12.48 | 3.97 | 0.0 |
| `retirement_account_payments_return_count` | 12.48 | 3.97 | 0.0 |
| `retirement_account_payments_amount` | 12.48 | 3.97 | 0.0 |
| `student_loan_interest_deduction_return_count` | 12.48 | 3.97 | 0.0 |
| `student_loan_interest_deduction_amount` | 12.48 | 3.97 | 0.0 |
| `total_standard_deduction_return_count` | 12.48 | 3.97 | 0.0 |
| `total_standard_deduction_amount` | 12.48 | 3.97 | 0.0 |
| `basic_standard_deduction_return_count` | 12.48 | 3.97 | 0.0 |
| `basic_standard_deduction_amount` | 12.48 | 3.97 | 0.0 |
| `additional_standard_deduction_return_count` | 12.48 | 3.97 | 0.0 |
| `additional_standard_deduction_amount` | 12.48 | 3.97 | 0.0 |
| `itemized_deductions_return_count` | 12.48 | 3.97 | 0.0 |
| `itemized_deductions_amount` | 12.48 | 3.97 | 0.0 |
| `itemized_returns_adjusted_gross_income_amount` | 12.48 | 3.97 | 0.0 |
| `medical_and_dental_expense_deduction_return_count` | 12.48 | 3.97 | 0.0 |
| `medical_and_dental_expense_deduction_amount` | 12.48 | 3.97 | 0.0 |
| `state_and_local_income_taxes_return_count` | 12.48 | 3.97 | 0.0 |
| `state_and_local_income_taxes_amount` | 12.48 | 3.97 | 0.0 |
| `state_and_local_general_sales_tax_return_count` | 12.48 | 3.97 | 0.0 |
| `state_and_local_general_sales_tax_amount` | 12.48 | 3.97 | 0.0 |
| `real_estate_taxes_return_count` | 12.48 | 3.97 | 0.0 |
| `real_estate_taxes_amount` | 12.48 | 3.97 | 0.0 |
| `personal_property_taxes_return_count` | 12.48 | 3.97 | 0.0 |
| `personal_property_taxes_amount` | 12.48 | 3.97 | 0.0 |
| `limited_state_and_local_taxes_return_count` | 12.48 | 3.97 | 0.0 |
| `limited_state_and_local_taxes_amount` | 12.48 | 3.97 | 0.0 |
| `taxes_paid_return_count` | 12.48 | 3.97 | 0.0 |
| `taxes_paid_amount` | 12.48 | 3.97 | 0.0 |
| `mortgage_interest_paid_return_count` | 12.48 | 3.97 | 0.0 |
| `mortgage_interest_paid_amount` | 12.48 | 3.97 | 0.0 |
| `home_mortgage_from_personal_seller_return_count` | 12.48 | 3.97 | 0.0 |
| `home_mortgage_from_personal_seller_amount` | 12.48 | 3.97 | 0.0 |
| `deductible_points_return_count` | 12.48 | 3.97 | 0.0 |
| `deductible_points_amount` | 12.48 | 3.97 | 0.0 |
| `investment_interest_paid_return_count` | 12.48 | 3.97 | 0.0 |
| `investment_interest_paid_amount` | 12.48 | 3.97 | 0.0 |
| `total_charitable_contributions_return_count` | 12.48 | 3.97 | 0.0 |
| `total_charitable_contributions_amount` | 12.48 | 3.97 | 0.0 |
| `other_non_limited_miscellaneous_deductions_return_count` | 12.48 | 3.97 | 0.0 |
| `other_non_limited_miscellaneous_deductions_amount` | 12.48 | 3.97 | 0.0 |
| `qualified_business_income_deduction_return_count` | 12.48 | 3.97 | 0.0 |
| `qualified_business_income_deduction_amount` | 12.48 | 3.97 | 0.0 |
| `taxable_income_return_count` | 12.48 | 3.97 | 0.0 |
| `taxable_income_amount` | 12.48 | 3.97 | 0.0 |
| `income_tax_before_credits_return_count` | 12.48 | 3.97 | 0.0 |
| `income_tax_before_credits_amount` | 12.48 | 3.97 | 0.0 |
| `alternative_minimum_tax_return_count` | 12.48 | 3.97 | 0.0 |
| `alternative_minimum_tax_amount` | 12.48 | 3.97 | 0.0 |
| `excess_advance_premium_tax_credit_repayment_return_count` | 12.48 | 3.97 | 0.0 |
| `excess_advance_premium_tax_credit_repayment_amount` | 12.48 | 3.97 | 0.0 |
| `total_tax_credits_return_count` | 12.48 | 3.97 | 0.0 |
| `total_tax_credits_amount` | 12.48 | 3.97 | 0.0 |
| `foreign_tax_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `foreign_tax_credit_amount` | 12.48 | 3.97 | 0.0 |
| `child_and_dependent_care_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `child_and_dependent_care_credit_amount` | 12.48 | 3.97 | 0.0 |
| `nonrefundable_education_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `nonrefundable_education_credit_amount` | 12.48 | 3.97 | 0.0 |
| `retirement_savings_contribution_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `retirement_savings_contribution_credit_amount` | 12.48 | 3.97 | 0.0 |
| `child_and_other_dependent_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `child_and_other_dependent_credit_amount` | 12.48 | 3.97 | 0.0 |
| `residential_clean_energy_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `residential_clean_energy_credit_amount` | 12.48 | 3.97 | 0.0 |
| `energy_efficient_home_improvement_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `energy_efficient_home_improvement_credit_amount` | 12.48 | 3.97 | 0.0 |
| `self_employment_tax_return_count` | 12.48 | 3.97 | 0.0 |
| `self_employment_tax_amount` | 12.48 | 3.97 | 0.0 |
| `total_premium_tax_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `total_premium_tax_credit_amount` | 12.48 | 3.97 | 0.0 |
| `advance_premium_tax_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `advance_premium_tax_credit_amount` | 12.48 | 3.97 | 0.0 |
| `total_tax_payments_return_count` | 12.48 | 3.97 | 0.0 |
| `total_tax_payments_amount` | 12.48 | 3.97 | 0.0 |
| `earned_income_tax_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `earned_income_tax_credit_amount` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_no_qualifying_children_return_count` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_no_qualifying_children_amount` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_one_qualifying_child_return_count` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_one_qualifying_child_amount` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_two_qualifying_children_return_count` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_two_qualifying_children_amount` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_three_qualifying_children_return_count` | 12.48 | 3.97 | 0.0 |
| `earned_income_credit_three_qualifying_children_amount` | 12.48 | 3.97 | 0.0 |
| `refundable_excess_earned_income_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `refundable_excess_earned_income_credit_amount` | 12.48 | 3.97 | 0.0 |
| `additional_child_tax_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `additional_child_tax_credit_amount` | 12.48 | 3.97 | 0.0 |
| `refundable_education_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `refundable_education_credit_amount` | 12.48 | 3.97 | 0.0 |
| `net_premium_tax_credit_return_count` | 12.48 | 3.97 | 0.0 |
| `net_premium_tax_credit_amount` | 12.48 | 3.97 | 0.0 |
| `income_tax_after_credits_return_count` | 12.48 | 3.97 | 0.0 |
| `income_tax_after_credits_amount` | 12.48 | 3.97 | 0.0 |
| `total_tax_liability_return_count` | 12.48 | 3.97 | 0.0 |
| `total_tax_liability_amount` | 12.48 | 3.97 | 0.0 |
| `additional_medicare_tax_return_count` | 12.48 | 3.97 | 0.0 |
| `additional_medicare_tax_amount` | 12.48 | 3.97 | 0.0 |
| `net_investment_income_tax_return_count` | 12.48 | 3.97 | 0.0 |
| `net_investment_income_tax_amount` | 12.48 | 3.97 | 0.0 |
| `tax_due_at_filing_return_count` | 12.48 | 3.97 | 0.0 |
| `tax_due_at_filing_amount` | 12.48 | 3.97 | 0.0 |
| `total_overpayments_return_count` | 12.48 | 3.97 | 0.0 |
| `total_overpayments_amount` | 12.48 | 3.97 | 0.0 |
| `overpayments_refunded_return_count` | 12.48 | 3.97 | 0.0 |
| `overpayments_refunded_amount` | 12.48 | 3.97 | 0.0 |
| `credited_to_next_year_estimated_tax_return_count` | 12.48 | 3.97 | 0.0 |
| `credited_to_next_year_estimated_tax_amount` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `85f05769-9552-464a-a159-d702c4fdab9b` (dataset metadata query).
- COLUMNS: `e398e130-72ea-4e17-b26b-1fa47af58e75` (dataset metadata query).
- COLUMN_FIELD_PATHS: `cc6d64d2-ad8e-4387-9f32-7d5f78a76914` (dataset metadata query).
- TABLE_OPTIONS: `8e815f6d-5490-4129-b43d-a6499063a866` (dataset metadata query).
- PARTITIONS: `2cd331da-aa3c-4a3e-846e-a10175311df5` (dataset metadata query).
- VIEWS: `5096c1e3-072d-41b4-8618-027d3d0f97ff` (dataset metadata query).
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
