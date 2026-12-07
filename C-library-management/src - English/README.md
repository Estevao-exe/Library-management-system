# Library Management System (CRUD in C)

A command-line library management system built in C that implements complete **CRUD** (Create, Read, Update, Delete) operations using in-memory `struct` arrays.

## Features

- **Register Book:** Add a new book with a unique code, title, author, publication year, and stock quantity (up to `MAX_BOOKS`).
- **List All Books:** Display all registered books along with the total count.
- **Search Book:** Find books by **Code**, **Title**, or **Author**.
- **Edit Book:** Locate a book by its code and update its available quantity.
- **Delete Book:** Remove a book by its code and automatically shift remaining records in the array.

## Project Structure

This repository includes both a **modular version** (recommended) and a **single-file version**:

```text
├── src/
│   ├── include/
│   │   └── book.h       # Book struct definition, constants, and function prototypes
│   └── book.c           # Core CRUD function implementations
├── main.c               # Entry point and interactive CLI menu (modular version)
└── main_single_file.c   # Standalone single-file version
