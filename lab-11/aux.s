.data

    #declaracao
    .globl str 
    str: .string "BEBAMUITOCAFEBABE"

.text

.globl process

process:

    pushq %rbp

    movq  %rsp, %rbp

    #inicializacao
    movq $str, %r8



beginwhile:

    cmpb $0, (%r8)

    je endwhile            # while() {
        
        addb $32, (%r8)
        addq $1, %r8
    
    jmp beginwhile         # }

endwhile:

   leave

   ret
