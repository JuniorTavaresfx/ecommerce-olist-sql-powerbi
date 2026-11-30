SELECT
    order_id,
    SUM(payment_value)
        AS payment_value
INTO gold.aux_pagamentos
FROM silver.payments
GROUP BY order_id;
