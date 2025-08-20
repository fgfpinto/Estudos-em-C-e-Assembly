.section .rodata

str1: .string  " %d\n" 
.data
    .globl i 
    .align 4
    i: .long 0  

    .globl vetor
    .align 1
    vetor: .byte 12,3,20,8

.text

.globl main

main:

    pushq %rbp
    movq  %rsp, %rbp

    # Seu código aqui...
    #i
    movl $0, %edx


    #começo loop
    beginwhile:
        movl i, %edx
        cmpl $4, %edx  
        jge endwhile

        movq $vetor, %r8
        movslq i, %rcx
        imulq $1, %rcx
        addq %r8, %rcx
        
        #parametro
        movb (%rcx), %dil
        movl $10, %esi
        call filtro
        
        movq $str1, %rdi
        movl %eax, %esi
        movl $0 , %eax
        call printf
       
        incl i
        jmp beginwhile
    #fim do loop
    endwhile:
  
    movl $0, %eax
    leave
    ret
