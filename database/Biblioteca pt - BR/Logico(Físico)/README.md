<h1 align="center">🗄️ Library Management System | Banco de Dados</h1>

<p align="center">
  <strong>Database Project • Computer Science • 2nd Semester</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL"/>
  <img src="https://img.shields.io/badge/Language-SQL-CC2927?style=for-the-badge&logo=databricks&logoColor=white" alt="SQL"/>
  <img src="https://img.shields.io/badge/Status-In%20Development-yellow?style=for-the-badge" alt="Status"/>
  <img src="https://img.shields.io/badge/Project-Academic-blueviolet?style=for-the-badge" alt="Academic Project"/>
</p>

<p align="center">
  🇧🇷 Português | <a href="README.en.md">🇺🇸 English</a> | <a href="../README.md">🏠 Início</a>
</p>

---

## 📖 Sobre o projeto

O banco de dados do **Library Management System** foi desenvolvido como parte de um projeto acadêmico do curso de Ciência da Computação, com o objetivo de aplicar conhecimentos de modelagem de dados, linguagem SQL e gerenciamento de banco de dados.

O sistema tem como finalidade organizar as informações de uma biblioteca, permitindo o armazenamento e o gerenciamento de autores, leitores, livros e empréstimos.

O projeto utiliza o **MySQL** e explora conceitos fundamentais de banco de dados relacionais, incluindo chaves primárias, chaves estrangeiras, relacionamentos, consultas, funções e triggers.

---

## 🎯 Objetivos de aprendizagem

Durante o desenvolvimento deste projeto, são trabalhados os seguintes conceitos:

- Modelagem de banco de dados.
- Identificação de entidades e atributos.
- Relacionamentos entre tabelas.
- Chaves primárias (`PRIMARY KEY`).
- Chaves estrangeiras (`FOREIGN KEY`).
- Restrições de integridade.
- SQL e MySQL.
- DDL (*Data Definition Language*).
- DML (*Data Manipulation Language*).
- DQL (*Data Query Language*).
- Consultas com `SELECT`, `WHERE` e `ORDER BY`.
- Relacionamentos com `JOIN` e `LEFT JOIN`.
- Agrupamentos com `GROUP BY` e `HAVING`.
- Funções de agregação, como `COUNT`.
- Triggers para automatização de operações.
- Controle de estoque de livros.

---

## 🗂️ Estrutura do banco de dados

O banco de dados utiliza cinco tabelas principais:

| Tabela | Descrição |
| :--- | :--- |
| `autor` | Armazena os dados dos autores. |
| `leitor` | Armazena os dados dos leitores cadastrados. |
| `livro` | Armazena as informações dos livros e suas quantidades disponíveis. |
| `emprestimo` | Registra os empréstimos e as devoluções de livros. |
| `livro_autor` | Relaciona livros e autores por meio de uma tabela associativa. |

### 📋 1. Tabela `autor`

Armazena as informações dos autores cadastrados na biblioteca.

| Campo | Tipo | Restrição | Descrição |
| :--- | :--- | :--- | :--- |
| `id_autor` | `INT` | `PRIMARY KEY` | Identificador do autor. |
| `nome` | `VARCHAR(100)` | — | Nome do autor. |
| `idade` | `INT` | — | Idade do autor. |

### 👤 2. Tabela `leitor`

Armazena os dados dos leitores que podem realizar empréstimos.

| Campo | Tipo | Restrição | Descrição |
| :--- | :--- | :--- | :--- |
| `cod_leitor` | `INT` | `PRIMARY KEY` | Identificador do leitor. |
| `cpf` | `VARCHAR(14)` | `UNIQUE` | CPF do leitor, sem duplicidade. |
| `nome` | `VARCHAR(100)` | — | Nome do leitor. |

### 📚 3. Tabela `livro`

Armazena as informações dos livros disponíveis no sistema.

| Campo | Tipo | Restrição | Descrição |
| :--- | :--- | :--- | :--- |
| `cod_livro` | `INT` | `PRIMARY KEY` | Identificador do livro. |
| `titulo` | `VARCHAR(100)` | — | Título do livro. |
| `genero` | `VARCHAR(100)` | — | Gênero literário. |
| `ano` | `INT` | — | Ano de publicação. |
| `quantidade` | `INT` | `NOT NULL` | Quantidade disponível para empréstimo. |

> **Observação:** o campo `quantidade` representa o estoque disponível, sendo atualizado automaticamente pelos triggers de empréstimo e devolução.

### 🔄 4. Tabela `emprestimo`

Registra os empréstimos realizados pelos leitores.

| Campo | Tipo | Restrição | Descrição |
| :--- | :--- | :--- | :--- |
| `id_emprestimo` | `INT` | `PRIMARY KEY` | Identificador do empréstimo. |
| `data_emprestimo` | `DATE` | `NOT NULL` | Data em que o livro foi emprestado. |
| `data_devolucao` | `DATE` | `NULL` | Data da devolução do livro. |
| `cod_leitor` | `INT` | `FOREIGN KEY` | Referência ao leitor. |
| `cod_livro` | `INT` | `FOREIGN KEY` | Referência ao livro. |

A coluna `data_devolucao` aceita valores `NULL`. Isso permite identificar empréstimos que ainda não foram finalizados:
- `NULL`: o livro ainda não foi devolvido.
- **Data preenchida**: o livro já foi devolvido.

### 🔗 5. Tabela `livro_autor`

É uma tabela associativa utilizada para representar o relacionamento muitos-para-muitos (`N:N`) entre livros e autores.

| Campo | Tipo | Restrição | Descrição |
| :--- | :--- | :--- | :--- |
| `id_autor` | `INT` | `PRIMARY KEY` / `FOREIGN KEY` | Referência ao autor. |
| `cod_livro` | `INT` | `PRIMARY KEY` / `FOREIGN KEY` | Referência ao livro. |

A chave primária é composta pelos dois campos `(id_autor, cod_livro)`, impedindo a repetição da mesma associação entre um autor e um livro.

Essa estrutura permite que:
- Um livro tenha mais de um autor.
- Um autor esteja relacionado a vários livros.

---

## 🔀 Relacionamentos entre as tabelas

O banco de dados possui relacionamentos de diferentes cardinalidades:

| Relacionamento | Cardinalidade | Implementação |
| :--- | :--- | :--- |
| **Autor ↔ Livro** | `N:N` | Tabela `livro_autor`. |
| **Leitor → Empréstimo** | `1:N` | Chave estrangeira `cod_leitor`. |
| **Livro → Empréstimo** | `1:N` | Chave estrangeira `cod_livro`. |

### Representação simplificada

```text
AUTOR
  |
  | 1:N
  |
LIVRO_AUTOR
  |
  | N:1
  |
LIVRO
  |
  | 1:N
  |
EMPRESTIMO
  |
  | N:1
  |
LEITOR
```

A tabela `livro_autor` resolve o relacionamento `N:N` entre autores e livros. Já a tabela `emprestimo` registra a associação entre um leitor e um livro em cada operação de empréstimo.

---

## ⚙️ Funcionalidades implementadas

### 1. Criação das tabelas
O script utiliza `CREATE TABLE` para criar as cinco tabelas e estabelecer as respectivas chaves primárias e estrangeiras.

### 2. Inserção de dados
São utilizados comandos `INSERT INTO` para inserir dados de exemplo. Os dados iniciais incluem:

| Entidade | Registros iniciais |
| :--- | :---: |
| Autores | 6 |
| Leitores | 8 |
| Livros | 11 |
| Relações entre livros e autores | 12 |
| Empréstimos | 15 |

> Também existem **5 empréstimos adicionais** inseridos para testar os triggers, totalizando **20 registros de empréstimos** após a execução completa do script.

### 3. Controle automático de estoque
O sistema utiliza triggers para atualizar automaticamente a quantidade disponível de livros.

#### Trigger 1 — `trg_emprestimo_diminuir_quantidade`
- Executado antes de inserir um empréstimo (`BEFORE INSERT`).
- Consulta a quantidade disponível do livro.
- Verifica se existem exemplares disponíveis.
- Impede o empréstimo quando a quantidade é menor ou igual a zero.
- Diminui o estoque em uma unidade quando o empréstimo pode ser realizado.

Caso não existam exemplares disponíveis, o sistema retorna a mensagem:
```text
Livro sem exemplares
```

#### Trigger 2 — `trg_emprestimo_devolucao`
- Executado após uma atualização na tabela `emprestimo` (`AFTER UPDATE`).
- Verifica se a data de devolução anteriormente era `NULL` e passou a receber uma data.
- Aumenta o estoque do livro em uma unidade quando a devolução é registrada.
- Evita adicionar unidades novamente caso o mesmo registro seja atualizado depois da devolução.

#### Regra de controle de estoque

| Operação | Alteração na quantidade |
| :--- | :---: |
| Empréstimo realizado | `-1` |
| Devolução registrada | `+1` |
| Tentativa de empréstimo sem estoque | Operação bloqueada |

---

## 🔎 Consultas SQL desenvolvidas

O projeto apresenta consultas para extrair informações e gerar relatórios sobre os dados armazenados:

| Nº | Consulta | Conceitos utilizados |
| :---: | :--- | :--- |
| **01** | Listar livros e seus respectivos autores. | `JOIN` |
| **02** | Consultar livros do gênero Romance em ordem cronológica. | `WHERE`, `ORDER BY` |
| **03** | Listar livros sem exemplares disponíveis. | `WHERE` |
| **04** | Consultar empréstimos com nome do leitor, título do livro e data. | `JOIN` |
| **05** | Contabilizar empréstimos por livro. | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| **06** | Contabilizar autores por livro. | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| **07** | Identificar leitores com mais de dois empréstimos. | `JOIN`, `GROUP BY`, `HAVING` |
| **08** | Listar livros do mais para o menos emprestado. | `LEFT JOIN`, `COUNT`, `ORDER BY` |
| **09** | Identificar leitores sem empréstimos. | `LEFT JOIN`, `GROUP BY`, `HAVING` |
| **10** | Consultar livros com empréstimos em aberto. | `JOIN`, `WHERE`, `GROUP BY` |
| **11** | Identificar empréstimos em aberto e atrasados. | `JOIN`, `DATE_ADD`, `CURDATE` |
| **12** | Listar livros que nunca foram emprestados. | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| **13** | Contabilizar quantos livros cada autor possui. | `LEFT JOIN`, `COUNT`, `GROUP BY` |

### Exemplos de recursos SQL utilizados

| Comando / função | Aplicação |
| :--- | :--- |
| `SELECT` | Consultar informações. |
| `FROM` | Definir a tabela de origem. |
| `WHERE` | Filtrar registros. |
| `JOIN` | Combinar dados de tabelas relacionadas. |
| `LEFT JOIN` | Preservar registros mesmo sem correspondência na outra tabela. |
| `GROUP BY` | Agrupar registros. |
| `HAVING` | Filtrar resultados agrupados. |
| `ORDER BY` | Ordenar resultados. |
| `COUNT()` | Contabilizar registros. |
| `DATE_ADD()` | Adicionar dias a uma data. |
| `CURDATE()` | Obter a data atual. |
| `SIGNAL SQLSTATE` | Gerar um erro personalizado no trigger. |

---

## 🧪 Testes realizados

O script contém situações de teste para verificar o funcionamento das consultas e dos triggers:

| Situação | Objetivo |
| :--- | :--- |
| Leitor sem empréstimos | Verificar a consulta de leitores sem empréstimos. |
| Livro nunca emprestado | Verificar a consulta de livros sem histórico de empréstimos. |
| Leitor com empréstimos repetidos | Verificar a contagem de empréstimos. |
| Empréstimos em aberto | Verificar registros com `data_devolucao` `NULL`. |
| Empréstimo com estoque disponível | Verificar a diminuição automática da quantidade. |
| Devolução de livro | Verificar o aumento automático da quantidade. |
| Empréstimo sem estoque | Verificar o bloqueio da operação. |
| Atualização repetida de devolução | Verificar se o estoque não aumenta duas vezes. |

> **Importante:** os dados iniciais de empréstimos são inseridos antes da criação dos triggers, para preservar o estoque inicial definido nos registros de livros. Depois da criação dos triggers, novos empréstimos são inseridos para testar a atualização automática do estoque.

---

## 🛠️ Tecnologias e ferramentas

| Tecnologia / Ferramenta | Aplicação |
| :--- | :--- |
| **MySQL** | Sistema gerenciador de banco de dados. |
| **SQL** | Linguagem utilizada para manipulação e consulta dos dados. |
| **MySQL Workbench** | Ferramenta de desenvolvimento e gerenciamento de bancos de dados. |
| **BR Modelo** | Modelagem conceitual e lógica. |
| **Git** | Controle de versão. |
| **GitHub** | Hospedagem do código e documentação. |

---

## 📁 Organização dos arquivos

```text
database/
│
├── README.md
├── README.pt-BR.md
├── README.en.md
│
├── tables.sql
├── values.sql
├── queries.sql
└── FullCode.sql
```

| Arquivo | Responsabilidade |
| :--- | :--- |
| `tables.sql` | Criação das tabelas e dos relacionamentos. |
| `values.sql` | Inserção dos dados de exemplo. |
| `queries.sql` | Consultas e relatórios SQL. |
| `FullCode.sql` | Script consolidado do banco de dados. |

---

## ▶️ Como executar o projeto

### Pré-requisitos
- **MySQL** instalado.
- **MySQL Workbench** ou outro ambiente compatível com MySQL.
- Ou em um GDB como o **OneCompiler** ou **GDB Online Debugger**, abra-o e coloque o arquivo "FullCode.sql" nele e rode

### Passos para execução
1. Clone ou baixe o repositório.
2. Abra o **MySQL Workbench**.
3. Abra os arquivos SQL do projeto.
4. Execute os scripts de criação das tabelas.
5. Insira os dados de exemplo.
6. Execute os triggers.
7. Execute as consultas para visualizar os resultados.

### Ordem recomendada de execução
1. `tables.sql`
2. `values.sql`
3. `FullCode.sql` *(alternativa para executar o script consolidado)*
4. `queries.sql`

> O `FullCode.sql` reúne as partes do projeto em um único script. Portanto, utilize-o como alternativa à execução dos arquivos separados, e não como uma etapa adicional depois deles.

> **Observação:** no código atual, os comandos `CREATE DATABASE biblioteca_tech` e `USE biblioteca_tech` estão comentados. Para criar e selecionar o banco automaticamente, é necessário retirar os comentários dessas duas instruções ou criar e selecionar o banco manualmente antes de executar as tabelas.

---

## 🚧 Status do projeto

**Em desenvolvimento.**

O banco de dados já possui estrutura relacional, dados de exemplo, relacionamentos, triggers de controle de estoque e consultas para extração de informações. Novas funcionalidades e melhorias poderão ser incorporadas conforme a evolução do projeto acadêmico.

---

## 🎓 Contexto acadêmico

Este projeto faz parte da minha jornada na graduação em **Ciência da Computação**. Seu objetivo é transformar os conhecimentos teóricos de banco de dados em uma aplicação prática, desenvolvendo habilidades em modelagem, organização de informações, integridade de dados e linguagem SQL.

---

<p align="center">
  <strong>Learning by building, improving through practice.</strong>
</p>
<p align="center">
  Desenvolvido como parte da minha jornada de aprendizado em Ciência da Computação.
</p>
