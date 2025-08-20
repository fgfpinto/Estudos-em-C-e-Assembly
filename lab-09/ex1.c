#include <stdio.h>

struct S {

  long  a;

  char  b;  

  int   c;

  short d;

};

// calcular e exibir os offsets, pega os endereços dos ponteiros e converte pra long long de modo a ser operavel
void offsets(struct S *ptr) {
     
    long long offseta = (long long)&(ptr->a) - (long long)ptr;
    long long offsetb = (long long)&(ptr->b) - (long long)ptr;
    long long offsetc = (long long)&(ptr->c) - (long long)ptr;
    long long offsetd = (long long)&(ptr->d) - (long long)ptr;

    printf("O offset de a eh = %lli\n",offseta);
    printf("O offset de b eh = %lli\n",offsetb);
    printf("O offset de c eh = %lli\n",offsetc);
    printf("O offset de d eh = %lli\n",offsetd);

    return;
}
// Cria a variável varS
struct S varS;

int main() {

    offsets(&varS);

    return 0;
}