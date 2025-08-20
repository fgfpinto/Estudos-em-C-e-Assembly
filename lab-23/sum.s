.section .rodata

str: .string "Soma %f maior que o limite %f\n"

.align 8
s: .double 0.0 


.data

.text


.globl sum
sum:
    pushq %rbp
    movq  %rsp, %rbp  
    subq $80, %rsp


    #salva na pilha

    #salvando limit na pilha, 8 bytes -64
    movsd %xmm0, -64(%rbp)  

    #int i = 3
    movl $3, -68(%rbp)

    #double s = 0.0
    movsd s, %xmm0
    movsd %xmm0, -56(%rbp)

    #int vi[4] 4 int's, 16 bytes
    #int vi[0] -> 5
    movl $5, -16(%rbp)

    #int vi[1] -> 6
    movl $6, -12(%rbp)

    #int vi[2] -> 7
    movl $7, -8(%rbp)

    #int vi[3] -> 8
    movl $8, -4(%rbp)

    #double vd[4] ocupa 4 double's, 32 bytes vai de -48 até -16 
    
    #passagem de parametros
    leaq -16(%rbp), %rdi
    leaq -48(%rbp), %rsi
    movl -68(%rbp), %edx 
    #i+1
    addl $1, %edx
    #chamada
    call mult

while:
    #tira i da pilha
    movl -68(%rbp), %r11d
    cmpl $0, %r11d
    #se i < 0 fim do loop
    jl fim_do_while

    #enderamento 
    movslq %r11d, %r10
    imulq  $8, %r10 
    #tira vd da pilha
    leaq -48(%rbp), %r9
    addq %r10, %r9

    #s + vd[i], s = %xmm0
    movsd (%r9), %xmm0
    addsd -56(%rbp), %xmm0
    movsd %xmm0, -56(%rbp)

    #i--
    decl -68(%rbp)

    #tira s da pilha
    movsd -56(%rbp), %xmm0
    #compara s com limit
    ucomisd -64(%rbp), %xmm0  
    jle fim_do_if

    #parametros do print
    movl $2, %eax
    movq $str, %rdi
    #s já está em xmm0 
    movsd -64(%rbp), %xmm1
    call printf

fim_do_if:

    jmp while
fim_do_while:

    #return s    
    movsd -56(%rbp), %xmm0
    leave
    ret
