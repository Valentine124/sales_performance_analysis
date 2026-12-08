--- Reconciliation SQL script to compare staging and clean sales tables

-- Compare total records, sales, profit, quantity, and discount between staging and clean sales
SELECT
    'staging_sales' AS source_table,
    COUNT(*) AS total_records,
    SUM(sales::NUMERIC) AS total_sales,
    SUM(profit::NUMERIC) AS total_profit,
    SUM(quantity::INTEGER) AS total_quantity,
    SUM(discount::NUMERIC) AS total_discount
FROM public.staging_sales

UNION ALL

SELECT
    'clean_sales' AS source_table,
    COUNT(*) AS total_records,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    SUM(discount) AS total_discount
FROM public.clean_sales;

-- Find discrepancies between staging and clean sales
SELECT COUNT(*) AS mismatched_records
FROM public.staging_sales s
JOIN public.clean_sales c
    ON s.row_id::INTEGER = c.row_id
WHERE
    s.order_id IS DISTINCT FROM c.order_id
    OR TO_DATE(s.order_date, 'MM/DD/YYYY')
        IS DISTINCT FROM c.order_date
    OR TO_DATE(s.ship_date, 'MM/DD/YYYY')
        IS DISTINCT FROM c.ship_date
    OR s.sales::NUMERIC(12,4) IS DISTINCT FROM c.sales
    OR s.profit::NUMERIC(12,4) IS DISTINCT FROM c.profit
    OR s.quantity::INTEGER IS DISTINCT FROM c.quantity
    OR s.discount::NUMERIC(5,4) IS DISTINCT FROM c.discount;

--- Sample records from clean_sales for specific row_ids
SELECT
    row_id,
    order_id,
    product_id,
    sales,
    profit
FROM public.clean_sales
WHERE row_id IN (3406, 3407)
ORDER BY row_id;

-- Count of missing values in clean_sales table
SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_date,
    COUNT(*) FILTER (WHERE ship_date IS NULL) AS missing_ship_date,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales,
    COUNT(*) FILTER (WHERE profit IS NULL) AS missing_profit,
    COUNT(*) FILTER (WHERE quantity IS NULL) AS missing_quantity
FROM public.clean_sales;

-- Count of non-positive sales, quantity, and invalid discount values in clean_sales table
SELECT
    COUNT(*) FILTER (WHERE sales <= 0) AS non_positive_sales,
    COUNT(*) FILTER (WHERE quantity <= 0) AS non_positive_quantity,
    COUNT(*) FILTER (WHERE discount < 0 OR discount > 1) AS invalid_discount,
    COUNT(*) FILTER (WHERE ship_date < order_date) AS invalid_shipping_dates
FROM public.clean_sales;

-- Count of records by category in clean_sales table
SELECT category, COUNT(*) AS records
FROM public.clean_sales
GROUP BY category
ORDER BY records DESC;

-- Count of records by region in clean_sales table
SELECT region, COUNT(*) AS records
FROM public.clean_sales
GROUP BY region
ORDER BY records DESC;