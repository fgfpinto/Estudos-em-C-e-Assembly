.section .rodata

str: .string "a = %f, b = %f, e = %f\n"

.data

.text


.globl calc2
calc2:
    pushq %rbp
    movq %rsp, %rbp  
    subq $16, %rsp
    
    #a -> %xmm0, b -> %xmm1
    #salva a e b
    #a
    movss %xmm0, -4(%rbp)
    #b
    movss %xmm1, -8(%rbp) 
    
    #converte pra double, passa b como parametro e chama cos(b)
    cvtss2sd -8(%rbp), %xmm0
    call cos
    
    #converte a pra double, double(a) -> %xmm5
    cvtss2sd -4(%rbp), %xmm5

    #a + cos b
    addsd %xmm5, %xmm0

    #converte o resultado de a + cos b pra double, e -> %xmm4 
    movsd %xmm0, %xmm4


    #parametros do print
    movq $str, %rdi
    cvtss2sd -4(%rbp), %xmm0
    cvtss2sd -8(%rbp), %xmm1
    movsd %xmm4, %xmm2
    movl $3, %eax
    call printf

    #retorno
    movss -8(%rbp), %xmm0

    leave
    ret
