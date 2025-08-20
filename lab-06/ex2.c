#include <stdio.h>



void dump(void *p, int n) {

  unsigned char *p1 = p;

  while (n--) {

    printf("%p - 0x%02X\n", p1, *p1);

    p1++;

  }

}



int main(void) {

  short s = -3;

  int i = -151;

  char c = 150;

  

  printf("dump de s: \n");

  dump(&s, sizeof(s));



  printf("dump de i: \n");

  dump(&i, sizeof(i));



  printf("dump de c: \n");

  dump(&c, sizeof(c));



  return 0;

}