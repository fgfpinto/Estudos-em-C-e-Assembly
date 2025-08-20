.section .rodata



.data



.text

.globl main

main:

    pushq %rbp

    movq  %rsp, %rbp
    #a = %r8
    #b = %r9

    #scanf
    call read_long_to_rax
    movq %rax, %r8

    #aqui é if(a)
    testq $0xFFFFFF, %r8 
    je fim_do_if

        #scanf
        call read_long_to_rax
        movq %rax, %r9

            #aqui é if(b > 10)
            cmpq $10, %r9
            jle else_menor

            #se if então continua aqui
            movq %r8, %r10
            movq %r8, %r11

            #(2 * a)
            imulq $2, %r10
            
            #(a * b)
            imulq %r9, %r11

            #(2 * a) + (a*b)
            addq %r10, %r11

            movq %r11, %r9
            movq %r9, %rax
            #print
            call print_rax_as_long

            jmp fim_do_if
            #fim do if

            #aqui é else do if(b > 10)
            else_menor:
                #b = b >> 2
                shrq $2, %r9
                movq %r9, %r8
                movq %r8, %rax
                call print_rax_as_hex

    #fim do if(a)    
    fim_do_if:



    movl $0, %eax

    leave

    ret
