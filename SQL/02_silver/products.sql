SELECT
    product_id,
    ISNULL(product_category_name,'Categoria Não Informada')
        AS product_category_name,
    product_name_lenght,
    product_description_lenght,
    CAST(product_photos_qty AS INT)
        AS product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
INTO silver.products
FROM bronze.products;
