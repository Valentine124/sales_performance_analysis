--- Data Profiling for staging_sales table

--- 1. Get column names, data types, and nullability
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'staging_sales'
ORDER BY ordinal_position;

--- 2. Get total rows, unique row_ids, unique order_ids, and unique customer_ids
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM public.staging_sales;

--- 3. Check for invalid data in sales, profit, discount, and quantity columns
SELECT
    COUNT(*) FILTER (
        WHERE TRIM(sales) !~ '^[0-9]+(\.[0-9]+)?$'
    ) AS invalid_sales,

    COUNT(*) FILTER (
        WHERE TRIM(profit) !~ '^-?[0-9]+(\.[0-9]+)?$'
    ) AS invalid_profit,

    COUNT(*) FILTER (
        WHERE TRIM(discount) !~ '^[0-9]+(\.[0-9]+)?$'
    ) AS invalid_discount,

    COUNT(*) FILTER (
        WHERE TRIM(quantity) !~ '^[0-9]+$'
    ) AS invalid_quantity

FROM public.staging_sales;

--- 4. Sample order_date and ship_date values
SELECT
    order_date,
    ship_date
FROM public.staging_sales
LIMIT 15;