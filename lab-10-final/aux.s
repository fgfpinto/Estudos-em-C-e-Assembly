.data
    .globl c
    .align 1
    c: .byte -20
    
    .globl i
    .align 4
    i: .int -256
    
    .globl ui
    .align 4
    ui: .int 1024
    
    .globl l
    .align 8
    l: .quad 128
    
    .globl ul
    .align 8
    ul: .quad 2048
    
    .globl v
    .align 4
    v: .int 10,20,30,40,50
    
    .globl us
    .align 2
    us: .short 111
    
.text

.global aux
aux:
    pushq %rbp
    movq %rsp, %rbp

    # Se necessário, usar apenas os registradores:
    # %rax, %rcx, %rdx, %rdi, %rsi, %r8, %r9, %r10

    #i = c 
    movb c, %al 
    movsbl %al, %eax
    movl %eax, i  

    #ui = i
    movl i, %eax
    movl %eax, ui

    #ul = ui
    movl ui, %eax
    movq %rax, ul

    #us = ul
    movq ul, %rax
    movw %ax, us

    #c  = 10 + i - 5
    movl i, %eax
    addl $10, %eax
    subl $5, %eax
    movb %al, c
    
    #i = v[2]
    movl $v, %eax
    movl 8(%eax), %ebx
    movl %ebx, i

    #v[4] = i;
    movq $v, %rax
    addq $16, %rax
    movl i, %edx
    movl %edx, (%rax)

    #v[0] = v[3] - v[2] - v[1] + i


    #ptr = &l
    movq $l, %rax  

    #*ptr = ul
    movq ul, %rbx
    movq %rbx, (%rax) 

    #l = l * c
    movq l, %rax
    movb c, %cl
    movsbq c, %rcx
    imulq %rcx, %rax
    movq %rax, l

    leave

    ret
