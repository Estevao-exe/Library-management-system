-- Situações de teste embutidas nos dados:
--   * o leitor 8 não tem empréstimos;
--   * o livro 11 nunca foi emprestado;
--   * o leitor 1 pegou o livro 1 duas vezes (empréstimos 1 e 2);
--   * os empréstimos 4 e 5 estão em aberto (data_devolucao NULL).
-- Estes INSERTs vêm ANTES dos triggers, para não mexer no estoque inicial.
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
  
-- =====================================================
-- 3. CRIACAO DAS TRIGGERS
-- =====================================================

-- Diminui o estoque quando um livro e emprestado.
-- Emprestimos ja devolvidos nao diminuem o estoque.

DELIMITER $$

CREATE TRIGGER trg_emprestimo_diminuir_quantidade
BEFORE INSERT ON emprestimo
FOR EACH ROW
BEGIN

    IF NEW.data_devolucao IS NULL THEN

        UPDATE livro
        SET quantidade = quantidade - 1
        WHERE cod_livro = NEW.cod_livro
          AND quantidade > 0;

        IF ROW_COUNT() = 0 THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Livro inexistente ou sem exemplares disponiveis';

        END IF;

    END IF;

END$$

DELIMITER ;


-- Impede alterar o livro de um emprestimo
-- e impede reabrir um emprestimo ja devolvido.

DELIMITER $$

CREATE TRIGGER trg_emprestimo_validar_atualizacao
BEFORE UPDATE ON emprestimo
FOR EACH ROW
BEGIN

    IF OLD.cod_livro <> NEW.cod_livro THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Nao e permitido alterar o livro de um emprestimo';

    END IF;

    IF OLD.data_devolucao IS NOT NULL
       AND NEW.data_devolucao IS NULL THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Nao e permitido reabrir um emprestimo devolvido';

    END IF;

END$$

DELIMITER ;


-- Devolve o exemplar ao estoque quando o livro e devolvido.

DELIMITER $$

CREATE TRIGGER trg_emprestimo_devolucao
AFTER UPDATE ON emprestimo
FOR EACH ROW
BEGIN

    IF OLD.data_devolucao IS NULL
       AND NEW.data_devolucao IS NOT NULL THEN

        UPDATE livro
        SET quantidade = quantidade + 1
        WHERE cod_livro = NEW.cod_livro;

    END IF;

END$$

DELIMITER ;

-- 4. INSERCAO DOS AUTORES

INSERT INTO autor (id_autor, nome, idade) VALUES
(1, 'Helena Duarte', 52),
(2, 'Rafael Monteiro', 47),
(3, 'Livia Campos', 61),
(4, 'Caio Nogueira', 39),
(5, 'Marina Teixeira', 58),
(6, 'Otavio Freitas', 66);

-- 5. INSERCAO DOS LEITORES

INSERT INTO leitor (cod_leitor, cpf, nome) VALUES
(1, '321.654.987-00', 'Beatriz Alves'),
(2, '456.789.123-00', 'Lucas Martins'),
(3, '789.123.456-00', 'Camila Rocha'),
(4, '234.567.891-00', 'Pedro Costa'),
(5, '567.891.234-00', 'Julia Ribeiro'),
(6, '891.234.567-00', 'Mateus Ferreira'),
(7, '678.912.345-00', 'Sofia Mendes'),
(8, '912.345.678-00', 'Enzo Carvalho');

-- 6. INSERCAO DOS LIVROS

INSERT INTO livro (cod_livro, titulo, genero, ano, quantidade) VALUES
(1, 'Caminhos de Outono', 'Romance', 2018, 3),
(2, 'A Cidade e o Silencio', 'Drama', 2020, 2),
(3, 'Jardim das Estrelas', 'Fantasia', 2017, 4),
(4, 'Cartas ao Amanha', 'Romance', 2021, 2),
(5, 'O Mapa das Aguas', 'Aventura', 2019, 3),
(6, 'Os gulosos gulosinhos', 'Poesia', 2016, 2),
(7, 'Vento do Norte', 'Misterio', 2022, 3),
(8, 'A Ultima Estacao', 'Drama', 2015, 2),
(9, 'Contos da Serra', 'Contos', 2014, 0),
(10, 'O Relogio de Areia', 'Fantasia', 2023, 1),
(11, 'Segredos do Horizonte', 'Aventura', 2024, 2);


-- 7. RELACIONAMENTO ENTRE LIVROS E AUTORES

-- O livro 1 possui dois autores.
-- O autor 1 tambem escreveu o livro 2.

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


-- 8. INSERCAO DOS EMPRESTIMOS

-- O leitor 8 nao possui emprestimos.
-- O livro 11 nunca foi emprestado.
-- Os emprestimos 4 e 5 estao inicialmente em aberto.
-- Os emprestimos 1 e 2 representam duas retiradas
-- diferentes do livro 1 pelo mesmo leitor.

INSERT INTO emprestimo (id_emprestimo, data_emprestimo, data_devolucao,
 cod_leitor, cod_livro) VALUES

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


-- Cinco novos emprestimos.
-- A trigger desconta o estoque automaticamente.

INSERT INTO emprestimo
(id_emprestimo, data_emprestimo, data_devolucao,
 cod_leitor, cod_livro)
VALUES

(16, '2024-05-02', NULL, 1, 1),
(17, '2024-05-03', NULL, 2, 3),
(18, '2024-05-04', NULL, 3, 5),
(19, '2024-05-05', NULL, 4, 7),
(20, '2024-05-06', NULL, 5, 10);
