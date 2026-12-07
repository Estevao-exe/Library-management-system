#ifndef LIVRO_H
#define LIVRO_H

#define MAX_LIVROS 5
#define TAM_TEXTO 100

typedef struct {
    int codigo;
    char titulo[TAM_TEXTO];
    char autor[TAM_TEXTO];
    int ano;
    int quantidade;
} Livro;

void cadastrarLivro(Livro livros[], int *contador);
void listarLivros(const Livro livros[], int contador);
void buscarLivro(const Livro livros[], int contador);
void editarLivro(Livro livros[], int contador);
void deletarLivro(Livro livros[], int *contador);
void mostrarLivro(Livro livro);

#endif
