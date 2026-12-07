-- Test scenarios included in the sample data:
--   * reader 8 has no loans;
--   * book 11 has never been loaned;
--   * reader 1 borrowed book 1 twice (loans 1 and 2);
--   * loans 4 and 5 are currently open (return_date is NULL).
-- These INSERTs run BEFORE the triggers so the initial inventory is unchanged.
INSERT INTO loan (loan_id, loan_date, return_date, reader_id, book_id) VALUES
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
-- 3. TRIGGER CREATION
-- =====================================================

-- Decrease inventory when a book is loaned.
-- Already returned loans do not decrease inventory.

DELIMITER $$

CREATE TRIGGER trg_loan_decrease_quantity
BEFORE INSERT ON loan
FOR EACH ROW
BEGIN

    IF NEW.return_date IS NULL THEN

        UPDATE book
        SET quantity = quantity - 1
        WHERE book_id = NEW.book_id
          AND quantity > 0;

        IF ROW_COUNT() = 0 THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Book does not exist or no copies are available';

        END IF;

    END IF;

END$$

DELIMITER ;


-- Prevent changing the book on a loan
-- and prevent reopening a loan that has already been returned.

DELIMITER $$

CREATE TRIGGER trg_loan_validate_update
BEFORE UPDATE ON loan
FOR EACH ROW
BEGIN

    IF OLD.book_id <> NEW.book_id THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Changing the book on a loan is not allowed';

    END IF;

    IF OLD.return_date IS NOT NULL
       AND NEW.return_date IS NULL THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'A returned loan cannot be reopened';

    END IF;

END$$

DELIMITER ;


-- Return the copy to inventory when a book is returned.

DELIMITER $$

CREATE TRIGGER trg_loan_return
AFTER UPDATE ON loan
FOR EACH ROW
BEGIN

    IF OLD.return_date IS NULL
       AND NEW.return_date IS NOT NULL THEN

        UPDATE book
        SET quantity = quantity + 1
        WHERE book_id = NEW.book_id;

    END IF;

END$$

DELIMITER ;

-- 4. INSERT AUTHORS

INSERT INTO author (author_id, name, age) VALUES
(1, 'Helena Duarte', 52),
(2, 'Rafael Monteiro', 47),
(3, 'Livia Campos', 61),
(4, 'Caio Nogueira', 39),
(5, 'Marina Teixeira', 58),
(6, 'Otavio Freitas', 66);

-- 5. INSERT READERS

INSERT INTO reader (reader_id, cpf, name) VALUES
(1, '321.654.987-00', 'Beatriz Alves'),
(2, '456.789.123-00', 'Lucas Martins'),
(3, '789.123.456-00', 'Camila Rocha'),
(4, '234.567.891-00', 'Pedro Costa'),
(5, '567.891.234-00', 'Julia Ribeiro'),
(6, '891.234.567-00', 'Mateus Ferreira'),
(7, '678.912.345-00', 'Sofia Mendes'),
(8, '912.345.678-00', 'Enzo Carvalho');

-- 6. INSERT BOOKS

INSERT INTO book (book_id, title, genre, publication_year, quantity) VALUES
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


-- 7. BOOK-AUTHOR RELATIONSHIPS

-- Book 1 has two authors.
-- Author 1 also wrote book 2.

INSERT INTO book_author (author_id, book_id) VALUES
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


-- 8. INSERT LOANS

-- Reader 8 has no loans.
-- Book 11 has never been loaned.
-- Loans 4 and 5 are initially open.
-- Loans 1 and 2 represent two separate loans of book 1 by the same reader.

INSERT INTO loan (loan_id, loan_date, return_date, reader_id, book_id) VALUES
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


-- Five new loans.
-- The trigger automatically decreases inventory.

INSERT INTO loan
(loan_id, loan_date, return_date, reader_id, book_id)
VALUES
(16, '2024-05-02', NULL, 1, 1),
(17, '2024-05-03', NULL, 2, 3),
(18, '2024-05-04', NULL, 3, 5),
(19, '2024-05-05', NULL, 4, 7),
(20, '2024-05-06', NULL, 5, 10);
