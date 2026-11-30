SELECT
    order_id,
    CAST(order_item_id AS INT)
        AS order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    CAST(price/100.0 AS DECIMAL(10,2))
        AS price,
    CAST(freight_value/100.0 AS DECIMAL(10,2))
        AS freight_value
INTO silver.items
FROM bronze.items;
