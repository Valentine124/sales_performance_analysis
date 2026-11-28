SELECT DISTINCT
    COUNT(*) AS loss_count
FROM
    public.staging_sales
WHERE
    profit ~ '^-?[0-9]+(\.[0-9]+)?$' AND
    profit::NUMERIC < 0;