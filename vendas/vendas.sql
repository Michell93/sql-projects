-- Sistema de Vendas
-- Criação das tabelas
CREATE TABLE clientes (
  id INT PRIMARY KEY,
  nome VARCHAR(100)
);

CREATE TABLE pedidos (
  id INT PRIMARY KEY,
  cliente_id INT,
  valor_total DECIMAL(10,2),
  FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- Inserção de dados
INSERT INTO clientes VALUES (1, 'Maria');
INSERT INTO clientes VALUES (2, 'João');

INSERT INTO pedidos VALUES (1, 1, 250.00);
INSERT INTO pedidos VALUES (2, 2, 150.00);
INSERT INTO pedidos VALUES (3, 1, 100.00);

-- Consulta agregada
SELECT clientes.nome, SUM(pedidos.valor_total) AS total_gasto
FROM clientes
JOIN pedidos ON clientes.id = pedidos.cliente_id
GROUP BY clientes.nome;