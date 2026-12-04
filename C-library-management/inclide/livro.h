
#ifndef LIVRO_H
#define LIVRO_H

#define MAX_LIVROS 5

typedef struct {
    int codigo;
    char titulo[100];
    char autor[100];
    int ano;
    int quantidade;
} Livro;

void cadastrarLivro(Livro livros[], int *contador);
void listarLivros(Livro livros[], int contador);
void buscarLivro(Livro livros[], int contador);
void editarLivro(Livro livros[], int contador);
void deletarLivro(Livro livros[], int contador);

#endif
