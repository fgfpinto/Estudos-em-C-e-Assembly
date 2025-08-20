.section .rodata

.data

.text


.globl calc1
calc1:
    pushq %rbp
    movq  %rsp, %rbp  
     
    #xmm0 = a, xmm1 = b
    #return xmm0
    
    #conversão
    cvtss2sd %xmm1, %xmm4 

    #copio os valores de a e b
    movsd %xmm0, %xmm2
    movsd %xmm4, %xmm3

    #a + b
    addsd %xmm4, %xmm0

    #a - b
    subsd %xmm3, %xmm2

    #multiplicar (a+b) por (a-b)
    mulsd %xmm2, %xmm0
    

    leave
    ret
