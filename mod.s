@ lab 5 - Poker
@ CSCI 212
@ Calculates the remainder of division

.syntax unified
.arch armv7ve

.text
.align 2
.global mod
.type mod, %function

mod:
	@ r0 = dividend (a)
	@ r1 = divisor (b)

	udiv r2, r0, r1
	mul r2, r2, r1
	sub r0, r0, r2

	bx lr

.size mod, .-mod

.section .note.GNU-stack,"",%progbits

