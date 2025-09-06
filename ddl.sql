-- Criação do esquema
DROP SCHEMA IF EXISTS ecommerce CASCADE;
CREATE SCHEMA ecommerce;
SET search_path TO ecommerce;


-- Clientes
CREATE TABLE clientes (
id_cliente SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE NOT NULL,
telefone VARCHAR(20)
);


CREATE TABLE clientes_pf (
id_cliente INT PRIMARY KEY REFERENCES clientes(id_cliente) ON DELETE CASCADE,
cpf VARCHAR(11) UNIQUE NOT NULL
);


CREATE TABLE clientes_pj (
id_cliente INT PRIMARY KEY REFERENCES clientes(id_cliente) ON DELETE CASCADE,
cnpj VARCHAR(14) UNIQUE NOT NULL
);

-- Fornecedores
CREATE TABLE fornecedores (
id_fornecedor SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL
);


-- Produtos
CREATE TABLE produtos (
id_produto SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
preco DECIMAL(10,2) NOT NULL,
id_fornecedor INT REFERENCES fornecedores(id_fornecedor)
);


-- Estoque
CREATE TABLE estoque (
id_estoque SERIAL PRIMARY KEY,
id_produto INT REFERENCES produtos(id_produto),
quantidade INT NOT NULL
);


-- Pedidos
CREATE TABLE pedidos (
id_pedido SERIAL PRIMARY KEY,
id_cliente INT REFERENCES clientes(id_cliente),
data_pedido DATE NOT NULL
);


-- Itens do Pedido
CREATE TABLE itens_pedido (
id_item SERIAL PRIMARY KEY,
id_pedido INT REFERENCES pedidos(id_pedido),
id_produto INT REFERENCES produtos(id_produto),
quantidade INT NOT NULL,
preco_unit DECIMAL(10,2) NOT NULL
);


-- Pagamentos
CREATE TABLE pagamentos (
id_pagamento SERIAL PRIMARY KEY,
id_pedido INT REFERENCES pedidos(id_pedido),
forma_pagamento VARCHAR(50) NOT NULL,
valor DECIMAL(10,2) NOT NULL
);


-- Entrega
CREATE TABLE entregas (
id_entrega SERIAL PRIMARY KEY,
id_pedido INT REFERENCES pedidos(id_pedido),
status VARCHAR(50) NOT NULL,
codigo_rastreio VARCHAR(50)
);


-- Trigger para garantir exclusividade PF/PJ
CREATE OR REPLACE FUNCTION check_cliente_tipo() RETURNS TRIGGER AS $$
BEGIN
IF (SELECT COUNT(*) FROM clientes_pf WHERE id_cliente = NEW.id_cliente) > 0 AND
(SELECT COUNT(*) FROM clientes_pj WHERE id_cliente = NEW.id_cliente) > 0 THEN
RAISE EXCEPTION 'Cliente não pode ser PF e PJ ao mesmo tempo';
END IF;
RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_check_cliente
AFTER INSERT OR UPDATE ON clientes
FOR EACH ROW EXECUTE FUNCTION check_cliente_tipo();


-- View com atributos derivados (valor total do pedido)
CREATE OR REPLACE VIEW vw_pedido_totais AS
SELECT p.id_pedido, c.nome AS cliente, SUM(i.quantidade * i.preco_unit) AS valor_total
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
JOIN itens_pedido i ON p.id_pedido = i.id_pedido
GROUP BY p.id_pedido, c.nome;