#include <stdio.h>
#include <string.h>
#include "src/include/book.h"

// Display book details
void showBook(Book book) {
    printf("\nCode: %d\n", book.code);
    printf("Year: %d\n", book.year);
    printf("Quantity: %d\n", book.quantity);
    printf("Title: %s\n", book.title);
    printf("Author: %s\n", book.author);
}

// Case 1
void registerBook(Book books[], int *count) {

    if (*count >= MAX_BOOKS) {
        printf("\nSystem full!\n");
        return;
    }

    printf("\nRegister new book\n");

    printf("Code: ");
    scanf("%d", &books[*count].code);

    printf("Year: ");
    scanf("%d", &books[*count].year);

    printf("Quantity: ");
    scanf("%d", &books[*count].quantity);

    printf("Title: ");
    scanf(" %99[^\n]", books[*count].title);

    printf("Author: ");
    scanf(" %99[^\n]", books[*count].author);

    (*count)++;

    printf("\nBook registered successfully!\n");
}

// Case 2
void listBooks(Book books[], int count) {

    printf("\nRegistered books: %d\n", count);

    if (count == 0) {
        printf("No books registered!\n");
        return;
    }

    for (int i = 0; i < count; i++) {
        printf("\n========== BOOK %d ==========\n", i + 1);
        showBook(books[i]);
    }
}

// Case 3
void searchBook(Book books[], int count) {

    int choice;
    int searchCode;
    int foundIndex = -1;
    char term[100];

    printf("\nSearch by:\n");
    printf("[1] Code\n");
    printf("[2] Title\n");
    printf("[3] Author\n");
    printf("Choice: ");
    scanf("%d", &choice);

    if (choice == 1) {

        printf("Enter code: ");
        scanf("%d", &searchCode);

        for (int i = 0; i < count; i++) {
            if (books[i].code == searchCode) {
                foundIndex = i;
                break;
            }
        }

    } else if (choice == 2 || choice == 3) {

        printf("Enter search term: ");
        scanf(" %99[^\n]", term);

        for (int i = 0; i < count; i++) {

            const char *bookText =
                choice == 2 ? books[i].title : books[i].author;

            if (strcmp(bookText, term) == 0) {
                foundIndex = i;
                break;
            }
        }

    } else {
        printf("Invalid option!\n");
        return;
    }

    if (foundIndex != -1) {
        printf("\nBook found!\n");
        showBook(books[foundIndex]);
    }
}

// Case 4
void editBook(Book books[], int count) {
    int searchCode;
    int index = -1;

    printf("Enter the book code: ");
    scanf("%d", &searchCode);

    for (int i = 0; i < count; i++) {
        if (books[i].code == searchCode) {
            index = i;
            break;
        }
    }

    if (index == -1) {
        printf("Book not found, boss!\n");
        return;
    }

    printf("\nBook found!\n");
    showBook(books[index]);
    printf("\nEnter new quantity: ");
    scanf("%d", &books[index].quantity);
    printf("\nBook updated!\n");
    showBook(books[index]);
}

// Case 5
void deleteBook(Book books[], int *count) {
    if (*count == 0) {
        printf("There are no registered books!\n");
        return;
    }

    int searchCode;
    int index = -1;

    printf("Enter the code of the book to delete: ");
    if (scanf("%d", &searchCode) != 1) {
        printf("Invalid input! Enter numbers only.\n");
        while (getchar() != '\n');
        return;
    }

    // [A] SEARCH: find book position
    for (int i = 0; i < *count; i++) {
        if (books[i].code == searchCode) {
            index = i;
            break;
        }
    }

    if (index == -1) {
        printf("This book does not exist here!\n");
        return;
    }

    // Show book before deleting
    printf("\nDeleted book:\n");
    showBook(books[index]);

    // [B] REMOVE: shift subsequent books back
    for (int i = index; i < *count - 1; i++) {
        books[i] = books[i + 1];
    }
    (*count)--;

    printf("Book [%d] deleted successfully!\n", searchCode);
}
