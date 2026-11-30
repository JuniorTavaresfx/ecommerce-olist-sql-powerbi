SELECT
    seller_id,
    seller_city,
    seller_state
INTO gold.dim_vendedor
FROM silver.sellers;
