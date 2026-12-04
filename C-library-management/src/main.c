
#include <stdio.h>
#include "../include/livro.h"

int main() {

    Livro livros[MAX_LIVROS];

    int opcao;
    int contador = 0;

    printf("=======================================\n");
    printf("Bem vindo ao cadastro de biblioteca!\n");
    printf("=======================================\n");

    do {

        printf("\n========== MENU PRINCIPAL ==========\n");
        printf("[1] Adicionar novo livro\n");
        printf("[2] Mostrar todos os livros\n");
        printf("[3] Procurar livro\n");
        printf("[4] Editar livro\n");
        printf("[5] Deletar livro\n");
        printf("[0] Sair\n");

        printf("\nQual opcao deseja: ");
        scanf("%d", &opcao);

        switch (opcao) {

            case 1:
                cadastrarLivro(livros, &contador);
                break;

            case 2:
                listarLivros(livros, contador);
                break;

            case 3:
                buscarLivro(livros, contador);
                break;

            case 4:
                printf("Funcionalidade em desenvolvimento!\n");
                break;

            case 5:
                printf("Funcionalidade em desenvolvimento!\n");
                break;

            case 0:
                printf("Saindo do programa...\n");
                break;

            default:
                printf("Opcao invalida!\n");
        }

    } while (opcao != 0);

    return 0;
}
