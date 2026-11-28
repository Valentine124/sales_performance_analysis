SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL OR TRIM(order_id) = '') AS missing_order_id,
    COUNT(*) FILTER (WHERE order_date IS NULL OR TRIM(order_date) = '') AS missing_order_date,
    COUNT(*) FILTER (WHERE ship_date IS NULL OR TRIM(ship_date) = '') AS missing_ship_date,
    COUNT(*) FILTER (WHERE ship_mode IS NULL OR TRIM(ship_mode) = '') AS missing_ship_mode,
    COUNT(*) FILTER (WHERE customer_id IS NULL OR TRIM(customer_id) = '') AS missing_customer_id,
    COUNT(*) FILTER (WHERE customer_name IS NULL OR TRIM(customer_name) = '') AS missing_customer_name,
    COUNT(*) FILTER (WHERE segment IS NULL OR TRIM(segment) = '') AS missing_segment,
    COUNT(*) FILTER (WHERE country IS NULL OR TRIM(country) = '') AS missing_country,
    COUNT(*) FILTER (WHERE city IS NULL OR TRIM(city) = '') AS missing_city,
    COUNT(*) FILTER (WHERE state IS NULL OR TRIM(state) = '') AS missing_state,
    COUNT(*) FILTER (WHERE postal_code IS NULL OR TRIM(postal_code) = '') AS missing_postal_code,
    COUNT(*) FILTER (WHERE region IS NULL OR TRIM(region) = '') AS missing_region,
    COUNT(*) FILTER (WHERE product_id IS NULL OR TRIM(product_id) = '') AS missing_product_id,
    COUNT(*) FILTER (WHERE category IS NULL OR TRIM(category) = '') AS missing_category,
    COUNT(*) FILTER (WHERE sub_category IS NULL OR TRIM(sub_category) = '') AS missing_sub_category,
    COUNT(*) FILTER (WHERE product_name IS NULL OR TRIM(product_name) = '') AS missing_product_name,
    COUNT(*) FILTER (WHERE sales IS NULL OR TRIM(sales) = '') AS missing_sales,
    COUNT(*) FILTER (WHERE quantity IS NULL OR TRIM(quantity) = '') AS missing_quantity,
    COUNT(*) FILTER (WHERE discount IS NULL OR TRIM(discount) = '') AS missing_discount,
    COUNT(*) FILTER (WHERE profit IS NULL OR TRIM(profit) = '') AS missing_profit
FROM
    public.staging_sales;