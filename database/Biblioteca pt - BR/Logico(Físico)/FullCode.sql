-- CREATE DATABASE biblioteca_tech;
-- USE biblioteca_tech;

-- 1. TABELAS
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

-- Relacionamento N:N entre leitor e livro, com atributos próprios.
-- data_devolucao fica NULL enquanto o livro não foi devolvido.
CREATE TABLE emprestimo (
  id_emprestimo INT PRIMARY KEY,
  data_emprestimo DATE NOT NULL,
  data_devolucao DATE NULL,
  cod_leitor INT NOT NULL,
  cod_livro INT NOT NULL,
  FOREIGN KEY (cod_leitor) REFERENCES leitor (cod_leitor),
  FOREIGN KEY (cod_livro) REFERENCES livro (cod_livro)
);

-- Tabela-ponte do N:N entre livro e autor (PK composta pelas duas FKs).
CREATE TABLE livro_autor (
  id_autor INT,
  cod_livro INT,
  PRIMARY KEY (id_autor, cod_livro),
  FOREIGN KEY (id_autor) REFERENCES autor (id_autor),
  FOREIGN KEY (cod_livro) REFERENCES livro (cod_livro)
);

-- 2. DADOS DE EXEMPLO
-- Primeiro as tabelas-mãe (autor, leitor, livro) e só depois as tabelas
-- com chave estrangeira (livro_autor, emprestimo).

INSERT INTO autor (id_autor, nome, idade) VALUES
  (1, 'Helena Duarte', 52),
  (2, 'Rafael Monteiro', 47),
  (3, 'Lívia Campos', 61),
  (4, 'Caio Nogueira', 39),
  (5, 'Marina Teixeira', 58),
  (6, 'Otávio Freitas', 66);

INSERT INTO leitor (cod_leitor, cpf, nome) VALUES
  (1, '321.654.987-00', 'Beatriz Alves'),
  (2, '456.789.123-00', 'Lucas Martins'),
  (3, '789.123.456-00', 'Camila Rocha'),
  (4, '234.567.891-00', 'Pedro Costa'),
  (5, '567.891.234-00', 'Júlia Ribeiro'),
  (6, '891.234.567-00', 'Mateus Ferreira'),
  (7, '678.912.345-00', 'Sofia Mendes'),
  (8, '912.345.678-00', 'Enzo Carvalho');

INSERT INTO livro (cod_livro, titulo, genero, ano, quantidade) VALUES
  (1, 'Caminhos de Outono', 'Romance', 2018, 3),
  (2, 'A Cidade e o Silêncio', 'Drama', 2020, 2),
  (3, 'Jardim das Estrelas', 'Fantasia', 2017, 4),
  (4, 'Cartas ao Amanhã', 'Romance', 2021, 2),
  (5, 'O Mapa das Águas', 'Aventura', 2019, 3),
  (6, 'Os gulosos gulosinhos', 'Poesia', 2016, 2),
  (7, 'Vento do Norte', 'Mistério', 2022, 3),
  (8, 'A Última Estação', 'Drama', 2015, 2),
  (9, 'Contos da Serra', 'Contos', 2014, 0),
  (10, 'O Relógio de Areia', 'Fantasia', 2023, 1),
  (11, 'Segredos do Horizonte', 'Aventura', 2024, 2);

-- O livro 1 tem dois autores; o autor 1 escreveu os livros 1 e 2.
INSERT INTO livro_autor (id_autor, cod_livro) VALUES
  (1, 1),
  (2, 1),
  (1, 2),
  (2, 3),
  (3, 4),
  (3, 5),
  (4, 6),
  (4, 7),
  (5, 8),
  (5, 9),
  (6, 10),
  (6, 11);

INSERT INTO emprestimo (id_emprestimo, data_emprestimo, data_devolucao, cod_leitor, cod_livro) VALUES
  (1,  '2024-03-01', '2024-03-15', 1, 1),
  (2,  '2024-04-02', '2024-04-16', 1, 1),
  (3,  '2024-03-05', '2024-03-19', 2, 2),
  (4,  '2024-03-08', NULL,         3, 3),
  (5,  '2024-03-10', NULL,         4, 4),
  (6,  '2024-03-12', '2024-03-26', 5, 5),
  (7,  '2024-03-14', '2024-03-28', 6, 6),
  (8,  '2024-03-16', '2024-03-30', 7, 7),
  (9,  '2024-04-04', '2024-04-18', 1, 8),
  (10, '2024-04-06', '2024-04-20', 2, 9),
  (11, '2024-04-08', '2024-04-22', 3, 2),
  (12, '2024-04-10', '2024-04-24', 4, 5),
  (13, '2024-04-12', '2024-04-26', 5, 6),
  (14, '2024-04-14', '2024-04-28', 6, 7),
  (15, '2024-04-16', '2024-04-30', 7, 8);


-- 3. TRIGGERS

DELIMITER $$
CREATE TRIGGER trg_emprestimo_diminuir_quantidade
BEFORE INSERT ON emprestimo
FOR EACH ROW
BEGIN
  DECLARE v_quantidade INT;

  SELECT quantidade INTO v_quantidade
  FROM livro
  WHERE cod_livro = NEW.cod_livro;

  IF v_quantidade <= 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Livro sem exemplares';
  END IF;

  UPDATE livro
  SET quantidade = quantidade - 1
  WHERE cod_livro = NEW.cod_livro;
END$$
DELIMITER ;

-- Devolução: quando data_devolucao deixa de ser NULL, o livro volta
-- para a estante. Comparar OLD e NEW evita somar duas vezes se o mesmo
-- UPDATE for repetido.
DELIMITER $$
CREATE TRIGGER trg_emprestimo_devolucao
AFTER UPDATE ON emprestimo
FOR EACH ROW
BEGIN
  IF OLD.data_devolucao IS NULL AND NEW.data_devolucao IS NOT NULL THEN
    UPDATE livro
    SET quantidade = quantidade + 1
    WHERE cod_livro = NEW.cod_livro;
  END IF;
END$$
DELIMITER ;

INSERT INTO emprestimo (id_emprestimo, data_emprestimo, data_devolucao, cod_leitor, cod_livro) VALUES
  (16, '2024-05-02', NULL, 1, 1),
  (17, '2024-05-03', NULL, 2, 3),
  (18, '2024-05-04', NULL, 3, 5),
  (19, '2024-05-05', NULL, 4, 7),
  (20, '2024-05-06', NULL, 5, 10);

UPDATE emprestimo
SET data_devolucao = '2024-04-01'
WHERE id_emprestimo = 4;

-- Conferência do estoque.
SELECT cod_livro, titulo, quantidade
FROM livro
ORDER BY cod_livro;

-- 4. CONSULTAS
-- 4.1 JOIN: cada livro com cada um dos seus autores.

SELECT livro.titulo AS 'Titulo', autor.nome AS 'Autor'
FROM livro
JOIN livro_autor ON livro.cod_livro = livro_autor.cod_livro
JOIN autor ON autor.id_autor = livro_autor.id_autor;

-- 4.2 livros de Romance, do mais antigo ao mais novo.
SELECT titulo AS 'Titulo', genero AS 'Genero', ano AS 'Ano', quantidade AS 'Quantidade'
FROM livro
WHERE genero = 'Romance'
ORDER BY ano ASC;

-- 4.3 Livros sem exemplares disponíveis.
SELECT titulo AS 'Titulo', genero AS 'Genero', ano AS 'Ano', quantidade AS 'Quantidade'
FROM livro
WHERE quantidade = 0;

-- 4.4 empréstimos com o nome do leitor, o título e a data.
SELECT leitor.nome AS 'Nome Leitor', livro.titulo AS 'Titulo', emprestimo.data_emprestimo AS 'Data do emprestimo'
FROM emprestimo
JOIN leitor ON emprestimo.cod_leitor = leitor.cod_leitor
JOIN livro ON emprestimo.cod_livro = livro.cod_livro;

-- 4.5 quantidade de empréstimos por livro.
SELECT livro.titulo AS 'Titulo', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos'
FROM livro
LEFT JOIN emprestimo ON emprestimo.cod_livro = livro.cod_livro
GROUP BY livro.cod_livro, livro.titulo
ORDER BY livro.titulo;

-- quantos autores cada livro tem.
SELECT livro.titulo AS 'Titulo', COUNT(livro_autor.id_autor) AS 'Autores'
FROM livro
LEFT JOIN livro_autor ON livro_autor.cod_livro = livro.cod_livro
GROUP BY livro.cod_livro, livro.titulo
ORDER BY livro.titulo;

-- leitores com mais de 2 empréstimos.
SELECT leitor.nome AS 'Leitor', COUNT(emprestimo.id_emprestimo) AS 'Quantidade de Emprestimos'
FROM leitor
JOIN emprestimo ON emprestimo.cod_leitor = leitor.cod_leitor
GROUP BY leitor.cod_leitor, leitor.nome
HAVING COUNT(emprestimo.id_emprestimo) > 2
ORDER BY COUNT(emprestimo.id_emprestimo) DESC;

-- 4.8 Livros do mais para o menos emprestado.
SELECT livro.titulo AS 'Titulo', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos'
FROM livro
LEFT JOIN emprestimo ON emprestimo.cod_livro = livro.cod_livro
GROUP BY livro.cod_livro, livro.titulo
ORDER BY COUNT(emprestimo.id_emprestimo) DESC;

-- leitores sem empréstimos.
SELECT leitor.nome AS 'Leitor', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos'
FROM leitor
LEFT JOIN emprestimo ON emprestimo.cod_leitor = leitor.cod_leitor
GROUP BY leitor.cod_leitor, leitor.nome
HAVING COUNT(emprestimo.id_emprestimo) = 0;

-- 4.10 Livros com empréstimo em aberto
SELECT livro.titulo AS 'Titulo', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos em aberto'
FROM livro
JOIN emprestimo ON emprestimo.cod_livro = livro.cod_livro
WHERE emprestimo.data_devolucao IS NULL
GROUP BY livro.cod_livro, livro.titulo;

-- 4.11 Empréstimos em aberto e atrasados (prazo de 14 dias).
SELECT leitor.nome AS 'Leitor',
       livro.titulo AS 'Titulo',
       emprestimo.data_emprestimo AS 'Data do emprestimo',
       DATE_ADD(emprestimo.data_emprestimo, INTERVAL 14 DAY) AS 'Data prevista'
FROM emprestimo
JOIN leitor ON leitor.cod_leitor = emprestimo.cod_leitor
JOIN livro ON livro.cod_livro = emprestimo.cod_livro
WHERE emprestimo.data_devolucao IS NULL
  AND DATE_ADD(emprestimo.data_emprestimo, INTERVAL 14 DAY) < CURDATE();

-- Livros que nunca foram emprestados: título e gênero.
SELECT livro.titulo AS 'Titulo', livro.genero AS'Genero' , COUNT(emprestimo.id_emprestimo) AS 'Nunca Emprestados'
FROM livro
LEFT JOIN emprestimo ON emprestimo.cod_livro = livro.cod_livro
WHERE emprestimo.data_emprestimo IS NULL
GROUP BY livro.cod_livro, livro.titulo;

-- Quantos livros cada autor tem
SELECT autor.nome AS 'Autores', COUNT(livro_autor.cod_livro) AS 'Quantidade de livros'
FROM autor
LEFT JOIN livro_autor ON livro_autor.id_autor = autor.id_autor
GROUP BY autor.id_autor, autor.nome
ORDER BY autor.nome;
