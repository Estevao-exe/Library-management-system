#include <stdio.h>
#include <string.h>

// =====================================================
// BOOK STRUCTURE
// Stores all information for each book.
// =====================================================

typedef struct {
    int code;
    char title[100];
    char author[100];
    int year;
    int quantity;
} Book;


// =====================================================
// HELPER FUNCTION: SHOW BOOK
// Receives a book and displays its data.
// =====================================================

void showBook(Book book) {
    printf("\nCode: %d\n", book.code);
    printf("Year: %d\n", book.year);
    printf("Quantity: %d\n", book.quantity);
    printf("Title: %s\n", book.title);
    printf("Author: %s\n", book.author);
}


// =====================================================
// MAIN FUNCTION
// Controls the menu and calls the features.
// =====================================================

int main() {

    // Array that stores up to 5 books
    Book books[5];

    int option;
    int choice;
    int count = 0;

    // Variables used in searches
    int searchCode;
    int index;

    // System introduction
    printf("=======================================\n");
    printf("Welcome to the library registration!\n");
    printf("=======================================\n");

    // =================================================
    // MAIN MENU
    // The program keeps running until 0 is chosen.
    // =================================================

    do {

        printf("\n========== MAIN MENU ==========\n");
        printf("[1] Add new book\n");
        printf("[2] Show all books\n");
        printf("[3] Search for a book\n");
        printf("[4] Edit a book\n");
        printf("[5] Delete a book\n");
        printf("[0] Exit\n");

        printf("\nWhich option do you want to run: ");
        scanf("%d", &option);

        // Routes to the chosen feature
        switch (option) {

            // =========================================
            // CASE 1: REGISTER BOOK
            // =========================================

            case 1:

                // Checks if there is space in the array
                if (count < 5) {

                    printf("\nNew book registration!\n");

                    // Receives the new book's data
                    printf("Enter the code: ");
                    scanf("%d", &books[count].code);

                    printf("Enter the year: ");
                    scanf("%d", &books[count].year);

                    printf("Enter the quantity: ");
                    scanf("%d", &books[count].quantity);

                    printf("Enter the book title: ");
                    scanf(" %99[^\n]", books[count].title);

                    printf("Enter the book author: ");
                    scanf(" %99[^\n]", books[count].author);

                    // Updates the number of registered books
                    count++;

                    printf("\nBook registered successfully!\n");

                } else {

                    printf("\nSYSTEM FULL!\n");
                }

                break;


            // =========================================
            // CASE 2: LIST ALL BOOKS
            // =========================================

            case 2:

                printf("\nShow all registered books!\n");
                printf("Total registered books: %d\n", count);

                // Checks if there are registered books
                if (count == 0) {
                    printf("No books registered!\n");
                    break;
                }

                // Loops through the array and displays each book
                for (int i = 0; i < count; i++) {

                    printf("\n========== BOOK %d ==========\n", i + 1);

                    showBook(books[i]);
                }

                break;


            // =========================================
            // CASE 3: SEARCH BOOK
            // Searches by code, title, or author.
            // =========================================

            case 3: {

                char term[100];
                int foundIndex = -1;

                // Checks if there are registered books
                if (count == 0) {
                    printf("No books registered!\n");
                    break;
                }

                printf("\nSearch for a book!\n");
                printf("[1] Code\n");
                printf("[2] Title\n");
                printf("[3] Author\n");
                printf("Choice: ");
                scanf("%d", &choice);

                // Search by code
                if (choice == 1) {

                    printf("Search by code: ");
                    scanf("%d", &searchCode);

                    for (int i = 0; i < count; i++) {

                        if (books[i].code == searchCode) {
                            foundIndex = i;
                            break;
                        }
                    }

                // Search by title or author
                } else if (choice == 2 || choice == 3) {

                    printf(choice == 2 ?
                           "Search by title: " :
                           "Search by author: ");

                    scanf(" %99[^\n]", term);

                    for (int i = 0; i < count; i++) {

                        // Picks the field to be compared
                        const char *bookText =
                            choice == 2 ?
                            books[i].title :
                            books[i].author;

                        if (strcmp(bookText, term) == 0) {
                            foundIndex = i;
                            break;
                        }
                    }

                } else {

                    printf("Invalid option!\n");
                    break;
                }

                // Displays the search result
                if (foundIndex != -1) {

                    printf("\nBook found!\n");
                    showBook(books[foundIndex]);

                } else {

                    printf("Book not found!\n");
                }

                break;
            }


            // =========================================
            // CASE 4: EDIT BOOK
            // Finds by code and changes the quantity.
            // =========================================

            case 4:

                if (count == 0) {
                    printf("No books registered!\n");
                    break;
                }

                index = -1;

                printf("\nEnter the code of the book you want to edit: ");
                scanf("%d", &searchCode);

                // Searches for the book in the array
                for (int i = 0; i < count; i++) {

                    if (books[i].code == searchCode) {
                        index = i;
                        break;
                    }
                }

                // Checks if the book was found
                if (index == -1) {

                    printf("Book not found!\n");
                    break;
                }

                // Displays current data
                printf("\nBook found!\n");
                showBook(books[index]);

                // Changes the quantity
                printf("\nWhat is the new quantity: ");
                scanf("%d", &books[index].quantity);

                printf("\nBook updated!\n");
                showBook(books[index]);

                break;


            // =========================================
            // CASE 5: DELETE BOOK
            // Finds, shows, and removes the book from the array.
            // =========================================

            case 5:

                if (count == 0) {
                    printf("There are no registered books!\n");
                    break;
                }

                index = -1;

                printf("\nEnter the code of the book you want to delete: ");
                scanf("%d", &searchCode);

                // [A] SEARCH: finds the book position
                for (int i = 0; i < count; i++) {

                    if (books[i].code == searchCode) {
                        index = i;
                        break;
                    }
                }

                // Checks if the book was found
                if (index == -1) {

                    printf("This book does not exist here!\n");
                    break;
                }

                // [B] DISPLAY: shows the book before deleting
                printf("\nBook to be deleted:\n");
                showBook(books[index]);

                // [C] SHIFT: reorganizes the remaining books
                for (int i = index; i < count - 1; i++) {

                    books[i] = books[i + 1];
                }

                // [D] UPDATE: decreases the registered count
                count--;

                printf("\nBook [%d] deleted successfully!\n", searchCode);

                break;


            // =========================================
            // CASE 0: EXIT PROGRAM
            // =========================================

            case 0:

                printf("\n____________________\n");
                printf("Exiting program...\n");
                printf("Exited!\n");
                printf("_____________________\n");

                break;


            // =========================================
            // DEFAULT: INVALID OPTION
            // =========================================

            default:

                printf("Option [%d] does not exist!\n", option);

                break;
        }

    } while (option != 0);

    return 0;
}
