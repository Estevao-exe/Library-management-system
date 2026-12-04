
#include <stdio.h>
#include <string.h>
#include "../include/livro.h"

void cadastrarLivro(Livro livros[], int *contador) {

    if (*contador >= MAX_LIVROS) {
        printf("\nSistema lotado!\n");
        return;
    }

    printf("\nCadastro de novo livro\n");

    printf("Codigo: ");
    scanf("%d", &livros[*contador].codigo);

    printf("Ano: ");
    scanf("%d", &livros[*contador].ano);

    printf("Quantidade: ");
    scanf("%d", &livros[*contador].quantidade);

    printf("Titulo: ");
    scanf(" %99[^\n]", livros[*contador].titulo);

    printf("Autor: ");
    scanf(" %99[^\n]", livros[*contador].autor);

    (*contador)++;

    printf("\nLivro cadastrado com sucesso!\n");
}

void listarLivros(Livro livros[], int contador) {

    printf("\nLivros cadastrados: %d\n", contador);

    for (int i = 0; i < contador; i++) {

        printf("\nCodigo: %d\n", livros[i].codigo);
        printf("Ano: %d\n", livros[i].ano);
        printf("Quantidade: %d\n", livros[i].quantidade);
        printf("Titulo: %s\n", livros[i].titulo);
        printf("Autor: %s\n", livros[i].autor);
    }
}

void buscarLivro(Livro livros[], int contador) {

    int escolha;
    int procurar;
    int indiceEncontrado = -1;
    char termo[100];

    printf("\nBuscar por:\n");
    printf("[1] Codigo\n");
    printf("[2] Titulo\n");
    printf("[3] Autor\n");
    printf("Escolha: ");
    scanf("%d", &escolha);

    if (escolha == 1) {

        printf("Digite o codigo: ");
        scanf("%d", &procurar);

        for (int i = 0; i < contador; i++) {
            if (livros[i].codigo == procurar) {
                indiceEncontrado = i;
                break;
            }
        }

    } else if (escolha == 2 || escolha == 3) {

        printf("Digite o termo: ");
        scanf(" %99[^\n]", termo);

        for (int i = 0; i < contador; i++) {

            const char *textoLivro =
                escolha == 2 ? livros[i].titulo : livros[i].autor;

            if (strcmp(textoLivro, termo) == 0) {
                indiceEncontrado = i;
                break;
            }
        }

    } else {
        printf("Opcao invalida!\n");
        return;
    }

    if (indiceEncontrado != -1) {

        Livro livro = livros[indiceEncontrado];

        printf("\nLivro encontrado!\n");
        printf("Codigo: %d\n", livro.codigo);
        printf("Ano: %d\n", livro.ano);
        printf("Quantidade: %d\n", livro.quantidade);
        printf("Titulo: %s\n", livro.titulo);
        printf("Autor: %s\n", livro.autor);

    } else {
        printf("Livro nao encontrado!\n");
    }
}
