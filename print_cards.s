@ Lab 5 - Poker
@ CSCI 212
@ displays the five cards in the packed hand

.syntax unified
.arch armv7ve

.data
.align 2

card_format:
	.asciz "%d. %s, %s\n"

rank_names:
	.asciz "A"
	.asciz "2"
	.asciz "3"
	.asciz "4"
	.asciz "5"
	.asciz "6"
	.asciz "7"
	.asciz "8"
	.asciz "9"
	.asciz "T"
	.asciz "J"
	.asciz "Q"
	.asciz "K"

spade:
	.asciz "SPADE"

heart:
	.asciz "HEART"

diamond:
	.asciz "DIAMOND"

club:
	.asciz "CLUB"

.align 2

suit_names:
	.word spade, heart, diamond, club

.text
.align 2
.global print_cards
.type print_cards, %function

print_cards:
	push {r4-r8, lr}

	@ save the packed hand
	mov r4, r0

	@ initialize the card counter
	mov r5, #1

print_card_loop:
	cmp r5, #5
	bgt print_cards_done

	@ extract the lowest 6 bits
	and r6, r4, #63

	@ calculate the suit
	mov r1, #13
	udiv r7, r6, r1

	@ calculate the rank
	mov r0, r6
	bl mod

	@ load the rank string
	ldr r8, =rank_names
	add r8, r8, r0, lsl #1

	@ load the suit string
	ldr r3, =suit_names
	ldr r3, [r3, r7, lsl #2]

	@ display the card
	ldr r0, =card_format
	mov r1, r5
	mov r2, r8
	bl printf

	@ shift to the next card
	lsr r4, r4, #6

	@ increment the card counter
	add r5, r5, #1

	b print_card_loop

print_cards_done:
	pop {r4-r8, pc}

.size print_cards, .-print_cards

.section .note.GNU-stack,"",%progbits
