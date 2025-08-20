.section .rodata



fmt: .string "Soma: %ld\n"



.data

	#declaracao
    .globl sum
    .align 8
    sum:  .quad   0

    .globl vet
    .align 8
    vet: .quad 10,20,30,40,50

.text



.globl main

main:

	pushq %rbp

	movq  %rsp, %rbp

	#inicialização
	movl $0, %ecx
	movq $vet, %r8



beginwhile:

	cmpl $5, %ecx

	jge  endwhile      
	# while	
		#sum + *ptr
		movq (%r8), %rax
		addq %rax, sum

		#incrementação de ptr
		addq $8, %r8
		
		#incrementação de i
		incl %ecx
		

	jmp beginwhile     #}

endwhile:



   movq $fmt, %rdi    # printf()

   movq sum, %rsi

   movl $0, %eax

   call printf



   movl $0, %eax      # return 0

   leave

   ret
