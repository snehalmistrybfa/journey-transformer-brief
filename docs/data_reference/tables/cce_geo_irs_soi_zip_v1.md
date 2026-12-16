# wmt-rev-cdi-prod.persona_labeling_scratch.cce_geo_irs_soi_zip_v1

- **Logical names:** No logical alias found.
- **Layer/status:** — / —; BigQuery: **Unknown; not checked**.
- **What a row means:** —
- **Declared grain:** —. This is not a uniqueness test.
- **Partition / cluster:** — / —.
- **Coverage:** no date column to no date column, static table, written once (see Created date). Gaps: not applicable.
- **Known lag:** unknown days per spec; not a measured freshness guarantee.
- **Rows and size:** 166,732 rows, 216.5 MB logical bytes (`__TABLES__`, job 444dc815-651e-41f1-899a-a6c7cd493755, read 2026-12-16).
- **Spec:** None matched.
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
| Known lag | not set in a spec |
| known_from | not set (no spec) |
| Created in BigQuery | 2026-12-03 |
| Last changed in BigQuery | 2026-12-12 |
| Evidence | table metadata |

## Lineage

- Downstream: [wmt-rev-cdi-prod.campaign_raw.geo_irs_soi_zip_v1](geo_irs_soi_zip_v1.md).

## Columns

Schema source: BigQuery INFORMATION_SCHEMA.COLUMNS (job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410). Null share and distinct counts come from the earlier profile run where one exists (see `profile_data/profile_aggregates.tsv`); "not profiled" means no value query was run.

| Name | Type | Description | Null share | Distinct | Range or top values | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `tax_year` | INT64 | Tax year | not profiled | not profiled | — | nullable |
| `state_fips` | STRING | State fips | not profiled | not profiled | — | nullable |
| `state_abbr` | STRING | This holds the two-letter abbreviation for the state associated with the ZIP code. | not profiled | not profiled | — | nullable |
| `zip` | STRING | Zip | not profiled | not profiled | — | nullable |
| `zip_kind` | STRING | Zip kind | not profiled | not profiled | — | nullable |
| `agi_stub` | INT64 | This identifies the adjusted gross income size class for the tax returns in the ZIP area. | not profiled | not profiled | — | nullable |
| `agi_stub_label` | STRING | This gives the label for the adjusted gross income size class for the tax returns in the ZIP area. | not profiled | not profiled | — | nullable |
| `n1` | FLOAT64 | This is the number of individual income tax returns for the ZIP code and income class in tax year 2023. | not profiled | not profiled | — | nullable |
| `mars1` | FLOAT64 | This counts tax returns with single filing status for the ZIP code and income class. | not profiled | not profiled | — | nullable |
| `mars2` | FLOAT64 | The number of returns filed jointly by married filers for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `mars4` | FLOAT64 | The number of returns filed as head of household for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `elf` | FLOAT64 | Counts tax returns filed electronically for the zip area and income class. | not profiled | not profiled | — | nullable |
| `cprep` | FLOAT64 | Number of computer-prepared paper returns, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `prep` | FLOAT64 | Prep | not profiled | not profiled | — | nullable |
| `dir_dep` | FLOAT64 | The number of returns with a direct deposit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `vrtcrind` | FLOAT64 | Number of returns that checked the virtual currency question, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n2` | FLOAT64 | The number of individuals represented on returns for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `total_vita` | FLOAT64 | The total number of returns prepared through volunteer tax assistance for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `vita` | FLOAT64 | Counts tax returns associated with Volunteer Income Tax Assistance in the ZIP area and tax year. | not profiled | not profiled | — | nullable |
| `tce` | FLOAT64 | The number of returns prepared through Tax Counseling for the Elderly for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `vita_eic` | FLOAT64 | The number of volunteer income tax assistance returns that claimed the earned income credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `rac` | FLOAT64 | Number of refund anticipation check returns, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `elderly` | FLOAT64 | Elderly | not profiled | not profiled | — | nullable |
| `a00100` | FLOAT64 | The total amount of adjusted gross income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n02650` | FLOAT64 | The number of returns reporting total income for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a02650` | FLOAT64 | The total amount of total income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n00200` | FLOAT64 | The number of returns reporting wages and salaries for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a00200` | FLOAT64 | The total amount of wages and salaries in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n00300` | FLOAT64 | This counts tax returns reporting taxable interest for the specified ZIP Code, tax year, and income class. | not profiled | not profiled | — | nullable |
| `a00300` | FLOAT64 | The total amount of taxable interest in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n00400` | FLOAT64 | Number of returns with tax-exempt interest, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a00400` | FLOAT64 | Amount of tax-exempt interest, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n00600` | FLOAT64 | The number of returns reporting ordinary dividends for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a00600` | FLOAT64 | The total amount of ordinary dividends in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n00650` | FLOAT64 | Number of returns with qualified dividends, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a00650` | FLOAT64 | Amount of qualified dividends, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n00700` | FLOAT64 | Number of returns with state and local income tax refunds, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a00700` | FLOAT64 | Amount of state and local income tax refunds, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n00900` | FLOAT64 | The number of returns reporting business income for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a00900` | FLOAT64 | The total amount of business income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n01000` | FLOAT64 | The number of returns reporting net capital gain for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a01000` | FLOAT64 | The total amount of net capital gain in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n01400` | FLOAT64 | Number of returns with taxable individual retirement arrangement (IRA) distributions, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a01400` | FLOAT64 | Amount of taxable individual retirement arrangement (IRA) distributions, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n01700` | FLOAT64 | Number of returns with taxable pensions and annuities, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a01700` | FLOAT64 | Amount of taxable pensions and annuities, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `schf` | FLOAT64 | The number of returns reporting farm activity on Schedule F for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n02300` | FLOAT64 | The number of returns reporting unemployment compensation for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a02300` | FLOAT64 | The total amount of unemployment compensation in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n02500` | FLOAT64 | The number of returns reporting taxable social security benefits for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a02500` | FLOAT64 | The total amount of taxable social security benefits in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n26270` | FLOAT64 | The number of returns reporting partnership and s corporation income for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a26270` | FLOAT64 | The total amount of partnership and s corporation income in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n25870` | FLOAT64 | Number of returns with total rental and royalty net income (less loss), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a25870` | FLOAT64 | Amount of total rental and royalty net income (less loss), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n02900` | FLOAT64 | Number of returns with total statutory adjustments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a02900` | FLOAT64 | Amount of total statutory adjustments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n03220` | FLOAT64 | Number of returns with educator expenses, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a03220` | FLOAT64 | Amount of educator expenses, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n03300` | FLOAT64 | Number of returns with self-employment retirement plans, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a03300` | FLOAT64 | Amount of self-employment retirement plans, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n03270` | FLOAT64 | Number of returns with self-employment health insurance deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a03270` | FLOAT64 | Amount of self-employment health insurance deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n03150` | FLOAT64 | Number of returns with individual retirement arrangement (IRA) payments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a03150` | FLOAT64 | Amount of individual retirement arrangement (IRA) payments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n03210` | FLOAT64 | Number of returns with student loan interest deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a03210` | FLOAT64 | Amount of student loan interest deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n04450` | FLOAT64 | Number of returns with total standard deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a04450` | FLOAT64 | Amount of total standard deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n04100` | FLOAT64 | Number of returns with basic standard deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a04100` | FLOAT64 | Amount of basic standard deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n04200` | FLOAT64 | Number of returns with additional standard deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a04200` | FLOAT64 | Amount of additional standard deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n04470` | FLOAT64 | The number of returns reporting itemized deductions for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a04470` | FLOAT64 | The total amount of itemized deductions in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a00101` | FLOAT64 | Amount of adjusted gross income of returns with itemized deductions (not in the 2023 field list; wording from the 2018-2022 IRS ZIP code documentation), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n17000` | FLOAT64 | Number of returns with total medical and dental expense deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a17000` | FLOAT64 | Amount of total medical and dental expense deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n18425` | FLOAT64 | Number of returns with state and local income taxes (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a18425` | FLOAT64 | Amount of state and local income taxes (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n18450` | FLOAT64 | Number of returns with state and local general sales tax (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a18450` | FLOAT64 | Amount of state and local general sales tax (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n18500` | FLOAT64 | The number of returns reporting real estate taxes for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a18500` | FLOAT64 | The total amount of real estate taxes in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n18800` | FLOAT64 | Number of returns with personal property taxes (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a18800` | FLOAT64 | Amount of personal property taxes (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n18460` | FLOAT64 | Number of returns with limited state and local taxes (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a18460` | FLOAT64 | Amount of limited state and local taxes (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n18300` | FLOAT64 | Number of returns with taxes paid (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a18300` | FLOAT64 | Amount of taxes paid (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n19300` | FLOAT64 | Number of returns with mortgage interest paid (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a19300` | FLOAT64 | Amount of mortgage interest paid (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n19500` | FLOAT64 | Number of returns with home mortgage interest paid to a personal seller (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a19500` | FLOAT64 | Amount of home mortgage interest paid to a personal seller (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n19530` | FLOAT64 | Number of returns with deductible mortgage points (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a19530` | FLOAT64 | Amount of deductible mortgage points (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n19570` | FLOAT64 | Number of returns with investment interest paid (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a19570` | FLOAT64 | Amount of investment interest paid (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n19700` | FLOAT64 | Number of returns with total charitable contributions (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a19700` | FLOAT64 | Amount of total charitable contributions (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n20950` | FLOAT64 | Number of returns with other non-limited miscellaneous deductions (itemized), for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a20950` | FLOAT64 | Amount of other non-limited miscellaneous deductions (itemized), in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n04475` | FLOAT64 | Number of returns with qualified business income deduction, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a04475` | FLOAT64 | Amount of qualified business income deduction, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n04800` | FLOAT64 | Number of returns with taxable income, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a04800` | FLOAT64 | Amount of taxable income, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n05800` | FLOAT64 | Number of returns with income tax before credits, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a05800` | FLOAT64 | Amount of income tax before credits, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n09600` | FLOAT64 | Number of returns with alternative minimum tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a09600` | FLOAT64 | Amount of alternative minimum tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n05780` | FLOAT64 | Number of returns with excess advance premium tax credit repayment, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a05780` | FLOAT64 | Amount of excess advance premium tax credit repayment, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n07100` | FLOAT64 | Number of returns with total tax credits, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a07100` | FLOAT64 | Amount of total tax credits, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n07300` | FLOAT64 | Number of returns with foreign tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a07300` | FLOAT64 | Amount of foreign tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n07180` | FLOAT64 | Number of returns with child and dependent care credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a07180` | FLOAT64 | Amount of child and dependent care credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n07230` | FLOAT64 | Number of returns with nonrefundable education credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a07230` | FLOAT64 | Amount of nonrefundable education credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n07240` | FLOAT64 | Number of returns with retirement savings contribution credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a07240` | FLOAT64 | Amount of retirement savings contribution credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n07225` | FLOAT64 | The number of returns reporting child and other dependent credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a07225` | FLOAT64 | The total amount of child and other dependent credit in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n07262` | FLOAT64 | Number of returns with residential clean energy tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a07262` | FLOAT64 | Amount of residential clean energy tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n07265` | FLOAT64 | Number of returns with energy efficient home improvement tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a07265` | FLOAT64 | Amount of energy efficient home improvement tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n09400` | FLOAT64 | Number of returns with self-employment tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a09400` | FLOAT64 | Amount of self-employment tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n85770` | FLOAT64 | Number of returns with total premium tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a85770` | FLOAT64 | Amount of total premium tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n85775` | FLOAT64 | Number of returns with advance premium tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a85775` | FLOAT64 | Amount of advance premium tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n10600` | FLOAT64 | Number of returns with total tax payments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a10600` | FLOAT64 | Amount of total tax payments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n59660` | FLOAT64 | The number of returns reporting earned income tax credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a59660` | FLOAT64 | The total amount of earned income tax credit in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n59661` | FLOAT64 | Number of returns with earned income credit with no qualifying children, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a59661` | FLOAT64 | Amount of earned income credit with no qualifying children, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n59662` | FLOAT64 | Number of returns with earned income credit with one qualifying child, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a59662` | FLOAT64 | Amount of earned income credit with one qualifying child, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n59663` | FLOAT64 | Number of returns with earned income credit with two qualifying children, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a59663` | FLOAT64 | Amount of earned income credit with two qualifying children, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n59664` | FLOAT64 | Number of returns with earned income credit with three qualifying children, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a59664` | FLOAT64 | Amount of earned income credit with three qualifying children, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n59720` | FLOAT64 | Number of returns with excess (refundable) earned income credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a59720` | FLOAT64 | Amount of excess (refundable) earned income credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n11070` | FLOAT64 | The number of returns reporting additional child tax credit for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `a11070` | FLOAT64 | The total amount of additional child tax credit in thousands of dollars for this ZIP reporting group and income bracket for tax year 2023. | not profiled | not profiled | — | nullable |
| `n10960` | FLOAT64 | Number of returns with refundable education credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a10960` | FLOAT64 | Amount of refundable education credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n11560` | FLOAT64 | Number of returns with net premium tax credit, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a11560` | FLOAT64 | Amount of net premium tax credit, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n06500` | FLOAT64 | Number of returns with income tax after credits, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a06500` | FLOAT64 | Amount of income tax after credits, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n10300` | FLOAT64 | Number of returns with total tax liability, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a10300` | FLOAT64 | Amount of total tax liability, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n85530` | FLOAT64 | Number of returns with additional Medicare tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a85530` | FLOAT64 | Amount of additional Medicare tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n85300` | FLOAT64 | Number of returns with net investment income tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a85300` | FLOAT64 | Amount of net investment income tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n11901` | FLOAT64 | Number of returns with tax due at time of filing, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a11901` | FLOAT64 | Amount of tax due at time of filing, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n11900` | FLOAT64 | Number of returns with total overpayments, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a11900` | FLOAT64 | Amount of total overpayments, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n11902` | FLOAT64 | Number of returns with overpayments refunded, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a11902` | FLOAT64 | Amount of overpayments refunded, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `n12000` | FLOAT64 | Number of returns with overpayment credited to next year's estimated tax, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |
| `a12000` | FLOAT64 | Amount of overpayment credited to next year's estimated tax, in thousands of dollars, for this ZIP code (or state total) and income class. | not profiled | not profiled | — | nullable |

## Quirks and traps


## Synthetic examples

**SYNTHETIC: made-up values, not real rows.** They only show the shape: types, date range, and the value mix of enum columns. Ids are fake (`SYN-...`).

| Column | Synthetic row 1 | Synthetic row 2 | Synthetic row 3 |
| --- | --- | --- | --- |
| `tax_year` | 1 | 3 | 0 |
| `state_fips` | syn_state_fips_1 | syn_state_fips_2 | syn_state_fips_3 |
| `state_abbr` | syn_state_abbr_1 | syn_state_abbr_2 | syn_state_abbr_3 |
| `zip` | syn_zip_1 | syn_zip_2 | syn_zip_3 |
| `zip_kind` | syn_zip_kind_1 | syn_zip_kind_2 | syn_zip_kind_3 |
| `agi_stub` | 1 | 3 | 0 |
| `agi_stub_label` | syn_agi_stub_lab_1 | syn_agi_stub_lab_2 | syn_agi_stub_lab_3 |
| `n1` | 12.48 | 3.97 | 0.0 |
| `mars1` | 12.48 | 3.97 | 0.0 |
| `mars2` | 12.48 | 3.97 | 0.0 |
| `mars4` | 12.48 | 3.97 | 0.0 |
| `elf` | 12.48 | 3.97 | 0.0 |
| `cprep` | 12.48 | 3.97 | 0.0 |
| `prep` | 12.48 | 3.97 | 0.0 |
| `dir_dep` | 12.48 | 3.97 | 0.0 |
| `vrtcrind` | 12.48 | 3.97 | 0.0 |
| `n2` | 12.48 | 3.97 | 0.0 |
| `total_vita` | 12.48 | 3.97 | 0.0 |
| `vita` | 12.48 | 3.97 | 0.0 |
| `tce` | 12.48 | 3.97 | 0.0 |
| `vita_eic` | 12.48 | 3.97 | 0.0 |
| `rac` | 12.48 | 3.97 | 0.0 |
| `elderly` | 12.48 | 3.97 | 0.0 |
| `a00100` | 12.48 | 3.97 | 0.0 |
| `n02650` | 12.48 | 3.97 | 0.0 |
| `a02650` | 12.48 | 3.97 | 0.0 |
| `n00200` | 12.48 | 3.97 | 0.0 |
| `a00200` | 12.48 | 3.97 | 0.0 |
| `n00300` | 12.48 | 3.97 | 0.0 |
| `a00300` | 12.48 | 3.97 | 0.0 |
| `n00400` | 12.48 | 3.97 | 0.0 |
| `a00400` | 12.48 | 3.97 | 0.0 |
| `n00600` | 12.48 | 3.97 | 0.0 |
| `a00600` | 12.48 | 3.97 | 0.0 |
| `n00650` | 12.48 | 3.97 | 0.0 |
| `a00650` | 12.48 | 3.97 | 0.0 |
| `n00700` | 12.48 | 3.97 | 0.0 |
| `a00700` | 12.48 | 3.97 | 0.0 |
| `n00900` | 12.48 | 3.97 | 0.0 |
| `a00900` | 12.48 | 3.97 | 0.0 |
| `n01000` | 12.48 | 3.97 | 0.0 |
| `a01000` | 12.48 | 3.97 | 0.0 |
| `n01400` | 12.48 | 3.97 | 0.0 |
| `a01400` | 12.48 | 3.97 | 0.0 |
| `n01700` | 12.48 | 3.97 | 0.0 |
| `a01700` | 12.48 | 3.97 | 0.0 |
| `schf` | 12.48 | 3.97 | 0.0 |
| `n02300` | 12.48 | 3.97 | 0.0 |
| `a02300` | 12.48 | 3.97 | 0.0 |
| `n02500` | 12.48 | 3.97 | 0.0 |
| `a02500` | 12.48 | 3.97 | 0.0 |
| `n26270` | 12.48 | 3.97 | 0.0 |
| `a26270` | 12.48 | 3.97 | 0.0 |
| `n25870` | 12.48 | 3.97 | 0.0 |
| `a25870` | 12.48 | 3.97 | 0.0 |
| `n02900` | 12.48 | 3.97 | 0.0 |
| `a02900` | 12.48 | 3.97 | 0.0 |
| `n03220` | 12.48 | 3.97 | 0.0 |
| `a03220` | 12.48 | 3.97 | 0.0 |
| `n03300` | 12.48 | 3.97 | 0.0 |
| `a03300` | 12.48 | 3.97 | 0.0 |
| `n03270` | 12.48 | 3.97 | 0.0 |
| `a03270` | 12.48 | 3.97 | 0.0 |
| `n03150` | 12.48 | 3.97 | 0.0 |
| `a03150` | 12.48 | 3.97 | 0.0 |
| `n03210` | 12.48 | 3.97 | 0.0 |
| `a03210` | 12.48 | 3.97 | 0.0 |
| `n04450` | 12.48 | 3.97 | 0.0 |
| `a04450` | 12.48 | 3.97 | 0.0 |
| `n04100` | 12.48 | 3.97 | 0.0 |
| `a04100` | 12.48 | 3.97 | 0.0 |
| `n04200` | 12.48 | 3.97 | 0.0 |
| `a04200` | 12.48 | 3.97 | 0.0 |
| `n04470` | 12.48 | 3.97 | 0.0 |
| `a04470` | 12.48 | 3.97 | 0.0 |
| `a00101` | 12.48 | 3.97 | 0.0 |
| `n17000` | 12.48 | 3.97 | 0.0 |
| `a17000` | 12.48 | 3.97 | 0.0 |
| `n18425` | 12.48 | 3.97 | 0.0 |
| `a18425` | 12.48 | 3.97 | 0.0 |
| `n18450` | 12.48 | 3.97 | 0.0 |
| `a18450` | 12.48 | 3.97 | 0.0 |
| `n18500` | 12.48 | 3.97 | 0.0 |
| `a18500` | 12.48 | 3.97 | 0.0 |
| `n18800` | 12.48 | 3.97 | 0.0 |
| `a18800` | 12.48 | 3.97 | 0.0 |
| `n18460` | 12.48 | 3.97 | 0.0 |
| `a18460` | 12.48 | 3.97 | 0.0 |
| `n18300` | 12.48 | 3.97 | 0.0 |
| `a18300` | 12.48 | 3.97 | 0.0 |
| `n19300` | 12.48 | 3.97 | 0.0 |
| `a19300` | 12.48 | 3.97 | 0.0 |
| `n19500` | 12.48 | 3.97 | 0.0 |
| `a19500` | 12.48 | 3.97 | 0.0 |
| `n19530` | 12.48 | 3.97 | 0.0 |
| `a19530` | 12.48 | 3.97 | 0.0 |
| `n19570` | 12.48 | 3.97 | 0.0 |
| `a19570` | 12.48 | 3.97 | 0.0 |
| `n19700` | 12.48 | 3.97 | 0.0 |
| `a19700` | 12.48 | 3.97 | 0.0 |
| `n20950` | 12.48 | 3.97 | 0.0 |
| `a20950` | 12.48 | 3.97 | 0.0 |
| `n04475` | 12.48 | 3.97 | 0.0 |
| `a04475` | 12.48 | 3.97 | 0.0 |
| `n04800` | 12.48 | 3.97 | 0.0 |
| `a04800` | 12.48 | 3.97 | 0.0 |
| `n05800` | 12.48 | 3.97 | 0.0 |
| `a05800` | 12.48 | 3.97 | 0.0 |
| `n09600` | 12.48 | 3.97 | 0.0 |
| `a09600` | 12.48 | 3.97 | 0.0 |
| `n05780` | 12.48 | 3.97 | 0.0 |
| `a05780` | 12.48 | 3.97 | 0.0 |
| `n07100` | 12.48 | 3.97 | 0.0 |
| `a07100` | 12.48 | 3.97 | 0.0 |
| `n07300` | 12.48 | 3.97 | 0.0 |
| `a07300` | 12.48 | 3.97 | 0.0 |
| `n07180` | 12.48 | 3.97 | 0.0 |
| `a07180` | 12.48 | 3.97 | 0.0 |
| `n07230` | 12.48 | 3.97 | 0.0 |
| `a07230` | 12.48 | 3.97 | 0.0 |
| `n07240` | 12.48 | 3.97 | 0.0 |
| `a07240` | 12.48 | 3.97 | 0.0 |
| `n07225` | 12.48 | 3.97 | 0.0 |
| `a07225` | 12.48 | 3.97 | 0.0 |
| `n07262` | 12.48 | 3.97 | 0.0 |
| `a07262` | 12.48 | 3.97 | 0.0 |
| `n07265` | 12.48 | 3.97 | 0.0 |
| `a07265` | 12.48 | 3.97 | 0.0 |
| `n09400` | 12.48 | 3.97 | 0.0 |
| `a09400` | 12.48 | 3.97 | 0.0 |
| `n85770` | 12.48 | 3.97 | 0.0 |
| `a85770` | 12.48 | 3.97 | 0.0 |
| `n85775` | 12.48 | 3.97 | 0.0 |
| `a85775` | 12.48 | 3.97 | 0.0 |
| `n10600` | 12.48 | 3.97 | 0.0 |
| `a10600` | 12.48 | 3.97 | 0.0 |
| `n59660` | 12.48 | 3.97 | 0.0 |
| `a59660` | 12.48 | 3.97 | 0.0 |
| `n59661` | 12.48 | 3.97 | 0.0 |
| `a59661` | 12.48 | 3.97 | 0.0 |
| `n59662` | 12.48 | 3.97 | 0.0 |
| `a59662` | 12.48 | 3.97 | 0.0 |
| `n59663` | 12.48 | 3.97 | 0.0 |
| `a59663` | 12.48 | 3.97 | 0.0 |
| `n59664` | 12.48 | 3.97 | 0.0 |
| `a59664` | 12.48 | 3.97 | 0.0 |
| `n59720` | 12.48 | 3.97 | 0.0 |
| `a59720` | 12.48 | 3.97 | 0.0 |
| `n11070` | 12.48 | 3.97 | 0.0 |
| `a11070` | 12.48 | 3.97 | 0.0 |
| `n10960` | 12.48 | 3.97 | 0.0 |
| `a10960` | 12.48 | 3.97 | 0.0 |
| `n11560` | 12.48 | 3.97 | 0.0 |
| `a11560` | 12.48 | 3.97 | 0.0 |
| `n06500` | 12.48 | 3.97 | 0.0 |
| `a06500` | 12.48 | 3.97 | 0.0 |
| `n10300` | 12.48 | 3.97 | 0.0 |
| `a10300` | 12.48 | 3.97 | 0.0 |
| `n85530` | 12.48 | 3.97 | 0.0 |
| `a85530` | 12.48 | 3.97 | 0.0 |
| `n85300` | 12.48 | 3.97 | 0.0 |
| `a85300` | 12.48 | 3.97 | 0.0 |
| `n11901` | 12.48 | 3.97 | 0.0 |
| `a11901` | 12.48 | 3.97 | 0.0 |
| `n11900` | 12.48 | 3.97 | 0.0 |
| `a11900` | 12.48 | 3.97 | 0.0 |
| `n11902` | 12.48 | 3.97 | 0.0 |
| `a11902` | 12.48 | 3.97 | 0.0 |
| `n12000` | 12.48 | 3.97 | 0.0 |
| `a12000` | 12.48 | 3.97 | 0.0 |

## Evidence

- TABLES: `53c20673-5f52-4102-be31-dfa9978fb3ab` (dataset metadata query).
- COLUMNS: `ab39b48f-ec9b-4ddc-934e-d32be7f163fc` (dataset metadata query).
- COLUMN_FIELD_PATHS: `b0f5b017-5b37-4dab-9cf8-35f60c13d479` (dataset metadata query).
- TABLE_OPTIONS: `ea3f37c6-3f9a-4ab3-92a5-3684662d06ce` (dataset metadata query).
- PARTITIONS: `2fcf07ef-538b-48b8-80e6-dd1c1485e50c` (dataset metadata query).
- VIEWS: `58bea679-7087-4bf1-97bb-b2b8f777ed73` (dataset metadata query).
- Prior observation: `jv_inputplan/physical_inventory.tsv`, `followup_physical_inventory.tsv`, and the corresponding `jv_inputplan/billing.tsv`, if covered there.
- Schema and dates refresh 2026-12-16 (worker dataref02): columns job 7b87e4a3-26ac-4f6a-aa5f-86e43373d410; table sizes job 444dc815-651e-41f1-899a-a6c7cd493755; partition lists 02099e30-80fd-4346-b9e7-402c569bc6b7, 09fad5c5-7605-469b-ac1c-5fa88d0185c4, 1193fac4-8762-48b4-bbd8-f68d7f8264b7 and others in profile_data/billing.tsv.
