#include <stdio.h>


int odd_ones(unsigned int x) {
    unsigned int b = x;
    int cont = 0;
    int i = 32;
    
    while(i--){
        if(x & 0x00000001){
            cont++;
        }
    
        x = x >> 1;
    }
    
    if(cont & 0x1){
        return 1;
    }

    return 0;
}
  
int main() {

  unsigned int v;


  v = 0x01010101;

  printf("%X tem número %s de bits\n", v, odd_ones(v) ? "impar" : "par");


  v = 0x01030101;

  printf("%X tem número %s de bits\n", v, odd_ones(v) ? "impar" : "par");


  return 0;

}