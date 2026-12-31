CREATE OR REPLACE TABLE IDENTIFIER(:catalogo || '.cicd.ouro_vendas_loja') AS
SELECT
  id_loja,
  COUNT(*) AS qtd_vendas,
  SUM(valor_total) AS valor_total
FROM IDENTIFIER(:catalogo || '.cicd.prata_vendas')
GROUP BY id_loja;
