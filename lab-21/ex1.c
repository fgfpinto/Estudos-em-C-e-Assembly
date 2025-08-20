#include <stdio.h>
#include <math.h>

#define getsig(i)        ((i)>>31 & 1)

#define getexp(i)        ((i)>>23 & 0xff)

#define getfrac(i)       ((i) & 0x7fffff)

#define makefloat(s,e,f) ( (((s) & 1) << 31) | (((e) & 0xff) << 23) | ((f) & 0x7fffff) )

typedef union {

  float f;

  unsigned int i;

} U;

float float2(float f){

    unsigned int novoexp;
    U box;
    box.f = f;
    //pega o expoente
    novoexp = getexp(box.i);
    //adiciona 1 ao expoente de 2, exemplo 2² x 2 = 2³ 
    novoexp = novoexp + 1;
    //monta o número flutuante como inteiro
    box.i = makefloat(getsig(box.i), novoexp, getfrac(box.i));
    
    //retorna o número flutuante
    return box.f;
//                           >>                                    23
// expoente 1 a 8 0 |1 2 3 4 5 6 7 8|9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31

}

//para teste
int main(){
    
    printf("%f\n", float2(3.5));
    
    return 0;
}