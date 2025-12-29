
section .data
	errorMSG DB "Error: not enough params",0x0a,0
	errorMSGLen equ $ - errorMSG
section .text
global _start
_start:
	pop rdi
	cmp rdi, 3
	jl _errorMSG
	mov rsi, [rsp+8]
	call _ITOA
	mov r12, rax
	mov rsi, [rsp+16]
	call _ITOA
	add rax, r12
	mov rdi, rax
	mov rax, 60
	syscall
	
_errorMSG:
	mov rax, 1
	mov rdi, 1
	mov rsi, errorMSG
	mov rdx, errorMSGLen
	syscall
	mov rax, 60
	mov rdi, 1
	syscall

_ITOA:
	xor rax, rax
.nextDIG:
	movzx rdx, byte[rsi]
	test dl, dl
	jz .done
	
	cmp dl, 0x0a
	je .done
	
	sub dl, '0'
	imul rax, 10
	add rax, rdx
	
	inc rsi
	jmp .nextDIG
.done:
	ret

