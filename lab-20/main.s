.section .rodata

str: .string "sum: %ld\n"


.data

.globl sync
.align 4
sync: .long 0

#struct node_s
#  int  size; 4 - começa em 0
#  .zero 4 padding - começa em 4 

# long values[5]; 8x5 = 40 - começa em 8 

#int  used; 4 - começa em 48
# .zero 4 padding 
#total 56 x 2

.text


.globl getvalue
getvalue:
    pushq %rbp
    movq  %rsp, %rbp   

    #enderaçando / values[i]
    addq $8, %rdi
    imulq $8, %rsi
    addq %rsi, %rdi

    #return node->value[i]
    movq (%rdi), %rax

    leave
    ret 

.globl sum
sum:
    pushq %rbp
    movq %rsp, %rbp   
    subq $32, %rsp

    #*node = 8, -16(%rbp)
    movq %rdi, -16(%rbp)
    
    #int i = 0; -20(%rbp)
    movl $0, -20(%rbp)

    #long s = 0; -8(%rbp) -8 a -1
    movq $0, -8(%rbp)

inicio_while:
    #tirando da pilha
    #i < node->used
    movq -16(%rbp), %r11 
    movl -20(%rbp), %r10d
    cmpl 48(%r11), %r10d
    jge fim_do_while 

    #parametros de getvalue (node, i++)
    movq -16(%rbp), %rdi
    movl -20(%rbp), %esi
    #chama
    call getvalue
    #s += retorno de getvalue
    addq %rax, -8(%rbp)
    incl -20(%rbp)

    jmp inicio_while
fim_do_while:

    #return s
    movq -8(%rbp), %rax
    leave
    ret

.globl process
process:
    pushq %rbp
    movq %rsp, %rbp   
    subq $16, %rsp 

    #salva caller
    movq %rdi, -8(%rbp)

    #endereçamento 
    movq $1, %r11
    imulq $56, %r11
    
    #parametro
    addq %r11, %rdi
    #chamada
    call init

    #recupera caller
    movq -8(%rbp), %rdi

    #endereçamento 
    movq $0, %r11
    imulq $56, %r11
    
    #parametro
    addq %r11, %rdi
    #chamada
    call init

    #recupera caller
    movq -8(%rbp), %rdi

    #endereçamento 
    movq $1, %r11
    imulq $56, %r11
    
    #parametro
    addq %r11, %rdi
    #chamada
    call sum

    #parametros
    movq $str, %rdi
    movq %rax, %rsi
    #chamada
    call printf

    leave
    ret

.globl main
main:
    pushq %rbp
    movq  %rsp, %rbp   
    subq  $128 , %rsp

    #inicio da pilha, parametro
    leaq -112(%rbp), %rdi
    #chamada
    call process

    movl $0, %eax
    leave
    ret
