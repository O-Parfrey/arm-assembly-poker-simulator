@ lab 5 - poker
@ csci 212
@ replaces selected cards in the packed hand

.syntax unified
.arch armv7ve

.text
.align 2
.global replace
.type replace, %function

replace:
	push {r4-r8, lr}

	@ save the function arguments
	mov r4, r0	@ file pointer
	mov r5, r1	@ current hand
	mov r6, r2	@ packed indices

replace_loop:
	@ extract the lowest three bits
	and r7, r6, #7

	@ stop if there are no more selections
	cmp r7, #0
	beq replace_done

	@ convert selection to a zero based index
	sub r7, r7, #1

	@ calculate the bit position
	mov r8, #6
	mul r8, r7, r8

	@ read the next card from the deck
	mov r0, r4
	bl fgetc

	@ check for a file reading error
	cmp r0, #0
	blt replace_done

	@ create a mask for the old card
	mov r1, #63
	lsl r1, r1, r8

	@ clear the old card
	bic r5, r5, r1

	@ insert the new card
	orr r5, r5, r0, lsl r8

	@ move to the next selection
	lsr r6, r6, #3

	b replace_loop

replace_done:
	@ return the updated packed hand
	mov r0, r5

	pop {r4-r8, pc}

.size replace, .-replace

.section .note.GNU-stack,"",%progbits
