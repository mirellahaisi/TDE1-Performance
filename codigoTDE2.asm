.data
    anos:   .word 2005, 2006

.text
.globl main
main:

    la $t0, anos      
    lw $t1, 0($t0)      
    lw $t2, 4($t0)    

    add $s0, $t1, $t2   

    li $v0, 1           
    move $a0, $s0       
    syscall

    li $v0, 10
    syscall
