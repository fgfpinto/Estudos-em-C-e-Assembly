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



float int2float(int i){

    U box;
    box.i = i;
    int contador = 0;
    unsigned int sinal, mantissa, expoente;

    //verificação de sinal
    if(i >= 0){
        sinal = 0;
    }
    else{
        sinal = 1;
        //pega o número absoluto
        i = -i; 
    }

    //acha a posição do primeiro 1 a esquerda 
    mantissa = i;
    while(mantissa >= 2){
        mantissa = mantissa>>1; 
        contador++;
    }
    
    //tira o primeiro 1 a esquerda e posiciona a mantissa
    mantissa = i << (32 - contador);
    mantissa = mantissa >> (9 - contador); 
   

    //achar o expoente
    expoente = contador+127;
    if(i == 0){
        expoente = 0;
    }

    box.i = makefloat(sinal, expoente , mantissa);

    return box.f;
}

int main() {

   int i;


   printf("\n******** int2float ****************\n");


   i = 0;

   printf(" %d -> %+10.4f, %+10.4f\n", i, (float)i, int2float(i));



   i = 1;

   printf(" %d -> %+10.4f, %+10.4f\n", i, (float)i, int2float(i));



   i = -1;

   printf(" %d -> %+10.4f, %+10.4f\n", i, (float)i, int2float(i));



   i = 0x7fffffff;

   printf(" %d -> %+10.4f, %+10.4f\n", i, (float)i, int2float(i));



   i = -i;

   printf(" %d -> %+10.4f, %+10.4f\n", i, (float)i, int2float(i));



   i = 12345;

   printf(" %d -> %+10.4f, %+10.4f\n", i, (float)i, int2float(i));



   i = -12345;

   printf(" %d -> %+10.4f, %+10.4f\n", i, (float)i, int2float(i));



   return 0;

}