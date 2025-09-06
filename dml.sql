-- Clientes
INSERT INTO clientes (nome, email, telefone) VALUES
('João Silva', 'joao@email.com', '1111-1111'),
('Empresa X', 'contato@empresax.com', '2222-2222');


INSERT INTO clientes_pf (id_cliente, cpf) VALUES (1, '12345678901');
INSERT INTO clientes_pj (id_cliente, cnpj) VALUES (2, '12345678000199');


-- Fornecedores
INSERT INTO fornecedores (nome) VALUES ('Fornecedor A'), ('Fornecedor B');


-- Produtos
INSERT INTO produtos (nome, preco, id_fornecedor) VALUES
('Produto 1', 10.00, 1),
('Produto 2', 20.00, 1),
('Produto 3', 15.50, 2);


-- Estoque
INSERT INTO estoque (id_produto, quantidade) VALUES (1, 100), (2, 200), (3, 150);


-- Pedidos
INSERT INTO pedidos (id_cliente, data_pedido) VALUES
(1, '2025-01-10'),
(2, '2025-01-15');


-- Itens Pedido
INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unit) VALUES
(1, 1, 2, 10.00),
(1, 3, 1, 15.50),
(2, 2, 3, 20.00);


-- Pagamentos
INSERT INTO pagamentos (id_pedido, forma_pagamento, valor) VALUES
(1, 'Cartão de Crédito', 35.50),
(2, 'Boleto', 60.00);


-- Entregas
INSERT INTO entregas (id_pedido, status, codigo_rastreio) VALUES
(1, 'Enviado', 'BR12345'),
(2, 'Processando', 'BR67890');