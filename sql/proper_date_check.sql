-- This Query checks for shipment dates
-- that are ealier than the order dates.
SELECT
    COUNT(*) AS invalid_date_count
FROM
    public.staging_sales
WHERE
    order_date !~ '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$' AND
    ship_date !~ '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$' AND
    TO_DATE(ship_date, 'MM/DD/YYYY') < TO_DATE(order_date, 'MM/DD/YYYY');