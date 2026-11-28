# Data Quality Report

## 1. Data Overview
- Dataset Name: Sample - Superstore
- Database: sales_analysis_db
- Table: staging_sales
- Total Records (Row): 9994
- Total Features (Column): 21

## 2. Missing Values
- The dataset have no missing value across all features

## 3. Duplicate Value
- Number of duplicate: 1
- Duplicate row ids: 3406 and 3407

## 4. Financial Data Assesment
- Nagative profit record (Loss): 1871 rows have negative profits
- There is no invalid or Null sales amount in the dataset

## 5. Data Quality
- All data uses the actual date format (MM/DD/YYYY) and no order date precedes the shipping date.

## 6. Observations
- The category 'Office Supplies' have more losses with loss in $886 losses followed by 'Furniture' with $714 losses and 'Technology' with $271 losses
- The West region made more profits with $108418.4489 followed by the East region with $91522.7800
- Binders has more order with 5974 quantity ordered, followed by paper with 5178 quantity ordered.

## Recommendations
- 