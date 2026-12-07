
<h1 align="center">🗄️ Library Management System | Database</h1>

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
  <a href="README.pt-BR.md">🇧🇷 Português</a> | 🇺🇸 English | <a href="../README.md">🏠 Home</a>
</p>

---

## 📖 About the Project

The **Library Management System** database was developed as part of an academic project in the Computer Science undergraduate program, aiming to apply knowledge of data modeling, SQL language, and database management.

The system is designed to organize library information, enabling the storage and management of authors, readers, books, and loans.

The project uses **MySQL** and explores fundamental relational database concepts, including primary keys, foreign keys, relationships, queries, functions, and triggers.

---

## 🎯 Learning Objectives

During the development of this project, the following concepts are practiced:

- Database modeling.
- Identification of entities and attributes.
- Relationships between tables.
- Primary keys (`PRIMARY KEY`).
- Foreign keys (`FOREIGN KEY`).
- Integrity constraints.
- SQL and MySQL.
- DDL (*Data Definition Language*).
- DML (*Data Manipulation Language*).
- DQL (*Data Query Language*).
- Queries with `SELECT`, `WHERE`, and `ORDER BY`.
- Relationships with `JOIN` and `LEFT JOIN`.
- Grouping with `GROUP BY` and `HAVING`.
- Aggregate functions, such as `COUNT`.
- Triggers for automating operations.
- Book inventory control.

---

## 🗂️ Database Structure

The database uses five main tables:

| Table | Description |
| :--- | :--- |
| `autor` | Stores author data. |
| `leitor` | Stores registered reader data. |
| `livro` | Stores book information and available quantities. |
| `emprestimo` | Records book loans and returns. |
| `livro_autor` | Relates books and authors through an associative table. |

### 📋 1. `autor` Table

Stores information about authors registered in the library.

| Field | Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id_autor` | `INT` | `PRIMARY KEY` | Author identifier. |
| `nome` | `VARCHAR(100)` | — | Author name. |
| `idade` | `INT` | — | Author age. |

### 👤 2. `leitor` Table

Stores data about readers who can borrow books.

| Field | Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `cod_leitor` | `INT` | `PRIMARY KEY` | Reader identifier. |
| `cpf` | `VARCHAR(14)` | `UNIQUE` | Reader's CPF (tax ID), without duplicates. |
| `nome` | `VARCHAR(100)` | — | Reader name. |

### 📚 3. `livro` Table

Stores information about the books available in the system.

| Field | Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `cod_livro` | `INT` | `PRIMARY KEY` | Book identifier. |
| `titulo` | `VARCHAR(100)` | — | Book title. |
| `genero` | `VARCHAR(100)` | — | Literary genre. |
| `ano` | `INT` | — | Publication year. |
| `quantidade` | `INT` | `NOT NULL` | Quantity available for loan. |

> **Note:** the `quantidade` field represents available stock, being automatically updated by the loan and return triggers.

### 🔄 4. `emprestimo` Table

Records loans made by readers.

| Field | Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id_emprestimo` | `INT` | `PRIMARY KEY` | Loan identifier. |
| `data_emprestimo` | `DATE` | `NOT NULL` | Date the book was borrowed. |
| `data_devolucao` | `DATE` | `NULL` | Date the book was returned. |
| `cod_leitor` | `INT` | `FOREIGN KEY` | Reference to the reader. |
| `cod_livro` | `INT` | `FOREIGN KEY` | Reference to the book. |

The `data_devolucao` column accepts `NULL` values. This allows identifying loans that have not yet been completed:
- `NULL`: the book has not been returned yet.
- **Filled date**: the book has already been returned.

### 🔗 5. `livro_autor` Table

An associative table used to represent the many-to-many (`N:N`) relationship between books and authors.

| Field | Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id_autor` | `INT` | `PRIMARY KEY` / `FOREIGN KEY` | Reference to the author. |
| `cod_livro` | `INT` | `PRIMARY KEY` / `FOREIGN KEY` | Reference to the book. |

The primary key is composed of both fields `(id_autor, cod_livro)`, preventing the repetition of the same association between an author and a book.

This structure allows:
- A book to have more than one author.
- An author to be related to multiple books.

---

## 🔀 Table Relationships

The database features relationships of different cardinalities:

| Relationship | Cardinality | Implementation |
| :--- | :--- | :--- |
| **Author ↔ Book** | `N:N` | `livro_autor` table. |
| **Reader → Loan** | `1:N` | `cod_leitor` foreign key. |
| **Book → Loan** | `1:N` | `cod_livro` foreign key. |

### Simplified Representation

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

The `livro_autor` table resolves the `N:N` relationship between authors and books, while the `emprestimo` table records the association between a reader and a book in each loan operation.

---

## ⚙️ Implemented Features

### 1. Table Creation
The script uses `CREATE TABLE` to create the five tables and establish their respective primary and foreign keys.

### 2. Data Insertion
`INSERT INTO` commands are used to insert sample data. The initial dataset includes:

| Entity | Initial Records |
| :--- | :---: |
| Authors | 6 |
| Readers | 8 |
| Books | 11 |
| Book-author relationships | 12 |
| Loans | 15 |

> There are also **5 additional loans** inserted to test the triggers, totaling **20 loan records** after the full execution of the script.

### 3. Automatic Inventory Control
The system uses triggers to automatically update the available quantity of books.

#### Trigger 1 — `trg_emprestimo_diminuir_quantidade`
- Executed before inserting a loan (`BEFORE INSERT`).
- Checks the available quantity of the book.
- Verifies whether copies are available.
- Blocks the loan when the quantity is less than or equal to zero.
- Decreases stock by one unit when the loan can be completed.

If no copies are available, the system returns the message:
```text
Livro sem exemplares
```

#### Trigger 2 — `trg_emprestimo_devolucao`
- Executed after an update on the `emprestimo` table (`AFTER UPDATE`).
- Checks whether the return date was previously `NULL` and received a date.
- Increases the book's stock by one unit when the return is recorded.
- Prevents adding units again if the same record is updated after the return.

#### Inventory Control Rule

| Operation | Quantity Change |
| :--- | :---: |
| Loan completed | `-1` |
| Return recorded | `+1` |
| Loan attempt without stock | Operation blocked |

---

## 🔎 Developed SQL Queries

The project includes queries to extract information and generate reports on the stored data:

| # | Query | Concepts Used |
| :---: | :--- | :--- |
| **01** | List books and their respective authors. | `JOIN` |
| **02** | Query Romance genre books in chronological order. | `WHERE`, `ORDER BY` |
| **03** | List books with no available copies. | `WHERE` |
| **04** | Query loans with reader name, book title, and date. | `JOIN` |
| **05** | Count loans per book. | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| **06** | Count authors per book. | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| **07** | Identify readers with more than two loans. | `JOIN`, `GROUP BY`, `HAVING` |
| **08** | List books from most to least borrowed. | `LEFT JOIN`, `COUNT`, `ORDER BY` |
| **09** | Identify readers with no loans. | `LEFT JOIN`, `GROUP BY`, `HAVING` |
| **10** | Query books with open loans. | `JOIN`, `WHERE`, `GROUP BY` |
| **11** | Identify open and overdue loans. | `JOIN`, `DATE_ADD`, `CURDATE` |
| **12** | List books that have never been borrowed. | `LEFT JOIN`, `COUNT`, `GROUP BY` |
| **13** | Count how many books each author has. | `LEFT JOIN`, `COUNT`, `GROUP BY` |

### Examples of SQL Features Used

| Command / Function | Application |
| :--- | :--- |
| `SELECT` | Query information. |
| `FROM` | Define the source table. |
| `WHERE` | Filter records. |
| `JOIN` | Combine data from related tables. |
| `LEFT JOIN` | Preserve records even without a match in the other table. |
| `GROUP BY` | Group records. |
| `HAVING` | Filter grouped results. |
| `ORDER BY` | Sort results. |
| `COUNT()` | Count records. |
| `DATE_ADD()` | Add days to a date. |
| `CURDATE()` | Get the current date. |
| `SIGNAL SQLSTATE` | Raise a custom error inside the trigger. |

---

## 🧪 Performed Tests

The script includes test scenarios to verify the behavior of queries and triggers:

| Scenario | Objective |
| :--- | :--- |
| Reader with no loans | Verify the query for readers without loans. |
| Book never borrowed | Verify the query for books with no loan history. |
| Reader with repeated loans | Verify loan counting. |
| Open loans | Verify records with `data_devolucao` set to `NULL`. |
| Loan with available stock | Verify automatic quantity decrease. |
| Book return | Verify automatic quantity increase. |
| Loan without stock | Verify operation blocking. |
| Repeated return update | Verify that stock does not increase twice. |

> **Important:** initial loan records are inserted before creating the triggers to preserve the initial stock defined in the book records. After the triggers are created, new loans are inserted to test automatic inventory updates.

---

## 🛠️ Technologies & Tools

| Technology / Tool | Application |
| :--- | :--- |
| **MySQL** | Database management system. |
| **SQL** | Language used for data manipulation and querying. |
| **MySQL Workbench** | Database development and management tool. |
| **BR Modelo** | Conceptual and logical modeling. |
| **Git** | Version control. |
| **GitHub** | Code and documentation hosting. |

---

## 📁 File Organization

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

| File | Responsibility |
| :--- | :--- |
| `tables.sql` | Table and relationship creation. |
| `values.sql` | Sample data insertion. |
| `queries.sql` | SQL queries and reports. |
| `FullCode.sql` | Consolidated database script. |

---

## ▶️ How to Run the Project

### Prerequisites
- **MySQL** installed.
- **MySQL Workbench** or another MySQL-compatible environment.

### Execution Steps
1. Clone or download the repository.
2. Open **MySQL Workbench**.
3. Open the project's SQL files.
4. Run the table creation scripts.
5. Insert the sample data.
6. Run the triggers.
7. Run the queries to view the results.

### Recommended Execution Order
1. `tables.sql`
2. `values.sql`
3. `FullCode.sql` *(alternative to run the consolidated script)*
4. `queries.sql`

> `FullCode.sql` combines all parts of the project into a single script. Therefore, use it as an alternative to running the individual files, not as an extra step afterward.

> **Note:** in the current code, the `CREATE DATABASE biblioteca_tech` and `USE biblioteca_tech` commands are commented out. To create and select the database automatically, uncomment these two statements or create and select the database manually before running the tables.

---

## 🚧 Project Status

**In development.**

The database already includes the relational structure, sample data, relationships, inventory control triggers, and data extraction queries. New features and improvements may be added as the academic project evolves.

---

## 🎓 Academic Context

This project is part of my journey in the **Computer Science** undergraduate program. Its goal is to turn theoretical database knowledge into a practical application, building skills in modeling, information organization, data integrity, and SQL.

---

<p align="center">
  <strong>Learning by building, improving through practice.</strong>
</p>
<p align="center">
  Developed as part of my Computer Science learning journey.
</p>
