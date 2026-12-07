-- CREATE DATABASE tech_library;
-- USE tech_library;

-- 1. TABLES
CREATE TABLE author (
  author_id INT PRIMARY KEY,
  name VARCHAR(100),
  age INT -- A birth date would be a better long-term choice.
);

CREATE TABLE reader (
  reader_id INT PRIMARY KEY,
  cpf VARCHAR(14) UNIQUE,
  name VARCHAR(100)
);

CREATE TABLE book (
  book_id INT PRIMARY KEY,
  title VARCHAR(100),
  genre VARCHAR(100),
  publication_year INT,
  quantity INT NOT NULL
);

-- Many-to-many relationship between readers and books, with its own attributes.
-- return_date is NULL while the book has not been returned.
CREATE TABLE loan (
  loan_id INT PRIMARY KEY,
  loan_date DATE NOT NULL,
  return_date DATE NULL,
  reader_id INT NOT NULL,
  book_id INT NOT NULL,
  FOREIGN KEY (reader_id) REFERENCES reader (reader_id),
  FOREIGN KEY (book_id) REFERENCES book (book_id)
);

-- Junction table for the many-to-many relationship between books and authors.
-- The primary key is composed of both foreign keys.
CREATE TABLE book_author (
  author_id INT,
  book_id INT,
  PRIMARY KEY (author_id, book_id),
  FOREIGN KEY (author_id) REFERENCES author (author_id),
  FOREIGN KEY (book_id) REFERENCES book (book_id)
);

-- ---------------------------------------------------------------------
-- 2. SAMPLE DATA
-- Insert parent tables (author, reader, book) before tables with foreign keys
-- (book_author, loan).

INSERT INTO author (author_id, name, age) VALUES
  (1, 'Helena Duarte', 52),
  (2, 'Rafael Monteiro', 47),
  (3, 'Lívia Campos', 61),
  (4, 'Caio Nogueira', 39),
  (5, 'Marina Teixeira', 58),
  (6, 'Otávio Freitas', 66);

INSERT INTO reader (reader_id, cpf, name) VALUES
  (1, '321.654.987-00', 'Beatriz Alves'),
  (2, '456.789.123-00', 'Lucas Martins'),
  (3, '789.123.456-00', 'Camila Rocha'),
  (4, '234.567.891-00', 'Pedro Costa'),
  (5, '567.891.234-00', 'Júlia Ribeiro'),
  (6, '891.234.567-00', 'Mateus Ferreira'),
  (7, '678.912.345-00', 'Sofia Mendes'),
  (8, '912.345.678-00', 'Enzo Carvalho');

INSERT INTO book (book_id, title, genre, publication_year, quantity) VALUES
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

-- Book 1 has two authors; author 1 wrote books 1 and 2.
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

-- Test scenarios included in the sample data:
--   * reader 8 has no loans;
--   * book 11 has never been loaned;
--   * reader 1 borrowed book 1 twice (loans 1 and 2);
--   * loans 4 and 5 are open (return_date is NULL).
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

-- ---------------------------------------------------------------------
-- 3. TRIGGERS
-- Inventory rule: loaned -1, returned +1.
-- ---------------------------------------------------------------------

-- Before inserting a loan, reject it if no copies are available and
-- decrease the book's inventory.
DELIMITER $$
CREATE TRIGGER trg_loan_decrease_quantity
BEFORE INSERT ON loan
FOR EACH ROW
BEGIN
  DECLARE v_quantity INT;

  SELECT quantity INTO v_quantity
  FROM book
  WHERE book_id = NEW.book_id;

  IF v_quantity <= 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Book has no copies available';
  END IF;

  UPDATE book
  SET quantity = quantity - 1
  WHERE book_id = NEW.book_id;
END$$
DELIMITER ;

-- When return_date changes from NULL, put the copy back on the shelf.
-- Comparing OLD and NEW prevents incrementing twice on repeated updates.
DELIMITER $$
CREATE TRIGGER trg_loan_return
AFTER UPDATE ON loan
FOR EACH ROW
BEGIN
  IF OLD.return_date IS NULL AND NEW.return_date IS NOT NULL THEN
    UPDATE book
    SET quantity = quantity + 1
    WHERE book_id = NEW.book_id;
  END IF;
END$$
DELIMITER ;

-- Test the loan trigger: insert five new open loans.
-- Inventory decreases for books 1, 3, 5, 7, and 10 (book 10 reaches 0).
INSERT INTO loan (loan_id, loan_date, return_date, reader_id, book_id) VALUES
  (16, '2024-05-02', NULL, 1, 1),
  (17, '2024-05-03', NULL, 2, 3),
  (18, '2024-05-04', NULL, 3, 5),
  (19, '2024-05-05', NULL, 4, 7),
  (20, '2024-05-06', NULL, 5, 10);

-- Test the return trigger: loan 4 is returned and book 3's inventory
-- increases by 1. Running this UPDATE again does not increment it again.
UPDATE loan
SET return_date = '2024-04-01'
WHERE loan_id = 4;

-- Check inventory.
SELECT book_id, title, quantity
FROM book
ORDER BY book_id;

-- Test the no-copies condition (run separately): this should raise the
-- 'Book has no copies available' error because book 10 has quantity 0.
-- INSERT INTO loan (loan_id, loan_date, return_date, reader_id, book_id)
-- VALUES (21, '2024-05-07', NULL, 6, 10);

-- ---------------------------------------------------------------------
-- 4. QUERIES
-- ---------------------------------------------------------------------

-- 4.1 JOIN: each book with each of its authors.
-- A book with two authors appears in two rows.
SELECT book.title AS 'Title', author.name AS 'Author'
FROM book
JOIN book_author ON book.book_id = book_author.book_id
JOIN author ON author.author_id = book_author.author_id;

-- 4.2 WHERE + ORDER BY: Romance books, from oldest to newest.
SELECT title AS 'Title', genre AS 'Genre', publication_year AS 'Year', quantity AS 'Quantity'
FROM book
WHERE genre = 'Romance'
ORDER BY publication_year ASC;

-- 4.3 Books with no copies available.
SELECT title AS 'Title', genre AS 'Genre', publication_year AS 'Year', quantity AS 'Quantity'
FROM book
WHERE quantity = 0;

-- 4.4 JOIN: loans with the reader's name, book title, and loan date.
SELECT reader.name AS 'Reader Name', book.title AS 'Title', loan.loan_date AS 'Loan Date'
FROM loan
JOIN reader ON loan.reader_id = reader.reader_id
JOIN book ON loan.book_id = book.book_id;

-- 4.5 LEFT JOIN + COUNT: number of loans per book.
-- COUNT(column) ignores NULL, so books with no loans appear with 0.
SELECT book.title AS 'Title', COUNT(loan.loan_id) AS 'Loans'
FROM book
LEFT JOIN loan ON loan.book_id = book.book_id
GROUP BY book.book_id, book.title
ORDER BY book.title;

-- Number of authors per book.
SELECT book.title AS 'Title', COUNT(book_author.author_id) AS 'Authors'
FROM book
LEFT JOIN book_author ON book_author.book_id = book.book_id
GROUP BY book.book_id, book.title
ORDER BY book.title;

-- Readers with more than 2 loans.
SELECT reader.name AS 'Reader', COUNT(loan.loan_id) AS 'Number of Loans'
FROM reader
JOIN loan ON loan.reader_id = reader.reader_id
GROUP BY reader.reader_id, reader.name
HAVING COUNT(loan.loan_id) > 2
ORDER BY COUNT(loan.loan_id) DESC;

-- 4.8 Books ranked from most to least loaned.
SELECT book.title AS 'Title', COUNT(loan.loan_id) AS 'Loans'
FROM book
LEFT JOIN loan ON loan.book_id = book.book_id
GROUP BY book.book_id, book.title
ORDER BY COUNT(loan.loan_id) DESC;

-- Readers with no loans.
SELECT reader.name AS 'Reader', COUNT(loan.loan_id) AS 'Loans'
FROM reader
LEFT JOIN loan ON loan.reader_id = reader.reader_id
GROUP BY reader.reader_id, reader.name
HAVING COUNT(loan.loan_id) = 0;

-- 4.10 Books with open loans.
SELECT book.title AS 'Title', COUNT(loan.loan_id) AS 'Open Loans'
FROM book
JOIN loan ON loan.book_id = book.book_id
WHERE loan.return_date IS NULL
GROUP BY book.book_id, book.title;

-- 4.11 Open and overdue loans (14-day loan period).
SELECT reader.name AS 'Reader',
       book.title AS 'Title',
       loan.loan_date AS 'Loan Date',
       DATE_ADD(loan.loan_date, INTERVAL 14 DAY) AS 'Due Date'
FROM loan
JOIN reader ON reader.reader_id = loan.reader_id
JOIN book ON book.book_id = loan.book_id
WHERE loan.return_date IS NULL
  AND DATE_ADD(loan.loan_date, INTERVAL 14 DAY) < CURDATE();

-- Books that have never been loaned: title and genre.
SELECT book.title AS 'Title', book.genre AS 'Genre', COUNT(loan.loan_id) AS 'Loan Count'
FROM book
LEFT JOIN loan ON loan.book_id = book.book_id
WHERE loan.loan_date IS NULL
GROUP BY book.book_id, book.title, book.genre;

-- Number of books per author.
SELECT author.name AS 'Authors', COUNT(book_author.book_id) AS 'Number of Books'
FROM author
LEFT JOIN book_author ON book_author.author_id = author.author_id
GROUP BY author.author_id, author.name
ORDER BY author.name;
