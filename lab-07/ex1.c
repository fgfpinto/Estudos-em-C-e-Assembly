#include <stdio.h>

int main () {
    signed char sc = -1;
    unsigned int x = sc;
    

    printf("x = 0x%08X\n",x);

    return 0;
}