-- 1. Recuperação simples
SELECT * FROM clientes;


-- 2. Filtro com WHERE
SELECT * FROM produtos WHERE preco > 15;


-- 3. Atributos derivados (view)
SELECT * FROM vw_pedido_totais;


-- 4. Ordenação
SELECT * FROM produtos ORDER BY preco DESC;


-- 5. HAVING (clientes com mais de 1 pedido)
SELECT c.nome, COUNT(p.id_pedido) AS total_pedidos
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nome
HAVING COUNT(p.id_pedido) > 1;


-- 6. JOIN fornecedores e produtos
SELECT f.nome AS fornecedor, pr.nome AS produto
FROM fornecedores f
JOIN produtos pr ON f.id_fornecedor = pr.id_fornecedor;


-- 7. Produtos, fornecedores e estoque
SELECT pr.nome AS produto, f.nome AS fornecedor, e.quantidade
FROM produtos pr
JOIN fornecedores f ON pr.id_fornecedor = f.id_fornecedor
JOIN estoque e ON pr.id_produto = e.id_produto;


-- 8. Itens mais vendidos e faturamento
SELECT pr.nome AS produto, SUM(i.quantidade) AS total_vendido, SUM(i.quantidade * i.preco_unit) AS faturamento
FROM itens_pedido i
JOIN produtos pr ON i.id_produto = pr.id_produto
GROUP BY pr.nome
ORDER BY faturamento DESC;