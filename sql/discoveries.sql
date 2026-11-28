SELECT
    region,
    SUM(profit::NUMERIC) AS profits
FROM
    public.staging_sales
GROUP BY
    region
ORDER BY
    profits DESC;