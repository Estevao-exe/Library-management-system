-- CREATE DATABASE biblioteca_tech;
-- USE biblioteca_tech;

CREATE TABLE autor (
  id_autor INT PRIMARY KEY,
  nome VARCHAR(100),
  idade INT
);

CREATE TABLE leitor (
  cod_leitor INT PRIMARY KEY,
  cpf VARCHAR(14) UNIQUE,
  nome VARCHAR(100)
);

CREATE TABLE livro (
  cod_livro INT PRIMARY KEY,
  titulo VARCHAR(100),
  genero VARCHAR(100),
  ano INT,
  quantidade INT NOT NULL
);

CREATE TABLE emprestimo (
  id_emprestimo INT PRIMARY KEY,
  data_emprestimo DATE NOT NULL,
  data_devolucao DATE NULL,
  cod_leitor INT NOT NULL,
  cod_livro INT NOT NULL,
  FOREIGN KEY (cod_leitor) REFERENCES leitor (cod_leitor),
  FOREIGN KEY (cod_livro) REFERENCES livro (cod_livro)
);

CREATE TABLE livro_autor (
  id_autor INT,
  cod_livro INT,
  PRIMARY KEY (id_autor, cod_livro),
  FOREIGN KEY (id_autor) REFERENCES autor (id_autor),
  FOREIGN KEY (cod_livro) REFERENCES livro (cod_livro)
);

-- Execute depois de criar as tabelas definidas em tabelas.sql.

INSERT INTO autor (id_autor, nome, idade) VALUES
  (1, 'Machado de Assis', 69),
  (2, 'Clarice Lispector', 56);

INSERT INTO leitor (cod_leitor, cpf, nome) VALUES
  (1, '123.456.789-00', 'Ana Souza'),
  (2, '987.654.321-00', 'Bruno Lima');

INSERT INTO livro (cod_livro, titulo, genero, ano, quantidade) VALUES
  (1, 'Dom Casmurro', 'Romance', 1899, 3),
  (2, 'A Hora da Estrela', 'Romance', 1977, 2);

INSERT INTO livro_autor (id_autor, cod_livro) VALUES
  (1, 1),
  (2, 2);

-- Os códigos de leitor e livro abaixo já foram cadastrados acima.
INSERT INTO emprestimo (id_emprestimo, data_emprestimo, data_devolucao, cod_leitor, cod_livro)
VALUES
  (1, '2024-01-10', '2024-01-24', 1, 1),
  (2, '2024-02-05', NULL, 2, 2);

SELECT livro.titulo AS'Exemplar', autor.nome AS'Autor'
FROM livro
JOIN livro_autor ON livro.cod_livro = livro_autor.cod_livro 
JOIN autor ON autor.id_autor = livro_autor.id_autor;
