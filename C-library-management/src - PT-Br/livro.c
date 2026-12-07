#include <stdio.h>
#include <string.h>
#include "livro.h"

void mostrarLivro(Livro livro) {
    printf("\nCodigo: %d\n", livro.codigo);
    printf("Ano: %d\n", livro.ano);
    printf("Quantidade: %d\n", livro.quantidade);
    printf("Titulo: %s\n", livro.titulo);
    printf("Autor: %s\n", livro.autor);
}

// Case 1
void cadastrarLivro(Livro livros[], int *contador) {
    if (*contador >= MAX_LIVROS) {
        printf("\nSistema lotado!\n");
        return;
    }

    int novoCodigo;
    printf("\nCadastro de novo livro\n");
    printf("Codigo: ");
    scanf("%d", &novoCodigo);

    // Impede códigos duplicados
    for (int i = 0; i < *contador; i++) {
        if (livros[i].codigo == novoCodigo) {
            printf("Erro: Ja existe um livro cadastrado com o codigo %d!\n", novoCodigo);
            return;
        }
    }
    livros[*contador].codigo = novoCodigo;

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

// Case 2
void listarLivros(Livro livros[], int contador) {
    printf("\nLivros cadastrados: %d\n", contador);

    if (contador == 0) {
        printf("Nenhum livro cadastrado!\n");
        return;
    }

    for (int i = 0; i < contador; i++) {
        printf("\n========== LIVRO %d ==========\n", i + 1);
        mostrarLivro(livros[i]);
    }
}

// Case 3
void buscarLivro(Livro livros[], int contador) {
    if (contador == 0) {
        printf("\nNenhum livro cadastrado para buscar!\n");
        return;
    }

    int escolha;
    int procurar;
    int encontrados = 0;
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
                printf("\nLivro encontrado!\n");
                mostrarLivro(livros[i]);
                encontrados++;
                break;
            }
        }
    } else if (escolha == 2 || escolha == 3) {
        printf("Digite o termo: ");
        scanf(" %99[^\n]", termo);

        for (int i = 0; i < contador; i++) {
            const char *textoLivro = (escolha == 2) ? livros[i].titulo : livros[i].autor;

            // strstr encontra partes do texto e retorna todos os livros correspondentes
            if (strstr(textoLivro, termo) != NULL) {
                printf("\nLivro encontrado!\n");
                mostrarLivro(livros[i]);
                encontrados++;
            }
        }
    } else {
        printf("Opcao invalida!\n");
        return;
    }

    if (encontrados == 0) {
        printf("\nNenhum livro encontrado com esse criterio!\n");
    }
}

// Case 4
void editarLivro(Livro livros[], int contador) {
    if (contador == 0) {
        printf("\nNenhum livro cadastrado para editar!\n");
        return;
    }

    int procurar;
    int indice = -1;

    printf("Qual o codigo do livro: ");
    scanf("%d", &procurar);

    for (int i = 0; i < contador; i++) {
        if (livros[i].codigo == procurar) {
            indice = i;
            break;
        }
    }

    if (indice == -1) {
        printf("Livro nao encontrado chefe!\n");
        return;
    }

    printf("\nLivro encontrado!\n");
    mostrarLivro(livros[indice]);
    
    printf("\nQual a nova quantidade: ");
    scanf("%d", &livros[indice].quantidade);
    
    printf("\nLivro atualizado!\n");
    mostrarLivro(livros[indice]);
}

// Case 5
void deletarLivro(Livro livros[], int *contador) {
    if (*contador == 0) {
        printf("Nao existem livros cadastrados!\n");
        return;
    }

    int procurar;
    int indice = -1;

    printf("Qual livro que vai deletar pelo codigo: ");
    if (scanf("%d", &procurar) != 1) {
        printf("Entrada invalida! Digite apenas numeros.\n");
        while (getchar() != '\n');
        return;
    }

    for (int i = 0; i < *contador; i++) {
        if (livros[i].codigo == procurar) {
            indice = i;
            break;
        }
    }

    if (indice == -1) {
        printf("Esse livro nao existe aqui!\n");
        return;
    }

    printf("\nLivro deletado:\n");
    mostrarLivro(livros[indice]);

    for (int i = indice; i < *contador - 1; i++) {
        livros[i] = livros[i + 1];
    }
    (*contador)--;

    printf("Livro [%d] deletado com sucesso!\n", procurar);
}
