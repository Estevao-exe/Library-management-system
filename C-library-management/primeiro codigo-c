#include <stdio.h>
#include <string.h>
int main(){
    struct Livro {
    int codigo;
    char titulo[100];
    char autor[100];
    int ano;
    int quantidade;
    };

    struct Livro livros[5];
    int opcao = 6;
    int escolha;
    int i = 0;
    int contador = 0;
    int procurar;
    int encontrou = 0;

    printf("=======================================\n");
    printf("Bem vindo ao cadastro de biblioteca 📚!\n");
    printf("=======================================\n");

    printf("[1] Adicionar novo livro\n");
    printf("[2] Mostrar todos os livros\n");
    printf("[3] Procurar o livro\n");
    printf("[4] Editar o livro\n");
    printf("[5] Deletar um livro\n");
    printf("[0] Sair\n");

    do {
        printf("\n============================");
        printf("\nQUAL OPÇÃO DESEJA OPERAR: ");
        
        scanf("%d", &opcao);

        switch (opcao){
            case 1:
                if(contador <5){
                    printf("\nOkay, você adicionará um livro ao sistema!\n");
                    printf("codigo | Ano | Quantidade | Titulo | Autor\n");

                    printf("\nDigite o CÓDIGO : ");
                    scanf("%d", &livros[contador].codigo);

                    printf("Digite o Ano: ");
                    scanf("%d", &livros[contador].ano);

                    printf("Digite a Quantidade: ");
                    scanf("%d", &livros[contador].quantidade);

                    printf("Digite o Titulo do livro: ");
                    scanf(" %99[^\n]", livros[contador].titulo);

                    printf("Digite o Autor do livro: ");
                    scanf(" %99[^\n]", livros[contador].autor);
                    
                    contador++;
                }else{
                    printf("\n ⚠ SISTEMA LOTADO!!\n");
                }
                break;

            case 2:
                printf("\nMostrar todos os livros cadastrados!\n");
                printf("Livros cadastrados no totais: [%d]\n", contador);
                for(i = 0; i < contador; i++){
                    printf("Código: %d\n", livros[i].codigo);
                    printf("Ano: %d\n", livros[i].ano);
                    printf("Quantidade: %d\n", livros[i].quantidade);
                    printf("Titulo: %s\n", livros[i].titulo);
                    printf("Autor: %s\n", livros[i].autor);
                } 
                break;

            case 3: {
                char termo[100];
                int indiceEncontrado = -1;

                printf("\nProcurar por um Livro!\n");
                printf("Deseja procurar por [1] Código [2] Título [3] Autor\n");
                printf("Escolha: \n");
                scanf("%d", &escolha);

                if (escolha == 1) {
                    printf("Buscar por código: ");
                    scanf("%d", &procurar);
                    for (i = 0; i < contador; i++) {
                        if (livros[i].codigo == procurar) {
                            indiceEncontrado = i;
                            break;
                        }
                    }
                } else if (escolha == 2 || escolha == 3) {
                    printf(escolha == 2 ? "Buscar por título: " : "Buscar por autor: \n");
                    scanf(" %99[^\n]", termo);
                    for (i = 0; i < contador; i++) {
                        const char *textoLivro = escolha == 2 ? livros[i].titulo : livros[i].autor;
                        if (strcmp(textoLivro, termo) == 0) {
                            indiceEncontrado = i;
                            break;
                        }
                    }
                } else {
                    printf("Opção inválida!\n");
                    break;
                }

                if (indiceEncontrado >= 0) {
                    printf("ACHEI, Código: %d\n", livros[indiceEncontrado].codigo);
                    printf("Ano: %d\n", livros[indiceEncontrado].ano);
                    printf("Quantidade: %d\n", livros[indiceEncontrado].quantidade);
                    printf("Título: %s\n", livros[indiceEncontrado].titulo);
                    printf("Autor: %s\n", livros[indiceEncontrado].autor);
                } else {
                    printf("Meu rei, não tem nenhum livro assim não!\n");
                }
                break;
            }

            case 4:
                printf("Qual livro deseja Editar?\n");
                //tambem não sei aqui titulo
                break;

            case 5:
                printf("Deletar Livro!\n");
                printf("Qual livro deseja deletar: ");
                //não sei tambem aqui Livro
                break;

            case 0:
                printf("\n____________________\n");
                printf("Saindo do programa...\n");
                printf("Saiu!\n");
                printf("_____________________\n");
                break;
    
            default:
                printf("NÃO EXISTE ESSA OPÇÃO, [%d] CHEFE!\n", opcao);
                break;
        }
    } while (opcao != 0);

}
