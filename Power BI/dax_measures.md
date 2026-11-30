# Medidas DAX

## Receita Total

```DAX
Receita Total =
SUM('gold fato_vendas'[price])
```

---

## Total Pedidos

```DAX
Total Pedidos =
DISTINCTCOUNT('gold fato_vendas'[order_id])
```

---

## Total Clientes

```DAX
Total Clientes =
DISTINCTCOUNT(gold_dim_cliente[customer_unique_id])
```

---

## Ticket Médio

```DAX
Ticket Médio =
DIVIDE(
    [Receita Total],
    [Total Pedidos]
)
```

---

## Nota Média

```DAX
Nota Média =
AVERAGE('gold fato_vendas'[review_score])
```

---

## Quantidade Avaliações

```DAX
Quantidade Avaliações =
COUNT('gold fato_vendas'[review_score])
```

---

## Quantidade de Categorias

```DAX
Qtd Categorias =
DISTINCTCOUNT(
    gold_dim_produto[product_category_name]
)
```

---

## Quantidade de Produtos

```DAX
Qtd Produtos =
DISTINCTCOUNT(
    gold_dim_produto[product_id]
)
```
