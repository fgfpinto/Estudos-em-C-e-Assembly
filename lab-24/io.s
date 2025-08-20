.section .rodata

.data
    .globl tamBufferAberto
    .align 4
    tamBufferAberto: .long 0

.text

.globl myopen
myopen:
    pushq %rbp
    movq  %rsp, %rbp  

    #tamBufferAberto = Buffersize
    movl %edx, tamBufferAberto    
    
    #parametros
    #pathname já está em rdi
    #flags já está em rsi
    
    #modo de leitura e escrita
    movq $2, %rdx
    #2 = sys_open
    movq $2, %rax 
    #chamada de função
    syscall
    
    #rax já está com o retorno de sys_open
    leave 
    ret

.globl myread
myread:
    pushq %rbp
    movq  %rsp, %rbp  

    #parametros
    #fd já esta em %rdi
    #buf já está em %rsi
    movslq tamBufferAberto, %rdx
    #0 = sys_read
    movq $0, %rax

    #chamada
    syscall

    #%rax já está com o retorno de sys_read

    leave
    ret

.globl mywrite
mywrite:
    pushq %rbp
    movq  %rsp, %rbp  

    #parametros
    
    #fd já esta em %rdi
    #buf já está em %rsi
    #count já está em %rdx
    
    #1 = sys_write
    movq $1, %rax

    #chamada
    syscall

    #%rax já está com o retorno de sys_write

    leave
    ret

.globl myclose
myclose:
    pushq %rbp
    movq  %rsp, %rbp  

    #parametros
    
    #fd já esta em %rdi
    
    #3 = sys_close
    movq $3, %rax

    #chamada
    syscall

    #%rax já está com o retorno de sys_close

    leave
    ret
