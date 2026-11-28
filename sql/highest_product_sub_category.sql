SELECT
    sub_category,
    SUM(quantity::NUMERIC) AS total_quantity
FROM
    public.staging_sales
GROUP BY
    sub_category
ORDER BY
    total_quantity DESC;