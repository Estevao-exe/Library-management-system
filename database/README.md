# Library Management System

Sistema de gerenciamento de biblioteca desenvolvido como projeto de estudo, utilizando linguagem C e banco de dados MySQL.

## Sobre o projeto

O objetivo é desenvolver um sistema capaz de gerenciar livros, autores, leitores e empréstimos, aplicando conceitos de programação e modelagem de banco de dados.

## Tecnologias utilizadas

- C
- MySQL
- SQL

## Funcionalidades

- Cadastro de livros
- Listagem e consulta de livros
- Gerenciamento de autores
- Gerenciamento de leitores
- Controle de empréstimos e devoluções
- Controle de estoque de livros
- Consultas e relatórios SQL

## Banco de dados

O banco de dados foi desenvolvido em MySQL e possui cinco tabelas principais:

- `autor`
- `leitor`
- `livro`
- `emprestimo`
- `livro_autor`

Também foram implementados relacionamentos com chaves primárias e estrangeiras, triggers para controle de estoque e consultas SQL.

## Estrutura do projeto

```text
Library-management-system/
├── database/
│   ├── tables.sql
│   ├── values.sql
│   ├── queries.sql
│   └── FullCode.sql
├── src/
└── README.md
```

## Objetivo acadêmico

Projeto desenvolvido para praticar lógica de programação, linguagem C, modelagem de dados, SQL e desenvolvimento de sistemas.

## Status

Em desenvolvimento.
