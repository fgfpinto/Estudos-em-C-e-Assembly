.globl fat

fat:
    pushq %rbp
    movq %rsp, %rbp
    
    #guardando espaço na pilha
    subq $16, %rsp 

    #condicional n > 0
    cmpl $0, %edi 
    jle depois_if

    #salvando no reg
    movq %rdi, -8(%rbp) 

    #n - 1
    decl %edi
   
    call fat

    # recuperar o rdi
    movq -8(%rbp), %rdi
    
    #* n
    imull %edi, %eax   # imull %edi, %eax
    
    leave
    ret

depois_if:

    movl $1, %eax 
    leave
    ret
