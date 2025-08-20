.section .rodata

.data
  
.text

.globl main
main:
    pushq %rbp
    movq  %rsp, %rbp   
    subq $64, %rsp

    #salva rbx, i está aqui
    movq %rbx, -8(%rbp)
    #salva r12, j está aqui    
    movq %r12, -16(%rbp)

    #i
    movl $0, %ebx
    #j
    movl $4, %r12d

    #int sum, sum está em -20(%rbp)
    
    #int vet1[5], vet1 está -40(%rbp)

    #short vet2[5], vet2 está em -50(%rbp)
    
    #parametros
    leaq -40(%rbp), %rdi
    movl $5, %esi
    movl %ebx, %edx
    #chamada
    call filli

    #parametros
    leaq -50(%rbp), %rdi
    movl $5, %esi
    movl %r12d, %edx
    #chamada
    call fills

    #sum = 0
    movl $0, -20(%rbp)

inicio_for:
    cmpl $5, %ebx
    jge  fim_do_for

    #array vet1
    movq -40(%rbp), %r8
    movslq %ebx, %r9
    imulq $4, %r9
    addq %r8, %r9
    movl (%r9), %eax

    #sum = sum + vet1
    addl %eax, -20(%rbp) 

    #array vet2
    movq -50(%rbp), %r10
    movslq %r12d, %r9
    imulq $2, %r9
    addq %r10, %r9
    movl (%r9), %eax

    #sum = sum + vet2
    addl %eax, -20(%rbp)

    #i++ e j--
    incl %ebx
    decl %r12d
    jmp inicio_for

fim_do_for:

    movq -8(%rbp), %rbx
    movq -16(%rbp), %r12
    
    movl $0, %eax
    leave
    ret
