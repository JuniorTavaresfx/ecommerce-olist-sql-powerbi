SELECT
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state
INTO gold.dim_cliente
FROM silver.customers;
