SELECT
    COUNT(*) AS invalid_sales_count
FROM
    public.staging_sales
WHERE
    sales IS NULL OR
    sales = '' OR
    sales !~ '^-?[0-9]+(\.[0-9]+)?$';