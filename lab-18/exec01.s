.section .rodata

.globl str
str: .string "Diferença em %d/%d: %ld\n"

.data

.align 8
Prods:

    #char mes[0] 0
    .byte 0
    
    #padding
    .zero 7

    #long preco[0] 8
    .quad 0
    
    #int ano[0] 16
    .long 0
    
    #padding
    .zero 4

    #char mes[1] 24
    .byte 0
    
    #padding
    .zero 7

    #long preco[1] 32
    .quad 0

    #int ano[1] 40
    .long 0

    #padding
    .zero 4

.text

.globl media
media:

    pushq %rbp
    movq %rsp, %rbp

    #i
    movl $0, %edx

    #soma
    movq $0, %rbx

    #i
    movl $0, %edx   
inicio_do_for:
   
    #size
    cmpl %esi, %edx
    jge fim_do_for

    #soma += prods....
    #move o * da struct pro r9
    movq %rdi, %r9

    #extende o tipo
    movslq %edx, %r10
    
    #multiplica por 24 para controlar o indice do vetor
    imulq $24, %r10

    #desloca para o endereço no vetor
    addq %r10, %r9

    #desloca para a variavel dentro da struct
    addq $8, %r9

    #soma + ptr[i].preco
    addq (%r9), %rbx 

    incl %edx
    jmp inicio_do_for
fim_do_for:

    #dividendo
    movq %rbx, %rax
    #divisor
    movslq %esi, %rbx 
    idivq %rbx
    #quociente salvo no rax e o restante no rdx

    movq %rdx, %rax

    leave
    ret


.globl main
main:

    pushq %rbp
    movq %rsp, %rbp
    subq $72, %rsp

    movq $Prods, %r8
    movl $0, %ebx

    #move o * da struct pro r9
    movq %r8, %r9

    movl $0, %r10d
    
    #multiplica por 24 para controlar o indice do vetor
    imulq $24, %r10

    #desloca para o endereço no vetor
    addq %r10, %r9
    

    #desloca para a variavel dentro da struct
    # prods[0].mes   = JAN;
    movb $1, (%r9)
    addq $8, %r9
    
    #prods[0].preco = 100;
    movq $100, (%r9)
    addq $8, %r9

    #prods[0].ano   = 2020;
    movl $2020, (%r9)

    #move o * da struct pro r9
    movq %r8, %r9

    movl $1, %r10d
    
    #multiplica por 24 para controlar o indice do vetor
    imulq $24, %r10

    #desloca para o endereço no vetor
    addq %r10, %r9
    

    #desloca para a variavel dentro da struct
    #prods[1].mes   = FEV;
    movb $2, (%r9)
    addq $8, %r9
    
    #prods[1].preco = 120;
    movq $120, (%r9)
    addq $8, %r9

    #prods[1].ano   = 2020;
    movl $2020, (%r9)

    #parametros
    movq %r8, %rdi
    movl $2, %esi
    #salva
    pushq %r9
    pushq %r8
    pushq %rdi
    pushq %rsi
    pushq %rbx
    #chamada
    call media
    #recupera
    popq %r9
    popq %r8
    popq %rdi
    popq %rsi
    popq %rbx

    #long m = media
    movq %rax, %r12

begin_while:
    cmpl $2, %ebx  
    jge end_while

    #inicio do print
    movq $str, %rdi

    #move o * da struct pro r9
    movq %r8, %r9

    movslq %ebx, %r10
    
    #multiplica por 24 para controlar o indice do vetor
    imulq $24, %r10

    #desloca para o endereço no vetor
    addq %r10, %r9
    
    #parametros do print
    movb (%r9), %sil
    movl 16(%r9), %edx
    movq 8(%r9), %rcx
    subq %r12, %rcx
    
    #salva
    pushq %r9
    pushq %r8
    pushq %rdi
    pushq %rsi
    pushq %rbx
    pushq %rcx
    pushq %r12
    pushq %rax
    
    call printf
    
    #recupera
    popq %r9
    popq %r8
    popq %rdi
    popq %rsi
    popq %rbx
    popq %rcx
    popq %r12
    popq %rax
    
    incl %ebx
    jmp begin_while
end_while:

    movl $0, %eax
    leave
    ret
