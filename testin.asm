section .data
	currNum db 0, 0
section .text
global _start
_start:
	mov rax, 0
	add rax, '0'
	mov [currNum], al
	mov byte[currNum+1], 0x0a
	mov rax, 1
	mov rdi, 1
	mov rsi, currNum
	mov rdx, 2
	syscall
	mov rax, 60
	xor rdi, rdi
	syscall
