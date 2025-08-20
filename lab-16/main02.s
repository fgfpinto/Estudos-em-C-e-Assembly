.section .rodata




.data
    .globl v1
    .align 2
    v1: .word 1,2

    .globl v2
    .align 8
    v2: .quad 1,2,3

.text


.globl aux
aux:
    pushq %rbp
    movq  %rsp, %rbp
    subq $32, %rsp


    #salvar a1 e p1 
    #a1
    movq %rdi, -8(%rbp)
    #p1
    movq %rsi, -16(%rbp)
    
    #i
    movl $2, %r11d
loop2:
    cmpl $0, %r11d
    jnge fimdoloop2

    movq %rdi, %rdx
    movl %esi, %ecx
    movq v2, %r8
    movl %r11d, %r9d

    call sum

    decl %r11d
fimdoloop2:
    
    #recuperar a1 e p1
    movq -8(%rbp), %rdi
    movq -16(%rbp), %rsi

    leave
    ret


.globl main
main:
    pushq %rbp
    movq  %rsp, %rbp    

    #i = 0
    movl $0, %r10d

    #começo do loop
loop: 
    cmpl $2 ,%r10d 
    jge fimdoloop

    #parametros
    movq v1, %rdi
    movl %r10d, %esi

    #chamada
    call aux

    #i++
    incl %r10d
fimdoloop:

    movl $0, %eax
    leave
    ret
