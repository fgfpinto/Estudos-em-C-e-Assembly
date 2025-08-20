.section .rodata

    str: .string "%d\n"

.data

    .globl vet
    .align 4
    vet: .long 1, 2, 3, 0, 4, 5, 0

.text

.globl main

main:

    pushq %rbp
    movq  %rsp, %rbp
    subq $16, %rsp

    #salva
    movq %rbx, -8(%rbp)
    movq %r12, -16(%rbp)

    #vetor
    movq $vet, %rbx
    #i
    movl $0, %r12d
    
#for i = 0; i < 7; i++
loop:
    #comparação
    cmpl $7, %r12d
    jge fimdoloop
    
    #parametro
    movl (%rbx), %esi
    movq $str, %rdi
    addq $4, %rbx
    movl $0, %eax 
    
    #chamada
    call printf
    
    #incrementa i
    incl %r12d
    jmp loop
fimdoloop:

    movq -8(%rbp), %rbx
    movq -16(%rbp), %r12
    
    leave
    ret
