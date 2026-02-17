-- Controle de Funcionários
-- Criação da tabela
CREATE TABLE funcionarios (
  id INT PRIMARY KEY,
  nome VARCHAR(100),
  departamento VARCHAR(50)
);

-- Inserção de dados
INSERT INTO funcionarios VALUES (1, 'João', 'TI');
INSERT INTO funcionarios VALUES (2, 'Maria', 'Financeiro');
INSERT INTO funcionarios VALUES (3, 'Carlos', 'RH');

-- Atualização de dados
UPDATE funcionarios SET departamento = 'Marketing' WHERE id = 3;

-- Consulta com função
SELECT UPPER(nome) AS nome_maiusculo, departamento
FROM funcionarios;