# Estudos em C e Assembly

Este repositório contém uma coleção de exercícios e exemplos práticos desenvolvidos para o estudo de programação em C e Assembly, organizados por laboratórios (lab-XX). Cada pasta aborda conceitos fundamentais de baixo nível, manipulação de bits, ponteiros, representação de dados, conversão entre tipos, operações aritméticas, manipulação de arquivos, entre outros.

## Estrutura do Repositório

- **lab-04 a lab-26**: Cada pasta representa um laboratório com exercícios específicos. Os arquivos geralmente seguem a nomenclatura `exN.c` para exercícios em C e `exN.s` para Assembly. Alguns laboratórios possuem arquivos auxiliares (`aux.c`, `aux.s`), arquivos de cabeçalho (`.h`), executáveis e relatórios.

## Destaques dos Laboratórios

### lab-04
- Manipulação de bits e bytes em inteiros (`ex1.c`, `ex2.c`).
- Exercício de conversão de endianness (esqueleto em `ex3.c`).

### lab-05
- Rotação de bits à esquerda em bytes (`ex1.c`).
- Alternância de bits específicos em inteiros usando máscaras e XOR (`ex2.c`).

### lab-06
- Troca de sinal de variáveis (`ex1.c`).
- Função de dump de memória para tipos primitivos (`ex2.c`).
- Comparação entre inteiros com sinal e sem sinal (`ex3.c`).

### lab-07
- Conversão de tipos entre signed/unsigned (`ex1.c`).
- Conversão de strings para números e manipulação de bytes em inteiros (`ex2.c`).

### lab-10-final
- Manipulação de variáveis globais e ponteiros, integração entre C e Assembly (`main.c`, `aux.c`).

### lab-18, lab-19, lab-21, lab-22, lab-23
- Estruturas, manipulação de arrays, funções matemáticas, uso de ponteiros e unions, operações com floats e doubles, integração de múltiplos arquivos.

### lab-24
- Manipulação de arquivos em baixo nível (open, read, write, close) e implementação de wrappers para funções do sistema (`copia.c`).

### lab-26
- Exemplos de execução de código em tempo de execução, ponteiros para funções, manipulação de código binário em arrays (`opcode.c`, `displace.c`).

## Como Compilar

Para compilar um exercício individual:

```bash
gcc -o exec ex1.c
```

Para arquivos que dependem de outros módulos, compile todos juntos:

```bash
gcc -o main main.c aux.c
```

Para arquivos em Assembly, utilize o assembler e o linker adequados (exemplo para NASM):

```bash
nasm -f elf64 ex1.s -o ex1.o
gcc -no-pie -o exec ex1.o
```

## Observações
- Alguns arquivos são apenas esqueleto ou possuem comentários indicando onde o código deve ser implementado.
- Os exercícios abordam desde operações básicas até conceitos avançados de manipulação de memória e integração C/Assembly.
- Recomenda-se a leitura dos comentários nos códigos para melhor compreensão dos objetivos de cada exercício.

---

Este repositório é ideal para estudantes de Engenharia, Ciência da Computação ou áreas afins que desejam aprofundar seus conhecimentos em programação de baixo nível.
