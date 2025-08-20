#ifndef PROD_H

#define PROD_H



struct produto_s {

//0 - 4
int id;
//4 padding

//8 - ....
double value;

};



typedef struct produto_s produto_t;



#endif