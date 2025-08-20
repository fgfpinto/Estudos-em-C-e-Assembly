.section .rodata

str2: .string "Hello"
str1: .string "'Retorno: \n'"   

.data

   .globl retorno 
   .align 4
   retorno: .long 0 

.text

.globl main

main:

   pushq %rbp

   movq  %rsp, %rbp

   

   # Seu código aqui...
   
   #passagem de parametro
   movq $str2, %rdi  
   movl $123, %esi
   movq $retorno, %rdx 
   
   #chamada
   call show

   movl $0, %eax 
   leave
   ret
