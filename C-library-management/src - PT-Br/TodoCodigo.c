
#include <stdio.h>
#include <string.h>

// =====================================================
// ESTRUTURA DO LIVRO
// Armazena todas as informacoes de cada livro.
// =====================================================

typedef struct {
    int codigo;
    char titulo[100];
    char autor[100];
    int ano;
    int quantidade;
} Livro;


// =====================================================
// FUNCAO AUXILIAR: MOSTRAR LIVRO
// Recebe um livro e exibe seus dados.
// =====================================================

void mostrarLivro(Livro livro) {
    printf("\nCodigo: %d\n", livro.codigo);
    printf("Ano: %d\n", livro.ano);
    printf("Quantidade: %d\n", livro.quantidade);
    printf("Titulo: %s\n", livro.titulo);
    printf("Autor: %s\n", livro.autor);
}


// =====================================================
// FUNCAO PRINCIPAL
// Controla o menu e chama as funcionalidades.
// =====================================================

int main() {

    // Vetor que armazena no maximo 5 livros
    Livro livros[5];

    int opcao;
    int escolha;
    int contador = 0;

    // Variaveis utilizadas nas buscas
    int procurar;
    int indice;

    // Apresentacao do sistema
    printf("=======================================\n");
    printf("Bem vindo ao cadastro de biblioteca 📚!\n");
    printf("=======================================\n");

    // =================================================
    // MENU PRINCIPAL
    // O programa continua executando ate escolher 0.
    // =================================================

    do {

        printf("\n========== MENU PRINCIPAL ==========\n");
        printf("[1] Adicionar novo livro\n");
        printf("[2] Mostrar todos os livros\n");
        printf("[3] Procurar o livro\n");
        printf("[4] Editar o livro\n");
        printf("[5] Deletar um livro\n");
        printf("[0] Sair\n");

        printf("\nQual opcao deseja operar: ");
        scanf("%d", &opcao);

        // Direciona para a funcionalidade escolhida
        switch (opcao) {

            // =========================================
            // CASE 1: CADASTRAR LIVRO
            // =========================================

            case 1:

                // Verifica se existe espaco no vetor
                if (contador < 5) {

                    printf("\nCadastro de novo livro!\n");

                    // Recebe os dados do novo livro
                    printf("Digite o codigo: ");
                    scanf("%d", &livros[contador].codigo);

                    printf("Digite o ano: ");
                    scanf("%d", &livros[contador].ano);

                    printf("Digite a quantidade: ");
                    scanf("%d", &livros[contador].quantidade);

                    printf("Digite o titulo do livro: ");
                    scanf(" %99[^\n]", livros[contador].titulo);

                    printf("Digite o autor do livro: ");
                    scanf(" %99[^\n]", livros[contador].autor);

                    // Atualiza a quantidade de livros cadastrados
                    contador++;

                    printf("\nLivro cadastrado com sucesso!\n");

                } else {

                    printf("\nSISTEMA LOTADO!\n");
                }

                break;


            // =========================================
            // CASE 2: LISTAR TODOS OS LIVROS
            // =========================================

            case 2:

                printf("\nMostrar todos os livros cadastrados!\n");
                printf("Total de livros cadastrados: %d\n", contador);

                // Verifica se existem livros cadastrados
                if (contador == 0) {
                    printf("Nenhum livro cadastrado!\n");
                    break;
                }

                // Percorre o vetor e mostra cada livro
                for (int i = 0; i < contador; i++) {

                    printf("\n========== LIVRO %d ==========\n", i + 1);

                    mostrarLivro(livros[i]);
                }

                break;


            // =========================================
            // CASE 3: BUSCAR LIVRO
            // Busca por codigo, titulo ou autor.
            // =========================================

            case 3: {

                char termo[100];
                int indiceEncontrado = -1;

                // Verifica se existem livros cadastrados
                if (contador == 0) {
                    printf("Nenhum livro cadastrado!\n");
                    break;
                }

                printf("\nProcurar por um livro!\n");
                printf("[1] Codigo\n");
                printf("[2] Titulo\n");
                printf("[3] Autor\n");
                printf("Escolha: ");
                scanf("%d", &escolha);

                // Busca pelo codigo
                if (escolha == 1) {

                    printf("Buscar por codigo: ");
                    scanf("%d", &procurar);

                    for (int i = 0; i < contador; i++) {

                        if (livros[i].codigo == procurar) {
                            indiceEncontrado = i;
                            break;
                        }
                    }

                // Busca pelo titulo ou autor
                } else if (escolha == 2 || escolha == 3) {

                    printf(escolha == 2 ?
                           "Buscar por titulo: " :
                           "Buscar por autor: ");

                    scanf(" %99[^\n]", termo);

                    for (int i = 0; i < contador; i++) {

                        // Escolhe o campo que sera comparado
                        const char *textoLivro =
                            escolha == 2 ?
                            livros[i].titulo :
                            livros[i].autor;

                        if (strcmp(textoLivro, termo) == 0) {
                            indiceEncontrado = i;
                            break;
                        }
                    }

                } else {

                    printf("Opcao invalida!\n");
                    break;
                }

                // Exibe o resultado da busca
                if (indiceEncontrado != -1) {

                    printf("\nLivro encontrado!\n");
                    mostrarLivro(livros[indiceEncontrado]);

                } else {

                    printf("Livro nao encontrado!\n");
                }

                break;
            }


            // =========================================
            // CASE 4: EDITAR LIVRO
            // Localiza pelo codigo e altera a quantidade.
            // =========================================

            case 4:

                if (contador == 0) {
                    printf("Nenhum livro cadastrado!\n");
                    break;
                }

                indice = -1;

                printf("\nQual o codigo do livro que deseja editar: ");
                scanf("%d", &procurar);

                // Procura o livro no vetor
                for (int i = 0; i < contador; i++) {

                    if (livros[i].codigo == procurar) {
                        indice = i;
                        break;
                    }
                }

                // Verifica se encontrou o livro
                if (indice == -1) {

                    printf("Livro nao encontrado!\n");
                    break;
                }

                // Mostra os dados atuais
                printf("\nLivro encontrado!\n");
                mostrarLivro(livros[indice]);

                // Altera a quantidade
                printf("\nQual a nova quantidade: ");
                scanf("%d", &livros[indice].quantidade);

                printf("\nLivro atualizado!\n");
                mostrarLivro(livros[indice]);

                break;


            // =========================================
            // CASE 5: DELETAR LIVRO
            // Localiza, mostra e remove o livro do vetor.
            // =========================================

            case 5:

                if (contador == 0) {
                    printf("Nao existem livros cadastrados!\n");
                    break;
                }

                indice = -1;

                printf("\nQual livro deseja deletar pelo codigo: ");
                scanf("%d", &procurar);

                // [A] BUSCA: encontra a posicao do livro
                for (int i = 0; i < contador; i++) {

                    if (livros[i].codigo == procurar) {
                        indice = i;
                        break;
                    }
                }

                // Verifica se encontrou o livro
                if (indice == -1) {

                    printf("Esse livro nao existe aqui!\n");
                    break;
                }

                // [B] MOSTRA: exibe o livro antes de excluir
                printf("\nLivro que sera deletado:\n");
                mostrarLivro(livros[indice]);

                // [C] DESLOCAMENTO: organiza os livros restantes
                for (int i = indice; i < contador - 1; i++) {

                    livros[i] = livros[i + 1];
                }

                // [D] ATUALIZA: diminui a quantidade cadastrada
                contador--;

                printf("\nLivro [%d] deletado com sucesso!\n", procurar);

                break;


            // =========================================
            // CASE 0: SAIR DO PROGRAMA
            // =========================================

            case 0:

                printf("\n____________________\n");
                printf("Saindo do programa...\n");
                printf("Saiu!\n");
                printf("_____________________\n");

                break;


            // =========================================
            // DEFAULT: OPCAO INVALIDA
            // =========================================

            default:

                printf("Nao existe essa opcao [%d]!\n", opcao);

                break;
        }

    } while (opcao != 0);

    return 0;
}
