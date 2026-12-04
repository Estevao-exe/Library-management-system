-- CREATE DATABASE biblioteca_tech;
-- USE biblioteca_tech;


-- =====================================================
-- 2. CRIACAO DAS TABELAS

CREATE TABLE autor (
    id_autor INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    CHECK (idade >= 0)
);

CREATE TABLE leitor (
    cod_leitor INT PRIMARY KEY,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE livro (
    cod_livro INT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    genero VARCHAR(100) NOT NULL,
    ano INT NOT NULL,
    quantidade INT NOT NULL,
    CHECK (ano > 0),
    CHECK (quantidade >= 0)
);

CREATE TABLE emprestimo (
    id_emprestimo INT PRIMARY KEY,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE NULL,
    cod_leitor INT NOT NULL,
    cod_livro INT NOT NULL,

    FOREIGN KEY (cod_leitor) REFERENCES leitor (cod_leitor),
    FOREIGN KEY (cod_livro) REFERENCES livro (cod_livro),
    CHECK (
        data_devolucao IS NULL
        OR data_devolucao >= data_emprestimo
    )
);

CREATE TABLE livro_autor (
    id_autor INT NOT NULL,
    cod_livro INT NOT NULL,

    PRIMARY KEY (id_autor, cod_livro),
    FOREIGN KEY (id_autor) REFERENCES autor (id_autor),
    FOREIGN KEY (cod_livro) REFERENCES livro (cod_livro)
);
