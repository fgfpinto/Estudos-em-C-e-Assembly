.section .rodata

str: .string "Soma: %ld\n"


.data
  
    

.text

.globl main
main:
    pushq %rbp
    movq  %rsp, %rbp   
    subq $32, %rsp

    #salva o valor de rbx (c)
    movq %rbx, -16(%rbp)

    #char c -> c está em "rbx", bl
    
    #long l, l está em -8(%rbp)
    
    #int i, i está em -12(%rbp)
    call constante
    movb %al, %bl   

    #parametros
    leaq -8(%rbp), %rdi
    leaq -12(%rbp), %rsi
    movb %bl, %dl
    call init

    #somando        
    movq $0, %rsi
    addb %bl, %sil
    #converte
    movslq -12(%rbp), %rdx
    #soma
    addq %rdx, %rsi
    addq -8(%rbp), %rsi

    #passa string
    movq $str, %rdi 
    

    call printf
    
    movq -16(%rbp), %rbx
    movl $0, %eax
    leave
    ret
