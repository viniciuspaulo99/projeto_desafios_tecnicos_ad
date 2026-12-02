USE vendas_lab2_db;

SELECT pedidos.id_pedido, pedidos.id_produto, pedidos.quantidade, pedidos.total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
WHERE produtos.preco > 25;

SELECT clientes.nome_cliente, SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.nome_cliente
ORDER BY quantidade_total DESC;

SELECT produtos.nome_produto,
       SUM(pedidos.total) AS total_vendas,
       CASE
           WHEN SUM(pedidos.total) > 300 THEN 'Receita Alta'
           ELSE 'Receita Baixa'
       END AS categoria_receita
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.nome_produto;

SELECT clientes.nome_cliente, COUNT(pedidos.id_pedido) AS total_pedidos
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
WHERE pedidos.data_pedido BETWEEN '2023-12-01' AND '2023-12-31'
  AND pedidos.total > 100
GROUP BY clientes.nome_cliente
HAVING COUNT(pedidos.id_pedido) >= 2;

SELECT pedidos.id_pedido,
       LEFT(clientes.nome_cliente, 3) AS nome_cliente_abreviado,
       produtos.nome_produto,
       pedidos.total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
ORDER BY produtos.nome_produto ASC, pedidos.id_pedido ASC;

SELECT LOWER(produtos.nome_produto) AS nome_produto_minusculo,
       SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.nome_produto
ORDER BY nome_produto_minusculo ASC;