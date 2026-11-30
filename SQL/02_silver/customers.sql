SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    UPPER(customer_city)
        AS customer_city,
    customer_state
INTO silver.customers
FROM bronze.customers;
