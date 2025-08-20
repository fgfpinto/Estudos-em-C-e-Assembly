#include <stdio.h>

unsigned char rotate_left(unsigned char x, int n){
    unsigned char temp = 0x00; 

    while(n--){

        temp = x & (1 << 7);

        x = x << 1;
        temp = temp >> 7;
        x = x | temp;

    }

    printf("a = 0x%02x\n",temp);
    return x;
}

int main(){

    unsigned int q = 0x61;
    unsigned r = rotate_left(q,1);

    printf("q = 0x%08X\n",q);
    printf("r = 0x%08X\n",r);
    
    return 0;
}