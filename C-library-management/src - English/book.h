#ifndef BOOK_H
#define BOOK_H

#define MAX_BOOKS 5

typedef struct {
    int code;
    char title[100];
    char author[100];
    int year;
    int quantity;
} Book;

void registerBook(Book books[], int *count);
void listBooks(Book books[], int count);
void searchBook(Book books[], int count);
void editBook(Book books[], int count);
void deleteBook(Book books[], int *count);
void showBook(Book book);

#endif
