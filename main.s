@ lab 5 - poker
@ csci 212
@ main function that controls poker game

.syntax unified
.arch armv7ve

.data
.align 2

deck_filename:
	.asciz "deck.dat"

file_mode:
	.asciz "w+b"

welcome_msg:
	.asciz "Welcome to Poker!"

initial_msg:
	.asciz "Your initial hand:"

final_msg:
	.asciz "Your final hand:"

file_error_msg:
	.asciz "Error opening the deck file."

.align 2

replacement_indices:
	.word 0

.text
.align 2
.global main
.type main, %function

main:
	push {r4-r8, lr}

	@ initialize the random number generator
	mov r0, #0
	bl time
	bl srand

	@ display the welcome message
	ldr r0, =welcome_msg
	bl puts

	@ open the deck file
	ldr r0, =deck_filename
	ldr r1, =file_mode
	bl fopen

	@ check if the file opened succesfully
	cmp r0, #0
	beq file_error
	
	@ ssave the file pointer
	mov r4, r0

	@ shuffle the deck
	mov r0, r4
	bl shuffle_cards

	@ check for a shuffling error
	cmp r0, #0
	bne deck_error

	@ return to the beginning of the deck
	mov r0, r4
	bl rewind

	@ initialize the packed hand
	mov r5, #0
	mov r6, #0

deal_loop:
	cmp r6, #30
	bge deal_done

	@ read the next card
	mov r0, r4
	bl fgetc

	@ check for a reading error
	cmp r0, #0
	blt deck_error

	@ pack the card into the hand
	orr r5, r5, r0, lsl r6

	@ move the next six bit position
	add r6, r6, #6

	b deal_loop

deal_done:
	@ display the initial hand message
	ldr r0, =initial_msg
	bl puts

	@ display the initial five cards
	mov r0, r5
	bl print_cards

	@ collect the users replacement selections
	ldr r0, =replacement_indices
	bl user_input

	@ load the packed replacement indices
	ldr r0, =replacement_indices
	ldr r6, [r0]

	@ prepare arguments for replace
	mov r0, r4
	mov r1, r5
	mov r2, r6

	@ replace the selected cards
	bl replace

	@ save the updated hand
	mov r5, r0

	@ display  the final hand message
	ldr r0, =final_msg
	bl puts

	@ display the final five cards
	mov r0, r5
	bl print_cards
	
	@ determine the type of poker hand
	mov r0, r5
	bl print_poker

	@ close the deck file
	mov r0, r4
	bl fclose

	@ exit successfully
	mov r0, #0
	pop {r4-r8, pc}

deck_error:
	@ close the deck file
	mov r0, r4
	bl fclose

file_error:
	@ display the error message
	ldr r0, =file_error_msg
	bl puts

	@ exits with error
	mov r0, #1
	pop {r4-r8, pc}

.size main, .-main

.section .note.GNU-stack,"",%progbits
