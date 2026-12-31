@ lab 5 - Poker
@ CSCI 212
@ Creates and shuffles a standard 52 card deck

.syntax unified
.arch armv7ve

.data
.align 2

deck:
	.space 52

.text
.align 2
.global shuffle_cards
.type shuffle_cards, %function

shuffle_cards:
	push {r4-r8, lr}

	@ save the file pointer
	mov r4, r0

	@ load the address of the deck
	ldr r5, =deck

	@ initialize the random number generator
	mov r0, #0
	bl time
	bl srand

	
	@ initialize the deck with cards 0-51
	mov r6, #0

initialize_deck:
	cmp r6, #52
	bge start_shuffle

	strb r6, [r5, r6]
	add r6, r6, #1

	b initialize_deck

start_shuffle:
	mov r6, #51

shuffle_loop:
	cmp r6, #0
	ble write_deck

	@ generate a random number
	bl rand

	@ calculate random index from 0 to r6
	add r1, r6, #1
	bl mod

	mov r7, r0

	@ swap the two cards
	ldrb r8, [r5, r6]
	ldrb r0, [r5, r7]

	strb r0, [r5, r6]
	strb r8, [r5, r7]

	@ move to the next card
	sub r6, r6, #1

	b shuffle_loop

write_deck:
	mov r6, #0

write_loop:
	cmp r6, #52
	bge shuffle_done

	@ write one card to the file
	ldrb r0, [r5, r6]
	mov r1, r4
	bl fputc

	@ check for a file writing error
	cmp r0, #0
	blt shuffle_error

	add r6, r6, #1

	b write_loop

shuffle_done:
	mov r0, #0
	pop {r4-r8, pc}

shuffle_error:
	mvn r0, #0
	pop {r4-r8, pc}

.size shuffle_cards, .-shuffle_cards

.section .note.GNU-stack,"",%progbits
