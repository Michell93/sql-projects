-- Sistema de Biblioteca
-- Criação das tabelas
CREATE TABLE autores (
  id INT PRIMARY KEY,
  nome VARCHAR(100)
);

CREATE TABLE livros (
  id INT PRIMARY KEY,
  titulo VARCHAR(200),
  autor_id INT,
  FOREIGN KEY (autor_id) REFERENCES autores(id)
);

-- Inserção de dados
INSERT INTO autores VALUES (1, 'Machado de Assis');
INSERT INTO autores VALUES (2, 'José de Alencar');

INSERT INTO livros VALUES (1, 'Dom Casmurro', 1);
INSERT INTO livros VALUES (2, 'Iracema', 2);

-- Consulta com JOIN
SELECT livros.titulo, autores.nome
FROM livros
JOIN autores ON livros.autor_id = autores.id;