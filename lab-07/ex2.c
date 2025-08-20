#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>

int string2num(char *s, int base) {
    int res = 0;
    while (*s) {
        
        if (*s >= '0' && *s <= '9'){

            res = (res*16) + (*s - '0');
        
        }
        else if (*s >= 'a' && *s <= 'z'){ 
        
            res = (res*16) + (*s - 'a' + 10);
        
        }
        else if (*s >= 'A' && *s <= 'Z'){
        
            res = (res*16) + (*s - 'A' + 10);
        
        }

        s++;
  }

    return res;
}

int xbyte(unsigned int word, int bytenum) {
    unsigned int result;
    int i = 0;
    unsigned char aux; 
    char aux3;

    while(i < bytenum * 8){
        word = word/2;
        i++;
    }    

    aux = word;
    aux3 = aux;

    if(aux3 >= 0){
        result = 0xFFFFFF00 + aux;
    }
    else{

        aux3 = aux * 2;
        result = aux;

        if(aux3 >= 0){
            result = aux * 0x100;
            result = result + 0x00000000;
        }
        else{
            result = result * 0x10000;
            result = result + 0xFF00FFFF;
        }
    }
    return result;
}

int main(int argc, char **argv) {

    int x;

    if (argc != 3) {

        printf ("Uso: %s <hexadecimal> <bytenum>\n", argv[0]);
        exit(1);
    }

    x = xbyte(string2num(argv[1], 16), atoi(argv[2]));
    printf ("0x%08X\n", x);

    return 0;

}