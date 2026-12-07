# Library Management System (CRUD in C)

A command-line library management system built in C that implements complete **CRUD** (Create, Read, Update, Delete) operations using in-memory `struct` arrays.

## Features

- **Register Book:** Add a new book with a unique code, title, author, publication year, and stock quantity (up to `MAX_BOOKS`).
- **List All Books:** Display all registered books along with the total count.
- **Search Book:** Find books by **Code**, **Title**, or **Author**.
- **Edit Book:** Locate a book by its code and update its available quantity.
- **Delete Book:** Remove a book by its code and automatically shift remaining records in the array.

## Project Structure

This repository includes both a **modular version** and a **single-file version**:

```text
├── book.h               # Book struct definition, constants, and function prototypes
├── book.c               # Core CRUD function implementations
├── main.c               # Entry point and interactive CLI menu (modular version)
└── main_single_file.c   # Standalone single-file version
```

---

## Getting Started
Prerequisites
You need a C compiler such as GCC or Clang, or an online C environment like OneCompiler.


### Compilation & Execution
**Option 1**: Modular Version

### Bash

gcc main.c src/book.c -o library

./library

**Option 2**: Single-File Version

### Bash
gcc main_single_file.c -o library
./library

**Note (Windows): Run library.exe in PowerShell or Command Prompt after compiling.**

---

### Data Model
Each book record follows the Book structure defined in book.h:

**C**
```
typedef struct {
    int code;
    char title[100];
    char author[100];
    int year;
    int quantity;
} Book;
```
---

### Usage
Once running, navigate through the interactive terminal menu by entering the corresponding option number:
---

### Plaintext

```
========== MAIN MENU ==========

[1] Add new book
[2] Show all books
[3] Search book
[4] Edit book
[5] Delete book
[0] Exit
```
---

# ⚖License
*This project is open-source and available for educational purposes.*
