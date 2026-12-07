#include <stdio.h>
#include "src/include/book.h"

int main() {

    Book books[MAX_BOOKS];

    int option;
    int count = 0;

    printf("=======================================\n");
    printf("Welcome to the library registration!\n");
    printf("=======================================\n");

    do {

        printf("\n========== MAIN MENU ==========\n");
        printf("[1] Add new book\n");
        printf("[2] Show all books\n");
        printf("[3] Search book\n");
        printf("[4] Edit book\n");
        printf("[5] Delete book\n");
        printf("[0] Exit\n");

        printf("\nWhich option do you want: ");
        scanf("%d", &option);

        switch (option) {

            case 1:
                registerBook(books, &count);
                break;

            case 2:
                listBooks(books, count);
                break;

            case 3:
                searchBook(books, count);
                break;

            case 4:
                editBook(books, count);
                break;

            case 5:
                deleteBook(books, &count);
                break;

            case 0:
                printf("Exiting program...\n");
                break;

            default:
                printf("Invalid option!\n");
        }

    } while (option != 0);

    return 0;
}
