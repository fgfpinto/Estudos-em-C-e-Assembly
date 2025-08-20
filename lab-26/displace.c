#include <stdio.h>

#include <string.h>



typedef int (*FuncPtr)(int);



unsigned char codigo[] = {

    // 0x??, 0x??, 0x??, 0x??, ...

};



int sum(int v) {

  return v+2;

}



int mul(int v) {

  return 2*v;

}



int main()

{

   int i;

   FuncPtr f;



   //---------------------------------------



   // Alterar "calc" para chamar a função "sum"



   //---------------------------------------



   // Chama a função "calc"

   f = (FuncPtr)codigo;

   i = f(10);

   printf("%d\n", i);



   //---------------------------------------



   // Alterar "calc" para chamar a função "mul"



   //---------------------------------------



   // Chama a função "calc"

   //f = (FuncPtr)codigo;

   //i = f(10);

   //printf("%d\n", i);



   return 0;

}