SELECT

    o.order_id,

    o.customer_id,

    i.product_id,

    i.seller_id,

    CAST(
        o.order_purchase_timestamp AS DATE
    ) AS data_compra,

    o.order_status,

    i.price,

    i.freight_value,

    ap.payment_value,

    r.review_score

INTO gold.fato_vendas

FROM silver.orders o

INNER JOIN silver.items i
ON o.order_id = i.order_id

LEFT JOIN gold.aux_pagamentos ap
ON o.order_id = ap.order_id

LEFT JOIN silver.reviews r
ON o.order_id = r.order_id;
