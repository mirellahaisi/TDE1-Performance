.data 
	numeros: .word 4, 3, 9, 5, 2, 1
	tamanho: .word 6
	espaco: .asciiz ", "

.text
.globl main
main:
	la $s0, numeros
	lw $s1, tamanho
	
	li $t0, 0 # $t0 é o índice do loop externo 
	
loop_externo: 
	li $t1, 0 # $t1 é o índice do loop interno
	sub $t2, $s1, 1
	sub $t2, $t2, $t0 # Reduz o limite a cada passada
	
loop_interno:
	sll $t3, $t1, 2
	add $t4, $s0, $t3
	lw $t5, 0($t4)
	lw $t6, 4($t4)
	
	ble $t5, $t6, nao_trocar # Se o atual <= próximo, não precisa trocar
	
	sw $t6, 0($t4)
	sw $t5, 4($t4)
	
nao_trocar: 
	addi $t1, $t1, 1
	blt $t1, $t2, loop_interno
	
	addi $t0, $t0, 1
	sub $t7, $s1, 1
	blt $t0, $t7, loop_externo # Se ainda não ordenou tudo, volta para o loop externo
	
	li $t0, 0 # Reinicia o índice para a impressão dos valores ordenados
	
imprimir_loop:
	sll $t1, $t0, 2
	add $t2, $s0, $t1
	lw $a0, 0($t2)
	
	li $v0, 1
	syscall
	addi $t0, $t0, 1
	bge $t0, $s1, fim # Se já imprimiu todos, vai para o fim
	
	la $a0, espaco
	li $v0, 4
	syscall
	
	j imprimir_loop # Continua o loop de impressão

fim: 
	li $v0, 10
	syscall
