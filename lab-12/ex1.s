.section .rodata

str1: .string "'a' é maior do que 'b'\n"
str2: .string "'a' não é maior do que 'b'\n"

.data

    .globl a
    .align 4
    a: .long 100

    .globl b
    .align 4
    b: .long 200

.text

.globl main
main:

    pushq %rbp

    movq  %rsp, %rbp

    movl a, %eax
    movl b, %ebx

    # a <= b
    cmpl %ebx, %eax
    jle else

    #aqui é o if
    movq $str1, %rax
    call print_rax_as_string

    #aqui pula o else
    jmp fim_if

    #aqui é o else 
    else:

        movq $str2, %rax
        call print_rax_as_string

    fim_if:

    movl $0, %eax

    leave

    ret
