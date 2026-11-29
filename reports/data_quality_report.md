# Data Quality Report

## 1. Data Overview
- Dataset Name: Sample - Superstore
- Database: sales_analytics_db
- Table: staging_sales
- Total Records (Row): 9994
- Total Features (Column): 21

## 2. Missing Values
- The dataset have no missing value across all features

## 3. Duplicate Value
- Duplicate rows: 0
- Duplicate transaction records: 1 repeated record
- Affected rows IDs: 3406 and 3407

## 4. Financial Data Assesment
- Nagative profit record (Loss): 1871 rows have negative profits
- Invalid or missing sales values: 0
- Negative profit values were retained because they represent genuine loss-making transactions.

## 5. Data Quality
- All order and shipping dates follow the (MM/DD/YYYY) format.
- No invalid date were identified
- No shipping date precedes its corresponding order date

## 6. Observations
- The category 'Office Supplies' have more losses with loss in (886) losses followed by 'Furniture' with (714) losses and 'Technology' with (271) losses.
- The West region made more profits with $108418.4489 followed by the East region with $91522.7800.
- Binders has more order with 5974 quantity ordered, followed by paper with 5178 quantity ordered.

## Recommendations
- Investigate the repeated transaction record before finalizing the cleaned dataset.
- Investigate loss-making transactions, particularly within Office Supplies and Furniture.
- Examine regional profitability to identify practices that may be contributing to stronger performance in the West.
- Analyse discounts and their relationship with profitability.
- Monitor product demand to support inventory and sales decisions.
