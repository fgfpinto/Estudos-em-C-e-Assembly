.section .rodata

.globl str
str: .string "color: %ld, filled: %d\n"

.data

.align 8  
Circle:
    #x +0
    .long 0

    #y  +4
    .long 0

    #filled +8
    .byte 0
    
    #padding
    .zero 7

    #color   +16
    .quad 0

.text

.globl main
main:
    pushq %rbp
    movq  %rsp, %rbp    

    
    movq $Circle, %r8
    
    #c1.x = 10
    movl $10,  (%r8)
    
    #temporario
    movl (%r8), %r10d
    
    #2 * c1.x
    imull $2, %r10d
    
    #c1.y = o de cima
    movq %r10, 4(%r8)

    #c1.filled = 1
    movb $1, 8(%r8)

    #comparação
    cmpl $30, 4(%r8)
    jle depoisif
    
    #red
    movq $2, 16(%r8)

depoisif:

    #blue
    movq $1, 16(%r8)
    
    movq 16(%r8), %rsi
    movsbl 8(%r8), %edx
    movq $str, %rdi

    movl $0, %eax
    call printf
    
    movl $0, %eax
    leave
    ret
