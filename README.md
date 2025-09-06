# Desafio de Projeto – Banco de Dados E-commerce

Este projeto faz parte de um desafio de modelagem de banco de dados para um sistema de e-commerce.  
A ideia foi pegar o modelo conceitual inicial e refiná-lo até chegar a um esquema lógico robusto, que pudesse ser testado com dados reais e consultas SQL mais avançadas.

---

## O que foi feito
- Criação do modelo lógico do banco de dados pensando em como um e-commerce funciona na prática.
- Clientes podem ser Pessoa Física (PF) ou Pessoa Jurídica (PJ), mas nunca os dois ao mesmo tempo. Isso foi garantido através de uma trigger.
- Permissão para que um pedido tenha mais de uma forma de pagamento.
- Inclusão do módulo de entrega, com status e código de rastreio.
- Inserção de dados fictícios para simular situações reais.
- Criação de consultas SQL que ajudam a responder dúvidas de negócio importantes.

---

## Estrutura dos arquivos
- `ddl.sql` → Criação das tabelas, chaves primárias/estrangeiras, constraints, trigger e uma view de atributos derivados.  
- `dml.sql` → Inserção de dados de teste (clientes, produtos, pedidos, pagamentos, etc).  
- `queries.sql` → Consultas SQL (do básico ao avançado).  
- `README.md` → Este arquivo que explica todo o projeto.  

---

## O modelo de dados
O modelo contempla:
- Clientes → PF ou PJ.  
- Produtos → ligados a fornecedores e controlados em um estoque.  
- Pedidos → feitos pelos clientes e compostos de itens.  
- Pagamentos → um pedido pode ter mais de um pagamento.  
- Entregas → cada pedido tem uma entrega, com status e código de rastreio.  

Também foi criada uma view (`vw_pedido_totais`) que calcula automaticamente o valor total de cada pedido.

---

## Como executar
1. Crie um banco de dados no PostgreSQL 13 ou superior.  
2. Rode o script `ddl.sql`.  
3. Rode o script `dml.sql` para inserir os dados.  
4. Execute as consultas de `queries.sql` para ver os resultados.  

---

## Exemplos de perguntas respondidas
- Quantos pedidos cada cliente fez?  
- Algum vendedor também é fornecedor?  
- Quais são os produtos mais vendidos e qual foi o faturamento de cada um?  
- Qual é a relação de fornecedores e estoques disponíveis?  
- Quais fornecedores entregam quais produtos?  

---

## Tecnologias utilizadas
- PostgreSQL 13+  
- SQL (DDL, DML, Views, Triggers, Joins, Group By, Having, etc.)  

---

## Observações finais
Esse projeto foi pensado não só para cumprir os requisitos do desafio, mas também para simular um cenário próximo da realidade de um e-commerce.  
A ideia é que esse banco sirva como base para análises e relatórios, mostrando o potencial do SQL na hora de transformar dados em informação.  
