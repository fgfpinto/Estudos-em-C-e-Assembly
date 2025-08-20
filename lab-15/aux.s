# a = %edi -8
# b = %esi -16
# c = %edx -24
# d = %ecx -32
# e = %r8d -40
# f = r9d -48

aux:
    pushq %rbp
    movq %rsp, %rbp
    subq $56, %rsp

    #i
    movl $0, %r12d

    #salva
    movl %edi, -8(%rbp)
    movl %esi, -16(%rbp)
    movl %edx, -24(%rbp)
    movl %ecx, -32(%rbp)
    movl %r8d, -40(%rbp)
    movl %r9d, -48(%rbp)

    #parametros
    movq -48(%rbp), %rdi
    movq -40(%rbp), %rsi
    movq -32(%rbp), %rdx
    movq -24(%rbp), %rcx
    movq -16(%rbp), %r8
    movq -8(%rbp), %r9

    #chamada
    call calc

    #recupera
    movl -8(%rbp),  %edi
    movl -16(%rbp), %esi
    movl -24(%rbp), %edx
    movl -32(%rbp), %ecx
    movl -40(%rbp), %r8d
    movl -48(%rbp), %r9d

    #i = a + b + c + d + e + f
    addl %edi, %r12d
    addl %esi, %r12d
    addl %edx, %r12d
    addl %ecx, %r12d
    addl %r8d, %r12d
    addl %r9d, %r12d


    leave
    ret
