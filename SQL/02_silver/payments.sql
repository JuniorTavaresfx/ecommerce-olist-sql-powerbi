SELECT
    order_id,
    CAST(payment_sequential AS INT)
        AS payment_sequential,
    payment_type,
    CAST(payment_installments AS INT)
        AS payment_installments,
    CAST(payment_value/100.0 AS DECIMAL(10,2))
        AS payment_value
INTO silver.payments
FROM bronze.payments;
