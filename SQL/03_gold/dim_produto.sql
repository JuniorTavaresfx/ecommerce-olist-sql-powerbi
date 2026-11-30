SELECT
    p.product_id,
    p.product_category_name,
    c.product_category_name_english,
    p.product_weight_g,
    p.product_length_cm,
    p.product_height_cm,
    p.product_width_cm
INTO gold.dim_produto
FROM silver.products p
LEFT JOIN silver.category c
ON p.product_category_name =
   c.product_category_name;
