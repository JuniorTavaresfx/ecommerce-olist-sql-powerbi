SELECT
    seller_id,
    seller_zip_code_prefix,
    UPPER(seller_city)
        AS seller_city,
    seller_state
INTO silver.sellers
FROM bronze.sellers;
