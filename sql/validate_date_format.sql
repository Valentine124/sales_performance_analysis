SELECT
    COUNT(*) AS invalid_date_count
FROM
    public.staging_sales
WHERE
    TO_CHAR(TO_DATE(order_date, 'FXMM/DD/YYYY'), 'FMMM/FMDD/YYYY') <> order_date
OR
    TO_CHAR(TO_DATE(ship_date, 'FXMM/DD/YYYY'), 'FMMM/FMDD/YYYY') <> ship_date;