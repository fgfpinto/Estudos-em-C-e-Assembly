.section .rodata



.data



.text

.globl main

main:

    pushq %rbp

    movq  %rsp, %rbp

    #i = 10
    movb $10, %ah
    #j = 20
    movb $20, %bh
    #k = 30
    movb $30, %ch
    #r
    movb $16, %dh


    #i < 20 go to primeiro if
    
    cmpw $20, %ah 
    jl bloco_if_1
   
    #j < 30 goto next if
    cmpw $30, %bh
    jge inicio_segundo_if

    #corpo if 1
    
    bloco_if_1:

    #r = r>>1
    
    inicio_segundo_if:
    # j > 30 go to segundo if
    
    cmpw $30, %bh
    jle inicio_terceiro_if
   
    #k < 20 go to next if
    
    cmpw $20, %ch
    jge inicio_terceiro_if
    
    #bloco_if_2
    #r = r / 2

    inicio_terceiro_if:
    #i > 20
    
    cmpw $20, %ah
    jle teste_k

    teste_k:
    #k > 20
    
    cmpw $20, %ch
    jle fim_do_codigo


    #j > 30
    
    cmpw $30, %bh
    jle bloco_if_3


    bloco_if_3:

    #r  = r +100
    addw $100, %dh

    fim_do_codigo:

    

    movl $0, %eax

    leave

    ret
