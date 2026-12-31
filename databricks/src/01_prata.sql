CREATE SCHEMA IF NOT EXISTS IDENTIFIER(:catalogo || '.cicd');

CREATE OR REPLACE TABLE IDENTIFIER(:catalogo || '.cicd.prata_vendas') AS
SELECT
  transactionID AS id_venda,
  CAST(dateTime AS DATE) AS data_venda,
  franchiseID AS id_loja,
  product AS produto,
  quantity AS quantidade,
  totalPrice AS valor_total
FROM samples.bakehouse.sales_transactions;
