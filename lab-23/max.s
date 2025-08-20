.section .rodata

.align 8
m: .double 0.0

.data

.text

.globl max_prod
max_prod:
    pushq %rbp
    movq  %rsp, %rbp  
    subq $16, %rsp

    #salva *ptr na pilha
    movq %rdi, -16(%rbp)

    #double m = 0.0, 8 bytes
    movsd m, %xmm0
    movsd %xmm0, -8(%rbp)

    
while:
    #tira da pilha
    movq -16(%rbp), %r11        
    movl (%r11), %r10d
    #testa se (id) %r10 é 0
    cmpl $0, %r10d
    #se for = 0 sai do loop
    je fim_do_while

    #acessando ptr->value
    movq -16(%rbp), %r11
    #passando o parametro
    movsd 8(%r11), %xmm0
    #chama floor
    call floor

    #tmp está em %xmm0

    #compara m com tmp
    ucomisd -8(%rbp), %xmm0
    #se for maior ou igual pula o if
    jbe fim_do_if

    #m = tmp
    movsd %xmm0, -8(%rbp)

       
fim_do_if:

    addq $16, -16(%rbp)

    jmp while
fim_do_while:

    #return m
    movsd -8(%rbp), %xmm0    
    leave
    ret
