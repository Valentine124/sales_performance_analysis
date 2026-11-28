SELECT DISTINCT
    category,
    COUNT(*) AS occurrences
FROM
    public.staging_sales
WHERE
    profit ~ '^-?[0-9]+(\.[0-9]+)?$' AND
    profit::NUMERIC < 0
GROUP BY
    category
ORDER BY
    occurrences DESC;