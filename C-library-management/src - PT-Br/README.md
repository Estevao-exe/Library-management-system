
<p align="center">
  <img src="https://img.shields.io/badge/Linguagem-C-00599C?style=for-the-badge&logo=c&logoColor=white" alt="C"/>
  <img src="https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white" alt="Git"/>
  <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Status-Em_Desenvolvimento-yellow?style=for-the-badge" alt="Em desenvolvimento"/>
  <img src="https://img.shields.io/badge/Projeto-Acadêmico-blueviolet?style=for-the-badge" alt="Projeto acadêmico"/>
</p>

# Sistema de Gerenciamento de Biblioteca (CRUD em C)

Um sistema de gerenciamento de biblioteca em linha de comando desenvolvido em C que implementa operações completas de **CRUD** (Cadastrar, Listar, Buscar, Editar e Deletar) utilizando vetores de `struct` em memória.

## Funcionalidades

- **Cadastrar Livro:** Adiciona um novo livro com código único, título, autor, ano de publicação e quantidade em estoque (até o limite de `MAX_LIVROS`).
- **Listar Todos os Livros:** Exibe todos os livros cadastrados juntamente com a contagem total.
- **Buscar Livro:** Localiza livros por **Código**, **Título** ou **Autor**.
- **Editar Livro:** Encontra um livro pelo código e atualiza sua quantidade disponível.
- **Deletar Livro:** Remove um livro pelo código e reorganiza automaticamente os registros restantes no vetor.

## Estrutura do Projeto

Esta pasta contém tanto a **versão modular** quanto a **versão em arquivo único**:

```text
├── livro.h              # Definição da struct Livro, constantes e protótipos das funções
├── livro.c              # Implementação das funções principais de CRUD
├── main.c               # Ponto de entrada e menu interativo no terminal (versão modular)
└── main_single_file.c   # Versão independente em arquivo único (caso aplicável)
```

## Como Executar

### Pré-requisitos

É necessário ter um compilador C instalado (como **GCC** ou **Clang**) ou utilizar um ambiente online como o **OneCompiler**.

### Compilação e Execução

**Opção 1: Versão Modular**
```bash
gcc main.c livro.c -o biblioteca
./biblioteca
```

**Opção 2: Versão em Arquivo Único**
```bash
gcc main_single_file.c -o biblioteca
./biblioteca
```

> **Nota (Windows):** Execute `biblioteca.exe` no PowerShell ou Prompt de Comando após compilar.

**Opção 3: pegar todos os arquivos do repositorio, e na ordem colocar em algum gdb online que rode o C, como o OneCompiler, ou GDB Online Debugger**
## Modelo de Dados

Cada registro segue a estrutura `Livro` definida em `livro.h`:

```c
typedef struct {
    int codigo;
    char titulo[100];
    char autor[100];
    int ano;
    int quantidade;
} Livro;
```

## Uso

Após iniciar o programa, navegue pelo menu interativo digitando o número da opção desejada:

```text
========== MENU PRINCIPAL ==========
[1] Adicionar novo livro
[2] Mostrar todos os livros
[3] Procurar livro
[4] Editar livro
[5] Deletar livro
[0] Sair
```

## Licença

Este projeto é de código aberto e está disponível para fins educacionais.
