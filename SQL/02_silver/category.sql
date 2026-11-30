SELECT
    column1 AS product_category_name,
    column2 AS product_category_name_english
INTO silver.category
FROM bronze.category
WHERE column1 <> 'product_category_name';
