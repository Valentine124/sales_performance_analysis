# Data Dictionary

## Dataset overview

The Sample - Superstore file contains order-line-level sales records. Each row represents a product line associated with an order; an `Order ID` can therefore appear on multiple rows. The source CSV has 21 columns. The PostgreSQL staging table, `public.staging_sales`, stores 20 analysis fields and currently omits the source `Row ID` column.

The data types below describe the intended analytical meaning of each field. In `public.staging_sales`, source values are initially stored as `TEXT`; dates and measures should be validated and cast to suitable types in a curated layer before analysis.

## Field definitions

| Field | Analytical data type | Description |
| --- | --- | --- |
| `Row ID` | Integer | Source row identifier. It identifies a record in the supplied file and should not be used as an order count. This field is present in the CSV but not in the current staging-table definition. |
| `Order ID` | Text | Identifier for a customer order. It repeats when an order contains multiple product lines; count distinct values to report orders. |
| `Order Date` | Date | Date the customer placed the order. The source uses month/day/year formatting. |
| `Ship Date` | Date | Date the order was shipped. The source uses month/day/year formatting. |
| `Ship Mode` | Text | Shipping service selected for the order (for example, a class or delivery option). |
| `Customer ID` | Text | Identifier for the customer. Use a distinct count for customer totals. |
| `Customer Name` | Text | Customer's displayed name. This is descriptive and may not be a stable identifier. |
| `Segment` | Categorical text | Customer segment classification. |
| `Country` | Categorical text | Country associated with the order record. |
| `City` | Text | City associated with the order record. |
| `State` | Text | State associated with the order record. |
| `Postal Code` | Text | Geographic postal identifier. Store as text to preserve leading zeroes and avoid treating the code as a numeric measure. |
| `Region` | Categorical text | Geographic region associated with the order record. |
| `Product ID` | Text | Identifier for the product. |
| `Category` | Categorical text | High-level product classification. |
| `Sub-Category` | Categorical text | More specific product classification within a category. |
| `Product Name` | Text | Product's descriptive name. |
| `Sales` | Decimal | Revenue recorded for the order line. Use a fixed-precision decimal type where possible for currency calculations. |
| `Quantity` | Integer | Number of units recorded for the order line. |
| `Discount` | Decimal | Discount value recorded for the order line. Confirm the source's interpretation and scale before labeling it as a percentage in reports. |
| `Profit` | Decimal | Profit or loss recorded for the order line. Negative values represent loss-making transactions and should be retained for analysis. |

## Measures and aggregation

- **Total Sales:** sum of `Sales` across the selected rows.
- **Total Profit:** sum of `Profit` across the selected rows; negative values reduce the total.
- **Profit Margin:** total `Profit` divided by total `Sales` for the selected group. Define behavior for zero sales; do not average row-level margins to obtain an overall margin.
- **Total Orders:** distinct count of `Order ID`, not row count.
- **Total Customers:** distinct count of `Customer ID`.
- **Average Order Value:** total `Sales` divided by distinct `Order ID` count.
- **Total Quantity Sold:** sum of `Quantity`.

## Source-to-staging notes

The source CSV uses spaced, title-case column headers. The staging table uses lowercase snake_case names for the analysis fields, for example `Order Date` becomes `order_date` and `Sub-Category` becomes `sub_category`. The staging schema currently declares all columns as `TEXT` to preserve input during initial loading. Validate date and numeric strings before casting them in downstream queries or a curated table.
