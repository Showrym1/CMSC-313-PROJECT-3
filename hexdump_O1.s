	.file	"hexdump.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Usage: %s <filename>\n"
.LC1:
	.string	"rb"
.LC2:
	.string	"Error opening file"
.LC3:
	.string	"%08x "
.LC4:
	.string	"%02x "
.LC5:
	.string	"   "
.LC6:
	.string	"|"
	.text
	.globl	main
	.type	main, @function
main:
.LFB22:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$24, %rsp
	.cfi_def_cfa_offset 64
	cmpl	$2, %edi
	je	.L2
	movq	(%rsi), %rdx
	movl	$.LC0, %esi
	movq	stderr(%rip), %rdi
	movl	$0, %eax
	call	fprintf
	movl	$1, %eax
.L1:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L2:
	.cfi_restore_state
	movq	8(%rsi), %rdi
	movl	$.LC1, %esi
	call	fopen
	movq	%rax, %r13
	movl	$0, %r12d
	testq	%rax, %rax
	jne	.L4
	movl	$.LC2, %edi
	call	perror
	movl	$1, %eax
	jmp	.L1
.L5:
	movl	$.LC5, %edi
	movl	$0, %eax
	call	printf
.L6:
	addq	$1, %rbx
	cmpq	$16, %rbx
	je	.L17
.L7:
	cmpq	%rbx, %rbp
	jbe	.L5
	movzbl	(%rsp,%rbx), %esi
	movl	$.LC4, %edi
	movl	$0, %eax
	call	printf
	jmp	.L6
.L17:
	movl	$124, %edi
	call	putchar
	movq	%rsp, %rbx
	addq	%rbx, %rbp
	jmp	.L10
.L8:
	movl	$46, %edi
	call	putchar
.L9:
	addq	$1, %rbx
	cmpq	%rbp, %rbx
	je	.L18
.L10:
	movzbl	(%rbx), %edi
	leal	-32(%rdi), %eax
	cmpb	$94, %al
	ja	.L8
	movzbl	%dil, %edi
	call	putchar
	jmp	.L9
.L18:
	movl	$.LC6, %edi
	call	puts
	addl	$16, %r12d
.L4:
	movq	%r13, %rcx
	movl	$16, %edx
	movl	$1, %esi
	movq	%rsp, %rdi
	call	fread
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L19
	movl	%r12d, %esi
	movl	$.LC3, %edi
	movl	$0, %eax
	call	printf
	movl	$0, %ebx
	jmp	.L7
.L19:
	movq	%r13, %rdi
	call	fclose
	movl	$0, %eax
	jmp	.L1
	.cfi_endproc
.LFE22:
	.size	main, .-main
	.ident	"GCC: (GNU) 11.5.0 20240719 (Red Hat 11.5.0-5)"
	.section	.note.GNU-stack,"",@progbits
