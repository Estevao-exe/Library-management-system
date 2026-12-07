-- CREATE DATABASE tech_library;
-- USE tech_library;

-- =====================================================
-- 2. TABLE CREATION

CREATE TABLE author (
    author_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    CHECK (age >= 0)
);

CREATE TABLE reader (
    reader_id INT PRIMARY KEY,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE book (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    genre VARCHAR(100) NOT NULL,
    publication_year INT NOT NULL,
    quantity INT NOT NULL,
    CHECK (publication_year > 0),
    CHECK (quantity >= 0)
);

CREATE TABLE loan (
    loan_id INT PRIMARY KEY,
    loan_date DATE NOT NULL,
    return_date DATE NULL,
    reader_id INT NOT NULL,
    book_id INT NOT NULL,

    FOREIGN KEY (reader_id) REFERENCES reader (reader_id),
    FOREIGN KEY (book_id) REFERENCES book (book_id),
    CHECK (
        return_date IS NULL
        OR return_date >= loan_date
    )
);

CREATE TABLE book_author (
    author_id INT NOT NULL,
    book_id INT NOT NULL,

    PRIMARY KEY (author_id, book_id),
    FOREIGN KEY (author_id) REFERENCES author (author_id),
    FOREIGN KEY (book_id) REFERENCES book (book_id)
);
