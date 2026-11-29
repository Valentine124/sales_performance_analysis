# Sales Performance Analysis

A SQL-led exploratory analysis of the **Sample - Superstore** dataset, focused on sales, profit, product demand, regional performance, and data quality. The project documents a repeatable path from a raw transaction file to quality checks and business-oriented questions that can be explored in a BI dashboard.

> **Project status:** SQL analysis and written data-quality documentation are present. The `powerbi/` and `screenshots/` directories currently contain no project artifacts, so this repository does not yet include a publishable dashboard or dashboard screenshots.

## Business context

Sales totals alone can conceal unprofitable transactions. This analysis is intended to help a sales or operations team understand where revenue and profit are generated, how performance varies by time and geography, which products sell most, and where discounting or loss-making activity merits closer review.

### Objectives

- Assess revenue and profitability patterns across time, product categories, sub-categories, and regions.
- Identify loss-making transactions and categories that account for many losses.
- Review the dataset for missing, duplicated, malformed, or inconsistent records before drawing conclusions.
- Provide a foundation for a Power BI sales performance dashboard.

### Questions to investigate

- Which category generates the most revenue? Which generates the most profit?
- Which region has the highest sales and which has the highest profit?
- Which products and sub-categories generate losses?
- How do monthly sales and profit change over time?
- How are discount levels associated with profit and profit margin?
- Which products have the greatest quantity sold?

These are analytical questions, not causal claims. In particular, an observed relationship between discount and profit does not by itself establish that discounts caused a loss; product mix, order size, and other factors may also matter.

## Key performance indicators

The project requirements identify these KPIs for analysis or dashboarding:

| KPI | Definition to use |
| --- | --- |
| Total Sales | Sum of transaction-level `Sales` |
| Total Profit | Sum of transaction-level `Profit` |
| Profit Margin | Total Profit divided by Total Sales; define handling for zero sales in the BI measure |
| Total Orders | Distinct count of `Order ID` (an order can contain multiple product lines) |
| Total Customers | Distinct count of `Customer ID` |
| Average Order Value | Total Sales divided by distinct orders |
| Quantity Sold | Sum of `Quantity` |

Use consistent aggregation rules across SQL and Power BI. In particular, count distinct orders rather than rows when reporting orders, and calculate the overall profit margin as total profit divided by total sales rather than averaging row-level margins.

## Dataset

- **Source file:** [`data/raw/Sample - Superstore.csv`](data/raw/Sample%20-%20Superstore.csv)
- **Dataset:** Sample - Superstore
- **Grain:** one row per order line / product transaction (not one row per order)
- **Documented size:** 9,994 rows and 21 columns
- **Database table used by the SQL:** `public.staging_sales`
- **Database:** `sales_analytics_db`
- **Date range and currency:** not explicitly documented in the current project materials; confirm from the loaded data before publishing dashboard labels or conclusions.

The CSV includes identifiers, order and shipping dates, customer and geographic attributes, product hierarchy, sales, quantity, discount, and profit. See the [data dictionary](reports/data_dictionary.md) for field descriptions.

### Field overview

| Field group | Columns |
| --- | --- |
| Record and order | `Row ID`, `Order ID`, `Order Date`, `Ship Date`, `Ship Mode` |
| Customer | `Customer ID`, `Customer Name`, `Segment` |
| Geography | `Country`, `City`, `State`, `Postal Code`, `Region` |
| Product | `Product ID`, `Category`, `Sub-Category`, `Product Name` |
| Measures | `Sales`, `Quantity`, `Discount`, `Profit` |

Treat `Row ID` as a source row identifier, not an order count. Keep identifiers such as `Order ID`, `Customer ID`, and `Product ID` as text. Postal codes are identifiers as well; preserve leading zeroes if present. Parse dates explicitly as month/day/year, and cast the four measure columns to suitable numeric types.

## Repository layout

```text
.
├── data/
│   └── raw/
│       └── Sample - Superstore.csv
├── powerbi/                 # Reserved for the Power BI report; currently empty
├── reports/
│   ├── data_dictionary.md
│   └── data_quality_report.md
├── screenshots/             # Reserved for dashboard images; currently empty
├── sql/
│   ├── create_staging_table.sql
│   ├── discoveries.sql
│   ├── duplicates.sql
│   ├── highest_product_sub_category.sql
│   ├── invalid_sales.sql
│   ├── loss_category_count.sql
│   ├── missing_values.sql
│   ├── negative_profit.sql
│   ├── proper_date_check.sql
│   └── validate_date_format.sql
├── requirements.md
└── README.md
```

## Tools and implementation

A PostgreSQL database is expected for running the SQL. Python requirements are not currently specified; `requirements.md` contains the business objectives, KPIs, and questions rather than package dependencies.

### Suggested local workflow

1. Create the PostgreSQL database `sales_analytics_db`.
2. Run `sql/create_staging_table.sql` to create `public.staging_sales`, then import the CSV while preserving the original values. PostgreSQL `COPY` can load a local file when the database server can access that path; `psql`'s `\\copy` is often more convenient for a client-side file.
3. Map source column names to the snake_case names expected by the SQL files. Keep identifiers as text, parse dates as dates, and cast `sales`, `quantity`, `discount`, and `profit` to numeric types after validation.
4. Run the quality checks in `sql/` and review [`reports/data_quality_report.md`](reports/data_quality_report.md). Resolve or explicitly document the repeated transaction before using row-level totals.
5. Run the exploratory queries and compare results against the definitions above.
6. Build the dashboard in Power BI using a documented semantic model and add the `.pbix` and any intended screenshots to the reserved directories.

Do not use the SQL checks as a substitute for safe ingestion: several queries cast text to numeric or date types, so malformed values can cause errors. Validate raw values first, then cast in a controlled transformation.

## Analysis files

| File | Purpose |
| --- | --- |
| `sql/missing_values.sql` | Counts null or blank values across the expected fields |
| `sql/duplicates.sql` | Finds exact duplicate transaction rows based on the listed business fields |
| `sql/negative_profit.sql` | Counts rows where numeric profit is negative |
| `sql/loss_category_count.sql` | Counts negative-profit rows by category |
| `sql/invalid_sales.sql` | Counts null, blank, and non-numeric sales values |
| `sql/validate_date_format.sql` | Checks whether date strings round-trip in the expected month/day/year style |
| `sql/proper_date_check.sql` | Intended to check shipping dates against order dates; review the predicate before relying on the result |
| `sql/discoveries.sql` | Sums profit by region and sorts descending |
| `sql/highest_product_sub_category.sql` | Sums quantity by sub-category and sorts descending |
| `sql/create_staging_table.sql` | Creates the public.staging_sales staging table using the expected snake_case column names |

## Current data-quality findings

The [data-quality report](reports/data_quality_report.md) documents these results for the analyzed load:

- 9,994 records and 21 fields.
- No missing values reported across the fields checked.
- No fully duplicated rows reported, but one repeated transaction record was identified (Row IDs 3406 and 3407).
- 1,871 negative-profit rows; these are retained as valid business outcomes rather than treated as invalid data.
- No invalid or missing sales values were reported.
- Dates were reported in month/day/year format, with no invalid dates or shipping dates before order dates.
- Office Supplies had 886 loss-making rows, Furniture 714, and Technology 271.
- The West region had the highest reported profit ($108,418.4489), followed by East ($91,522.7800).
- Binders had the highest reported quantity (5,974), followed by Paper (5,178).

These figures are transcribed from the existing report and have not been independently re-run here. The report's duplicate statement should be interpreted carefully: an exact duplicate according to the columns in `duplicates.sql` is distinct from a repeated transaction identifier, and the SQL grouping does not include `Row ID`. Confirm the business meaning of the repeated records before removing anything. Also note that `proper_date_check.sql` currently joins its regular-expression checks with `AND`; this can miss violations and should be corrected to test malformed dates safely and to compare valid parsed dates before treating its output as evidence.

## Data quality and interpretation notes

- **Duplicates:** A repeated line may be a legitimate repeated purchase, a duplicated source row, or a reused identifier. Investigate source context before deduplication. Avoid deleting rows solely because measures and descriptive attributes match.
- **Negative profit:** Negative profit is a meaningful outcome for this analysis. Retain it and segment it to locate areas for investigation.
- **Discount analysis:** Check the distribution of discounts and profit by category, product, and order size. The association is descriptive unless a causal design is introduced.
- **Date checks:** Parse dates using an explicit format and confirm that `Ship Date` is on or after `Order Date`. Avoid evaluating a cast on malformed strings before filtering or safely parsing them.
- **Numerics:** Validate strings before casting. Keep precision appropriate for currency and compute ratios from aggregated sums.
- **Scope:** Results describe the records in this sample dataset and should not be generalized to a different time period, market, or retailer without additional evidence.

## Recommended next steps

1. Correct and rerun the date-order validation; record the exact query and results in the report.
2. Trace the repeated transaction (Row IDs 3406 and 3407) and document the keep/remove decision with a reproducible rule.
3. Add a schema and import procedure so another analyst can reproduce the `staging_sales` table.
4. Add analysis queries for sales, profit, margin, order value, and monthly trends using the agreed KPI definitions.
5. Examine discount-profit patterns with appropriate controls and clear caveats.
6. Build the Power BI report, document its measures and filters, and add screenshots to `screenshots/`.
7. Refresh the data-quality report from query outputs so results remain consistent with the current dataset and SQL.

## Reproducibility

The repository includes a PostgreSQL staging-table definition, but no CSV import command, package lockfile, or Power BI file. Create the database `sales_analytics_db`, run `sql/create_staging_table.sql`, load the CSV into `public.staging_sales`, and validate/cast the staged text values before executing analysis queries. Do not commit credentials or local environment files; `.env` files are excluded by `.gitignore`.

## License and data use

No project license or dataset redistribution terms are documented in this repository. Confirm the applicable terms for the source dataset before redistributing the data or presenting this project as licensed for reuse.


