-- =====================================================
-- 9. CONSULTAS SQL
-- =====================================================

-- 9.1 Livros e seus respectivos autores.
-- Agrupa os autores para exibir cada livro em uma linha.

SELECT livro.titulo AS 'Titulo', GROUP_CONCAT(autor.nome SEPARATOR ', ') AS 'Autores'
FROM livro
JOIN livro_autor ON livro.cod_livro = livro_autor.cod_livro
JOIN autor ON autor.id_autor = livro_autor.id_autor
GROUP BY livro.cod_livro, livro.titulo;

-- 9.2 Livros de Romance, do mais antigo ao mais novo.

SELECT titulo AS 'Titulo', genero AS 'Genero', ano AS 'Ano', quantidade AS 'Quantidade'
FROM livro
WHERE genero = 'Romance'
ORDER BY ano ASC;

-- 9.3 Livros sem exemplares disponiveis.

SELECT titulo AS 'Titulo', genero AS 'Genero', ano AS 'Ano', quantidade AS 'Quantidade'
FROM livro
WHERE quantidade = 0;

-- 9.4 Leitor, titulo do livro e data do emprestimo.

SELECT leitor.nome AS 'Nome Leitor', livro.titulo AS 'Titulo', emprestimo.data_emprestimo AS 'Data do Emprestimo'
FROM emprestimo
JOIN leitor ON emprestimo.cod_leitor = leitor.cod_leitor
JOIN livro ON emprestimo.cod_livro = livro.cod_livro;

-- 9.5 Quantidade de emprestimos por livro.

SELECT livro.titulo AS 'Titulo', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos'
FROM livro
LEFT JOIN emprestimo ON emprestimo.cod_livro = livro.cod_livro
GROUP BY livro.cod_livro, livro.titulo
ORDER BY livro.titulo;

-- 9.6 Quantidade de autores por livro.

SELECT livro.titulo AS 'Titulo', COUNT(livro_autor.id_autor) AS 'Quantidade de Autores'
FROM livro
LEFT JOIN livro_autor ON livro_autor.cod_livro = livro.cod_livro
GROUP BY livro.cod_livro, livro.titulo
ORDER BY livro.titulo;

-- 9.7 Dois leitores com maior quantidade de emprestimos.

SELECT leitor.nome AS 'Leitor', COUNT(emprestimo.id_emprestimo) AS 'Quantidade de Emprestimos'
FROM leitor
JOIN emprestimo ON emprestimo.cod_leitor = leitor.cod_leitor
GROUP BY leitor.cod_leitor, leitor.nome
ORDER BY COUNT(emprestimo.id_emprestimo) DESC,
         leitor.nome ASC
LIMIT 2;

-- 9.8 Livro mais emprestado.

SELECT livro.titulo AS 'Titulo', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos'
FROM livro
LEFT JOIN emprestimo ON emprestimo.cod_livro = livro.cod_livro
GROUP BY livro.cod_livro, livro.titulo
ORDER BY COUNT(emprestimo.id_emprestimo) DESC,
         livro.titulo ASC
LIMIT 1;

-- 9.9 Leitores sem emprestimos.

SELECT leitor.nome AS 'Leitor', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos'
FROM leitor
LEFT JOIN emprestimo ON emprestimo.cod_leitor = leitor.cod_leitor
GROUP BY leitor.cod_leitor, leitor.nome
HAVING COUNT(emprestimo.id_emprestimo) = 0;

-- 9.10 Devolucao de um livro.
-- A trigger devolve o exemplar ao estoque automaticamente.

UPDATE emprestimo
SET data_devolucao = '2024-04-01'
WHERE id_emprestimo = 4
  AND data_devolucao IS NULL;

-- 9.11 Livros que nunca foram emprestados.

SELECT livro.titulo AS 'Titulo'
FROM livro
LEFT JOIN emprestimo ON livro.cod_livro = emprestimo.cod_livro
WHERE emprestimo.id_emprestimo IS NULL;


-- 9.12 Livros com emprestimos atualmente em aberto.

SELECT livro.titulo AS 'Titulo', COUNT(emprestimo.id_emprestimo) AS 'Emprestimos em Aberto'
FROM livro
JOIN emprestimo ON livro.cod_livro = emprestimo.cod_livro
WHERE emprestimo.data_devolucao IS NULL
GROUP BY livro.cod_livro, livro.titulo;

-- 9.13 Emprestimos em aberto e atrasados.
-- Prazo de devolucao: 14 dias.

SELECT leitor.nome AS 'Leitor', livro.titulo AS 'Titulo', emprestimo.data_emprestimo AS 'Data do Emprestimo',
    DATE_ADD(
        emprestimo.data_emprestimo,
        INTERVAL 14 DAY
    ) AS 'Data Prevista'
FROM emprestimo
JOIN leitor ON leitor.cod_leitor = emprestimo.cod_leitor
JOIN livro ON livro.cod_livro = emprestimo.cod_livro
WHERE emprestimo.data_devolucao IS NULL
  AND DATE_ADD(
      emprestimo.data_emprestimo,
      INTERVAL 14 DAY
  ) < CURDATE();

