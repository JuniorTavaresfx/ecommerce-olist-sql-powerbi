# 📊 Dashboard Executivo de Vendas - Olist

Projeto completo de Data Warehouse e Business Intelligence desenvolvido utilizando SQL Server e Power BI, aplicando conceitos de ETL, modelagem dimensional e análise de dados sobre o dataset público da Olist.

---

# 🎯 Objetivo

Desenvolver uma solução de Business Intelligence capaz de fornecer insights sobre vendas, produtos e clientes, utilizando uma arquitetura em camadas e um modelo dimensional para análise.

---

# 🛠 Tecnologias Utilizadas

- SQL Server
- SQL
- Power BI
- DAX
- Data Warehouse
- Modelagem Dimensional
- Star Schema
- GitHub

---

# 🏗 Arquitetura do Projeto

```text
CSV
 ↓
Bronze
 ↓
Silver
 ↓
Gold
 ↓
Power BI
```

---

# 📦 Camada Bronze

Objetivo:

Armazenar os dados exatamente como recebidos da origem.

Principais atividades:

- Importação dos arquivos CSV.
- Verificação de duplicidades.
- Análise de valores nulos.
- Validação da integridade referencial.
- Validação dos volumes de dados.

Tabelas:

- customers
- orders
- items
- products
- payments
- reviews
- sellers
- geolocation
- category

---

# 🧹 Camada Silver

Objetivo:

Padronizar e preparar os dados para análise.

Transformações realizadas:

- Tratamento de categorias nulas.
- Padronização de cidades.
- Conversão de tipos de dados.
- Conversão de valores monetários para DECIMAL.
- Correção de inconsistências na tabela de categorias.
- Ajuste de valores monetários importados incorretamente.

Resultado:

Dados limpos e preparados para modelagem dimensional.

---

# ⭐ Camada Gold

Objetivo:

Disponibilizar um modelo dimensional otimizado para análise no Power BI.

Modelo utilizado:

Star Schema

Estrutura:

```text
                 dim_cliente
                       |
                       |
dim_produto --- fato_vendas --- dim_vendedor
                       |
                       |
                   dim_data
```

Dimensões:

- dim_cliente
- dim_produto
- dim_vendedor
- dim_data

Tabela fato:

- fato_vendas

---

# 🔍 Principais Desafios Encontrados

### Problema de valores monetários

Durante a construção da camada Silver foi identificado que os valores monetários foram importados 100 vezes maiores do que os valores originais.

Solução:

- Correção dos campos price, freight_value e payment_value.
- Conversão para DECIMAL(10,2).

---

### Problema de duplicação na tabela fato

Foi identificado que alguns pedidos possuíam múltiplos registros de pagamento.

Impacto:

- Duplicação de registros.
- Inflação da receita total.

Solução:

Criação de uma tabela auxiliar de pagamentos agregados por pedido antes da construção da fato_vendas.

---

# 📈 Dashboards Desenvolvidos

## Página 1 - Visão Executiva

Objetivo:

Monitorar os principais indicadores do negócio.

Indicadores:

- Receita Total
- Total de Pedidos
- Total de Clientes
- Ticket Médio
- Nota Média

Análises:

- Evolução da Receita
- Receita por Estado
- Distribuição das Avaliações

---

## Página 2 - Produtos e Categorias

Objetivo:

Identificar os produtos e categorias com melhor desempenho.

Análises:

- Participação das Categorias
- Receita por Categoria
- Produtos Vendidos
- Avaliações por Categoria

---

## Página 3 - Clientes e Estados

Objetivo:

Entender a distribuição geográfica e comportamento dos clientes.

Análises:

- Receita por Estado
- Clientes por Estado
- Ticket Médio por Estado
- Nota Média por Estado

---

# 📸 Dashboards

## Visão Executiva

<img width="1341" height="744" alt="Dashboard visao executiva" src="https://github.com/user-attachments/assets/2ff2eb2f-1143-480f-add8-f39e98e38935" />


---

## Produtos e Categorias

<img width="1339" height="740" alt="Dashboard Analise de produtos" src="https://github.com/user-attachments/assets/8c8151df-0a3e-4a46-8596-b8d9a9ae9dbb" />

---

## Clientes e Estados

<img width="1343" height="741" alt="Dashboard analise de clientes" src="https://github.com/user-attachments/assets/8da0484a-e412-40fc-9123-76bc2ae4c31d" />


---

# 📂 Estrutura do Repositório

```text
ecommerce-olist-sql-powerbi
│
├── README.md
│
├── sql
│   └── scripts_completos_olist.txt
│
├── images
│   ├── dashboard_executivo.png
│   ├── dashboard_produtos.png
│   └── dashboard_clientes.png
│
└── powerbi
    └── ecommerce_olist.pbix
```

---

# 📚 Principais Aprendizados

- Construção de Data Warehouse em camadas.
- Modelagem dimensional.
- Star Schema.
- SQL para análise e transformação de dados.
- Tratamento de inconsistências.
- Desenvolvimento de KPIs com DAX.
- Construção de dashboards no Power BI.
- Storytelling com dados.

---

# ✅ Status do Projeto

- [x] Camada Bronze
- [x] Camada Silver
- [x] Camada Gold
- [x] Modelagem Dimensional
- [x] Power BI
- [x] Dashboard Executivo

---
# Scripts SQL

Todos os scripts utilizados para construção das camadas Bronze, Silver e Gold estão disponíveis na pasta:

```text
/sql
```

Principais etapas:

- Criação dos schemas
- Construção da camada Silver
- Construção da camada Gold
- Criação da tabela fato
- Criação das dimensões
- Validações e auditorias
```


## Autor

Projeto desenvolvido por Junior Tavares como parte do portfólio de Data Analytics e Business Intelligence.
